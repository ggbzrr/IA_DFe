import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:printing/printing.dart';

import '../../core/pdf/danfe_pdf_service.dart';
import '../../data/database/app_database.dart';
import '../../data/database/tables/nfces.dart';
import '../../providers/providers.dart';

class NfceDetailScreen extends ConsumerStatefulWidget {
  final int nfceId;
  const NfceDetailScreen({super.key, required this.nfceId});

  @override
  ConsumerState<NfceDetailScreen> createState() => _NfceDetailScreenState();
}

class _NfceDetailScreenState extends ConsumerState<NfceDetailScreen> {
  Nfce? _nfce;
  Empresa? _empresa;
  List<ItensNfceData> _itens = [];
  List<Pagamento> _pagamentos = [];
  bool _isLoading = true;

  final fmtMoeda = NumberFormat.currency(locale: 'pt_BR', symbol: 'R\$');
  final fmtData = DateFormat('dd/MM/yyyy HH:mm:ss');

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    final db = ref.read(databaseProvider);
    final nfce = await db.getNfce(widget.nfceId);
    final empresa = await db.getEmpresa(nfce.empresaId);
    final itens = await db.getItensNfce(widget.nfceId);
    final pagamentos = await db.getPagamentos(widget.nfceId);

    setState(() {
      _nfce = nfce;
      _empresa = empresa;
      _itens = itens;
      _pagamentos = pagamentos;
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return Scaffold(
        appBar: AppBar(title: const Text('Detalhes NFCe')),
        body: const Center(child: CircularProgressIndicator()),
      );
    }

    final nfce = _nfce!;
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text('NFCe nº ${nfce.numero}'),
        actions: [
          if (nfce.status == NfceStatus.pendente || nfce.status == NfceStatus.rejeitada)
            IconButton(
              icon: const Icon(Icons.send),
              tooltip: 'Enviar para SEFAZ',
              onPressed: _enviarNfce,
            ),
          if (nfce.status == NfceStatus.autorizada)
            IconButton(
              icon: const Icon(Icons.cancel_outlined),
              tooltip: 'Cancelar NFCe',
              onPressed: () => context.push('/cancelamento/${nfce.id}'),
            ),
          IconButton(
            icon: const Icon(Icons.copy),
            tooltip: 'Duplicar NFCe',
            onPressed: () => context.push('/nfce/duplicar/${nfce.id}'),
          ),
          IconButton(
            icon: const Icon(Icons.picture_as_pdf),
            tooltip: 'Gerar DANFE PDF',
            onPressed: _gerarDanfe,
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Status
            _buildStatusCard(nfce, theme),
            const SizedBox(height: 12),

            // Dados Gerais
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Dados da Nota', style: theme.textTheme.titleMedium),
                    const Divider(),
                    _row('Número:', '${nfce.numero}'),
                    _row('Série:', '${nfce.serie}'),
                    _row('Data Emissão:', fmtData.format(nfce.dataEmissao)),
                    if (nfce.chaveAcesso != null) _row('Chave de Acesso:', nfce.chaveAcesso!),
                    if (nfce.protocolo != null) _row('Protocolo:', nfce.protocolo!),
                    _row('Ambiente:', nfce.ambiente == 2 ? 'Homologação' : 'Produção'),
                    if (nfce.destCpfCnpj != null) _row('CPF/CNPJ Dest.:', nfce.destCpfCnpj!),
                    if (nfce.destNome != null) _row('Nome Dest.:', nfce.destNome!),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),

            // Itens
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Itens (${_itens.length})', style: theme.textTheme.titleMedium),
                    const Divider(),
                    for (final item in _itens)
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 4),
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text('${item.numeroItem}. ${item.descricao}'),
                                  Text(
                                    '${item.quantidade} x ${fmtMoeda.format(item.valorUnitario)}',
                                    style: theme.textTheme.bodySmall,
                                  ),
                                ],
                              ),
                            ),
                            Text(fmtMoeda.format(item.valorTotal)),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),

            // Pagamentos
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Pagamentos', style: theme.textTheme.titleMedium),
                    const Divider(),
                    for (final pag in _pagamentos)
                      _row(_tipoPagamentoLabel(pag.tipo), fmtMoeda.format(pag.valor)),
                    if (nfce.valorTroco > 0) _row('Troco:', fmtMoeda.format(nfce.valorTroco)),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),

            // Totais
            Card(
              color: theme.colorScheme.primaryContainer.withValues(alpha: 0.3),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Totais', style: theme.textTheme.titleMedium),
                    const Divider(),
                    _row('Produtos:', fmtMoeda.format(nfce.valorProdutos)),
                    _row('Descontos:', fmtMoeda.format(nfce.valorDesconto)),
                    _row('ICMS:', fmtMoeda.format(nfce.valorIcms)),
                    _row('PIS:', fmtMoeda.format(nfce.valorPis)),
                    _row('COFINS:', fmtMoeda.format(nfce.valorCofins)),
                    const Divider(),
                    _row('TOTAL:', fmtMoeda.format(nfce.valorTotal),
                        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
            ),

            if (nfce.informacoesComplementares != null) ...[
              const SizedBox(height: 12),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Informações Complementares', style: theme.textTheme.titleMedium),
                      const Divider(),
                      Text(nfce.informacoesComplementares!),
                    ],
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildStatusCard(Nfce nfce, ThemeData theme) {
    final (String label, Color color, IconData icon) = switch (nfce.status) {
      NfceStatus.pendente => ('Pendente', Colors.orange, Icons.hourglass_empty),
      NfceStatus.autorizada => ('Autorizada', Colors.green, Icons.check_circle),
      NfceStatus.cancelada => ('Cancelada', Colors.red, Icons.cancel),
      NfceStatus.denegada => ('Denegada', Colors.red, Icons.block),
      NfceStatus.rejeitada => ('Rejeitada', Colors.deepOrange, Icons.error),
      NfceStatus.inutilizada => ('Inutilizada', Colors.grey, Icons.do_not_disturb),
      NfceStatus.contingencia => ('Contingência', Colors.amber, Icons.wifi_off),
    };

    return Card(
      color: color.withValues(alpha: 0.15),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Icon(icon, color: color, size: 36),
            const SizedBox(width: 12),
            Text(label, style: theme.textTheme.headlineSmall?.copyWith(color: color)),
          ],
        ),
      ),
    );
  }

  Widget _row(String label, String value, {TextStyle? style}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 140,
            child: Text(label, style: const TextStyle(fontWeight: FontWeight.w600)),
          ),
          Expanded(child: Text(value, style: style)),
        ],
      ),
    );
  }

  String _tipoPagamentoLabel(String tipo) {
    const map = {
      '01': 'Dinheiro', '02': 'Cheque', '03': 'Cartão Crédito',
      '04': 'Cartão Débito', '05': 'Crédito Loja', '10': 'Vale Alimentação',
      '11': 'Vale Refeição', '12': 'Vale Presente', '13': 'Vale Combustível',
      '15': 'Boleto', '16': 'Depósito', '17': 'PIX', '18': 'Transferência',
      '99': 'Outros',
    };
    return map[tipo] ?? tipo;
  }

  Future<void> _enviarNfce() async {
    if (_nfce == null || _empresa == null) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Enviando NFCe para SEFAZ...')),
    );

    try {
      if (_empresa!.certificadoBytes == null) {
        throw Exception('Certificado não configurado');
      }

      final nfceService = ref.read(nfceServiceProvider);
      final result = await nfceService.emitirNfce(
        nfceId: _nfce!.id,
        empresa: _empresa!,
      );

      if (mounted) {
        ScaffoldMessenger.of(context).hideCurrentSnackBar();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(result.success
                ? 'NFCe autorizada com sucesso!'
                : 'Erro: ${result.message}'),
            backgroundColor: result.success ? Colors.green : Colors.red,
          ),
        );
        // Recarregar dados
        await _loadData();
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).hideCurrentSnackBar();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Erro ao enviar: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  Future<void> _gerarDanfe() async {
    if (_nfce == null || _empresa == null) return;

    try {
      final pdfBytes = await DanfePdfService.gerarDanfe(
        empresa: _empresa!,
        nfce: _nfce!,
        itens: _itens,
        pagamentos: _pagamentos,
      );

      if (mounted) {
        await Printing.layoutPdf(onLayout: (_) => pdfBytes);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Erro ao gerar DANFE: $e')),
        );
      }
    }
  }
}
