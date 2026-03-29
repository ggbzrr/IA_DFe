import 'dart:convert';
import 'package:drift/drift.dart' hide Column;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../core/constants/fiscal_constants.dart';
import '../../core/constants/sefaz_endpoints.dart';
import '../../core/xml/nfce_xml_builder.dart';
import '../../core/xml/xml_signer_service.dart';
import '../../core/sefaz/sefaz_client.dart';
import '../../core/certificate/certificate_service.dart';
import '../../data/database/app_database.dart';
import '../../data/database/tables/nfces.dart';
import '../../providers/providers.dart';

/// Modelo local para item sendo adicionado
class _ItemVenda {
  final Produto produto;
  double quantidade;
  double valorUnitario;
  double desconto;
  // Tributação
  int icmsOrigem;
  String icmsCst;
  double icmsAliquota;
  String pisCst;
  double pisAliquota;
  String cofinsCst;
  double cofinsAliquota;
  String cfop;

  _ItemVenda({
    required this.produto,
    this.quantidade = 1,
    double? valorUnitario,
    this.desconto = 0,
    this.icmsOrigem = 0,
    this.icmsCst = '102',
    this.icmsAliquota = 0,
    this.pisCst = '07',
    this.pisAliquota = 0,
    this.cofinsCst = '07',
    this.cofinsAliquota = 0,
    this.cfop = '5102',
  }) : valorUnitario = valorUnitario ?? produto.preco;

  double get subtotal => quantidade * valorUnitario - desconto;
}

/// Modelo local para pagamento
class _PagamentoVenda {
  String tipo;
  double valor;
  _PagamentoVenda({String? tipo, double? valor})
      : tipo = tipo ?? '01',
        valor = valor ?? 0;
}

class NfceFormScreen extends ConsumerStatefulWidget {
  final int? duplicarDeId;
  const NfceFormScreen({super.key, this.duplicarDeId});

  @override
  ConsumerState<NfceFormScreen> createState() => _NfceFormScreenState();
}

class _NfceFormScreenState extends ConsumerState<NfceFormScreen> {
  final _cpfController = TextEditingController();
  final _nomeController = TextEditingController();
  final _infoCompController = TextEditingController();

  final List<_ItemVenda> _itens = [];
  final List<_PagamentoVenda> _pagamentos = [_PagamentoVenda()];
  final bool _isLoading = false;
  bool _isEmitting = false;
  Empresa? _empresa;

  final fmtMoeda = NumberFormat.currency(locale: 'pt_BR', symbol: 'R\$');

  double get totalProdutos => _itens.fold(0, (s, i) => s + i.quantidade * i.valorUnitario);
  double get totalDescontos => _itens.fold(0, (s, i) => s + i.desconto);
  double get totalNota => totalProdutos - totalDescontos;
  double get totalPagamentos => _pagamentos.fold(0, (s, p) => s + p.valor);
  double get troco => totalPagamentos > totalNota ? totalPagamentos - totalNota : 0;

  @override
  void initState() {
    super.initState();
    _loadEmpresa();
    if (widget.duplicarDeId != null) _duplicarNfce();
  }

  Future<void> _loadEmpresa() async {
    final db = ref.read(databaseProvider);
    final emp = await db.getEmpresaAtiva();
    setState(() => _empresa = emp);
  }

  Future<void> _duplicarNfce() async {
    final db = ref.read(databaseProvider);
    final itens = await db.getItensNfce(widget.duplicarDeId!);
    for (final item in itens) {
      final produto = await db.getProduto(item.produtoId);
      setState(() {
        _itens.add(_ItemVenda(
          produto: produto,
          quantidade: item.quantidade,
          valorUnitario: item.valorUnitario,
          desconto: item.valorDesconto,
          icmsOrigem: item.icmsOrigem,
          icmsCst: item.icmsCst,
          icmsAliquota: item.icmsAliquota,
          pisCst: item.pisCst,
          pisAliquota: item.pisAliquota,
          cofinsCst: item.cofinsCst,
          cofinsAliquota: item.cofinsAliquota,
          cfop: item.cfop,
        ));
      });
    }
  }

  @override
  void dispose() {
    _cpfController.dispose();
    _nomeController.dispose();
    _infoCompController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.duplicarDeId != null ? 'Duplicar NFCe' : 'Nova NFCe'),
        actions: [
          if (_empresa != null)
            Chip(
              label: Text(_empresa!.ambiente == 2 ? 'HOMOLOG' : 'PRODUÇÃO'),
              backgroundColor: _empresa!.ambiente == 2 ? Colors.orange : Colors.green,
              labelStyle: const TextStyle(color: Colors.white, fontSize: 11),
            ),
          const SizedBox(width: 8),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _empresa == null
              ? Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Text('Nenhuma empresa ativa cadastrada.'),
                      const SizedBox(height: 8),
                      FilledButton(
                        onPressed: () => context.push('/empresas/nova'),
                        child: const Text('Cadastrar Empresa'),
                      ),
                    ],
                  ),
                )
              : Column(
                  children: [
                    // Abas
                    Expanded(
                      child: DefaultTabController(
                        length: 3,
                        child: Column(
                          children: [
                            TabBar(
                              tabs: [
                                Tab(
                                  icon: const Icon(Icons.shopping_cart),
                                  text: 'Itens (${_itens.length})',
                                ),
                                const Tab(icon: Icon(Icons.payment), text: 'Pagamento'),
                                const Tab(icon: Icon(Icons.person), text: 'Destinatário'),
                              ],
                            ),
                            Expanded(
                              child: TabBarView(
                                children: [
                                  _buildItensTab(),
                                  _buildPagamentoTab(),
                                  _buildDestinatarioTab(),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    // Rodapé com totais
                    _buildRodape(theme),
                  ],
                ),
    );
  }

  // ===== TAB ITENS =====
  Widget _buildItensTab() {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(8),
          child: FilledButton.icon(
            onPressed: _adicionarProduto,
            icon: const Icon(Icons.add),
            label: const Text('Adicionar Produto'),
          ),
        ),
        Expanded(
          child: _itens.isEmpty
              ? const Center(child: Text('Nenhum item adicionado'))
              : ListView.builder(
                  itemCount: _itens.length,
                  itemBuilder: (_, i) {
                    final item = _itens[i];
                    return Dismissible(
                      key: ValueKey('item_$i'),
                      direction: DismissDirection.endToStart,
                      background: Container(
                        color: Colors.red,
                        alignment: Alignment.centerRight,
                        padding: const EdgeInsets.only(right: 16),
                        child: const Icon(Icons.delete, color: Colors.white),
                      ),
                      onDismissed: (_) => setState(() => _itens.removeAt(i)),
                      child: Card(
                        margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                        child: ListTile(
                          title: Text(item.produto.descricao),
                          subtitle: Text(
                            '${item.quantidade} x ${fmtMoeda.format(item.valorUnitario)} = ${fmtMoeda.format(item.subtotal)}',
                          ),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                icon: const Icon(Icons.remove_circle_outline),
                                onPressed: () {
                                  if (item.quantidade > 1) {
                                    setState(() => item.quantidade--);
                                  }
                                },
                              ),
                              Text(item.quantidade.toStringAsFixed(item.quantidade == item.quantidade.roundToDouble() ? 0 : 2)),
                              IconButton(
                                icon: const Icon(Icons.add_circle_outline),
                                onPressed: () => setState(() => item.quantidade++),
                              ),
                            ],
                          ),
                          onTap: () => _editarItem(i),
                        ),
                      ),
                    );
                  },
                ),
        ),
      ],
    );
  }

  Future<void> _adicionarProduto() async {
    final db = ref.read(databaseProvider);
    final produtos = await db.getProdutos();

    if (!mounted) return;
    final selected = await showSearch<Produto?>(
      context: context,
      delegate: _ProdutoSearchDelegate(produtos),
    );

    if (selected != null) {
      GruposTributacaoData? grupo;
      if (selected.grupoTributacaoId != null) {
        grupo = await db.getGrupoTributacao(selected.grupoTributacaoId!);
      }
      setState(() {
        _itens.add(_ItemVenda(
          produto: selected,
          icmsOrigem: grupo?.icmsOrigem ?? 0,
          icmsCst: grupo?.icmsCst ?? '102',
          icmsAliquota: grupo?.icmsAliquota ?? 0,
          pisCst: grupo?.pisCst ?? '07',
          pisAliquota: grupo?.pisAliquota ?? 0,
          cofinsCst: grupo?.cofinsCst ?? '07',
          cofinsAliquota: grupo?.cofinsAliquota ?? 0,
          cfop: grupo?.cfopDentroEstado ?? selected.cfop,
        ));
      });
    }
  }

  Future<void> _editarItem(int index) async {
    final item = _itens[index];
    final qtdCtrl = TextEditingController(text: item.quantidade.toString());
    final precoCtrl = TextEditingController(text: item.valorUnitario.toStringAsFixed(2));
    final descCtrl = TextEditingController(text: item.desconto.toStringAsFixed(2));

    final result = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(item.produto.descricao),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: qtdCtrl,
                decoration: const InputDecoration(labelText: 'Quantidade'),
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: precoCtrl,
                decoration: const InputDecoration(labelText: 'Valor Unitário'),
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: descCtrl,
                decoration: const InputDecoration(labelText: 'Desconto'),
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancelar')),
          FilledButton(onPressed: () => Navigator.pop(ctx, true), child: const Text('OK')),
        ],
      ),
    );

    if (result == true) {
      setState(() {
        item.quantidade = double.tryParse(qtdCtrl.text) ?? item.quantidade;
        item.valorUnitario = double.tryParse(precoCtrl.text) ?? item.valorUnitario;
        item.desconto = double.tryParse(descCtrl.text) ?? item.desconto;
      });
    }
    qtdCtrl.dispose();
    precoCtrl.dispose();
    descCtrl.dispose();
  }

  // ===== TAB PAGAMENTO =====
  Widget _buildPagamentoTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (int i = 0; i < _pagamentos.length; i++) _buildPagamentoCard(i),
          const SizedBox(height: 8),
          OutlinedButton.icon(
            onPressed: () => setState(() => _pagamentos.add(_PagamentoVenda())),
            icon: const Icon(Icons.add),
            label: const Text('Adicionar Forma de Pagamento'),
          ),
          const SizedBox(height: 16),
          if (troco > 0)
            Card(
              color: Colors.blue.shade50,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Text('Troco: ${fmtMoeda.format(troco)}',
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildPagamentoCard(int index) {
    final pag = _pagamentos[index];
    final valorCtrl = TextEditingController(text: pag.valor.toStringAsFixed(2));

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            Expanded(
              flex: 2,
              child: DropdownButtonFormField<String>(
                value: pag.tipo,
                decoration: const InputDecoration(labelText: 'Forma'),
                isExpanded: true,
                items: FiscalConstants.formasPagamento.entries
                    .map((e) => DropdownMenuItem(value: e.key, child: Text(e.value)))
                    .toList(),
                onChanged: (v) => setState(() => pag.tipo = v ?? '01'),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: TextFormField(
                controller: valorCtrl,
                decoration: const InputDecoration(labelText: 'Valor'),
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                onChanged: (v) => pag.valor = double.tryParse(v) ?? 0,
              ),
            ),
            if (_pagamentos.length > 1)
              IconButton(
                icon: const Icon(Icons.remove_circle, color: Colors.red),
                onPressed: () => setState(() => _pagamentos.removeAt(index)),
              ),
          ],
        ),
      ),
    );
  }

  // ===== TAB DESTINATÁRIO =====
  Widget _buildDestinatarioTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          TextFormField(
            controller: _cpfController,
            decoration: const InputDecoration(
              labelText: 'CPF/CNPJ do Consumidor (opcional)',
              hintText: 'Deixe vazio para consumidor não identificado',
            ),
            keyboardType: TextInputType.number,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            maxLength: 14,
          ),
          const SizedBox(height: 8),
          TextFormField(
            controller: _nomeController,
            decoration: const InputDecoration(labelText: 'Nome do Consumidor (opcional)'),
          ),
          const SizedBox(height: 16),
          TextFormField(
            controller: _infoCompController,
            decoration: const InputDecoration(labelText: 'Informações Complementares'),
            maxLines: 3,
          ),
        ],
      ),
    );
  }

  // ===== RODAPÉ COM TOTAIS E BOTÃO EMITIR =====
  Widget _buildRodape(ThemeData theme) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest,
        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 4, offset: const Offset(0, -2))],
      ),
      child: SafeArea(
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('Itens: ${_itens.length}', style: theme.textTheme.bodySmall),
                  Text('Total: ${fmtMoeda.format(totalNota)}',
                      style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
                ],
              ),
            ),
            const SizedBox(width: 12),
            FilledButton.icon(
              onPressed: _itens.isEmpty || _isEmitting ? null : _emitirNfce,
              icon: _isEmitting
                  ? const SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                  : const Icon(Icons.send),
              label: Text(_isEmitting ? 'Emitindo...' : 'Emitir NFCe'),
            ),
          ],
        ),
      ),
    );
  }

  // ===== EMISSÃO =====
  Future<void> _emitirNfce() async {
    if (_itens.isEmpty) return;
    if (_empresa == null) return;

    // Validar pagamentos
    if (_pagamentos.isEmpty || _pagamentos.every((p) => p.valor <= 0)) {
      // Auto-preencher pagamento se vazio
      _pagamentos[0].valor = totalNota;
    }

    if (totalPagamentos < totalNota) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('O valor dos pagamentos deve cobrir o total da nota.')),
      );
      return;
    }

    setState(() => _isEmitting = true);

    try {
      final db = ref.read(databaseProvider);
      final empresa = _empresa!;

      // 1. Obter próximo número
      final numero = empresa.proximoNumero;
      final serie = empresa.serie;

      // 2. Criar a NFCe no banco
      final nfceId = await db.insertNfce(NfcesCompanion(
        empresaId: Value(empresa.id),
        numero: Value(numero),
        serie: Value(serie),
        status: const Value(NfceStatus.pendente),
        dataEmissao: Value(DateTime.now()),
        valorProdutos: Value(totalProdutos),
        valorDesconto: Value(totalDescontos),
        valorTotal: Value(totalNota),
        valorTroco: Value(troco),
        destCpfCnpj: Value(_cpfController.text.isNotEmpty ? _cpfController.text : null),
        destNome: Value(_nomeController.text.isNotEmpty ? _nomeController.text : null),
        tipoEmissao: const Value(1),
        ambiente: Value(empresa.ambiente),
        informacoesComplementares: Value(_infoCompController.text.isNotEmpty ? _infoCompController.text : null),
      ));

      // 3. Calcular impostos e inserir itens
      double totalIcms = 0, totalPis = 0, totalCofins = 0;
      // itensData reserved for future batch operations

      for (int i = 0; i < _itens.length; i++) {
        final item = _itens[i];
        final vProd = item.quantidade * item.valorUnitario;
        final bcIcms = vProd - item.desconto;
        final vIcms = bcIcms * item.icmsAliquota / 100;
        final vPis = bcIcms * item.pisAliquota / 100;
        final vCofins = bcIcms * item.cofinsAliquota / 100;

        totalIcms += vIcms;
        totalPis += vPis;
        totalCofins += vCofins;

        final companion = ItensNfceCompanion(
          nfceId: Value(nfceId),
          produtoId: Value(item.produto.id),
          numeroItem: Value(i + 1),
          descricao: Value(item.produto.descricao),
          ncm: Value(item.produto.ncm),
          cfop: Value(item.cfop),
          unidade: Value(item.produto.unidade),
          gtin: Value(item.produto.gtin),
          quantidade: Value(item.quantidade),
          valorUnitario: Value(item.valorUnitario),
          valorTotal: Value(vProd),
          valorDesconto: Value(item.desconto),
          icmsOrigem: Value(item.icmsOrigem),
          icmsCst: Value(item.icmsCst),
          icmsBaseCalculo: Value(bcIcms),
          icmsAliquota: Value(item.icmsAliquota),
          icmsValor: Value(vIcms),
          pisCst: Value(item.pisCst),
          pisBaseCalculo: Value(bcIcms),
          pisAliquota: Value(item.pisAliquota),
          pisValor: Value(vPis),
          cofinsCst: Value(item.cofinsCst),
          cofinsBaseCalculo: Value(bcIcms),
          cofinsAliquota: Value(item.cofinsAliquota),
          cofinsValor: Value(vCofins),
        );
        await db.insertItemNfce(companion);
      }

      // 4. Atualizar NFCe com totais de impostos
      await db.getNfce(nfceId);

      // Update impostos
      await (db.update(db.nfces)..where((n) => n.id.equals(nfceId))).write(NfcesCompanion(
        valorIcms: Value(totalIcms),
        valorPis: Value(totalPis),
        valorCofins: Value(totalCofins),
        valorTotalTributos: Value(totalIcms + totalPis + totalCofins),
      ));

      // 5. Inserir pagamentos
      // pagamentosData reserved for future batch operations
      for (final pag in _pagamentos) {
        if (pag.valor > 0) {
          await db.insertPagamento(PagamentosCompanion(
            nfceId: Value(nfceId),
            tipo: Value(pag.tipo),
            valor: Value(pag.valor),
          ));
        }
      }

      // 6. Recarregar dados completos
      final nfceAtualizada = await db.getNfce(nfceId);
      final itensDb = await db.getItensNfce(nfceId);
      final pagamentosDb = await db.getPagamentos(nfceId);

      // 7. Gerar chave de acesso e XML
      final codigoUf = SefazEndpoints.getCodigoUf(empresa.uf);
      if (codigoUf == null) throw Exception('UF inválida: ${empresa.uf}');

      final chaveAcesso = NfceXmlBuilder.gerarChaveAcesso(
        uf: codigoUf.toString(),
        dataEmissao: nfceAtualizada.dataEmissao,
        cnpj: empresa.cnpj,
        modelo: 65,
        serie: serie,
        numero: numero,
        tipoEmissao: 1,
        codigoNumerico: nfceId.toString().padLeft(8, '0'),
      );

      final xml = NfceXmlBuilder.buildXml(
        empresa: empresa,
        nfce: nfceAtualizada,
        itens: itensDb,
        pagamentos: pagamentosDb,
        chaveAcesso: chaveAcesso,
      );

      // 8. Assinar XML
      if (empresa.certificadoBytes == null) {
        throw Exception('Certificado digital não configurado na empresa.');
      }

      final certService = CertificateService();
      await certService.loadPfx(empresa.certificadoBytes!, empresa.certificadoSenha ?? '');

      if (!certService.isLoaded) {
        throw Exception('Não foi possível carregar o certificado digital.');
      }

      final xmlAssinado = XmlSignerService.signXml(
        xml: xml,
        privateKeyDer: certService.privateKeyBytes!,
        certificateBase64: base64Encode(certService.certificateBytes!),
        referenceUri: '#NFe$chaveAcesso',
      );

      // 9. Atualizar com chave e XML
      await (db.update(db.nfces)..where((n) => n.id.equals(nfceId))).write(NfcesCompanion(
        chaveAcesso: Value(chaveAcesso),
        xmlEnvio: Value(xmlAssinado),
      ));

      // 10. Transmitir para SEFAZ
      final sefaz = SefazClient(
        uf: empresa.uf,
        ambiente: empresa.ambiente,
        certificateBytes: empresa.certificadoBytes!,
        certificatePassword: empresa.certificadoSenha ?? '',
      );

      final resposta = await sefaz.autorizarNfce(xmlAssinado);

      if (resposta.success) {
        // Autorizada
        await (db.update(db.nfces)..where((n) => n.id.equals(nfceId))).write(NfcesCompanion(
          status: const Value(NfceStatus.autorizada),
          protocolo: Value(resposta.protocolo),
          xmlRetorno: Value(resposta.xmlRetorno),
          atualizadoEm: Value(DateTime.now()),
        ));
        await db.incrementarNumeroNfce(empresa.id);

        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('NFCe autorizada com sucesso!'), backgroundColor: Colors.green),
          );
          context.go('/nfce/$nfceId');
        }
      } else if (resposta.statusCode == 999) {
        // Sem conexão - contingência
        await (db.update(db.nfces)..where((n) => n.id.equals(nfceId))).write(const NfcesCompanion(
          status: Value(NfceStatus.contingencia),
        ));
        await db.incrementarNumeroNfce(empresa.id);

        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Sem conexão. NFCe salva em contingência.'), backgroundColor: Colors.orange),
          );
          context.go('/nfce/$nfceId');
        }
      } else {
        // Rejeitada
        await (db.update(db.nfces)..where((n) => n.id.equals(nfceId))).write(NfcesCompanion(
          status: const Value(NfceStatus.rejeitada),
          xmlRetorno: Value(resposta.xmlRetorno),
        ));

        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('NFCe rejeitada: ${resposta.message}'),
              backgroundColor: Colors.red,
              duration: const Duration(seconds: 5),
            ),
          );
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Erro na emissão: $e'), backgroundColor: Colors.red),
        );
      }
    } finally {
      if (mounted) setState(() => _isEmitting = false);
    }
  }
}

// ===== SEARCH DELEGATE PARA SELEÇÃO DE PRODUTO =====
class _ProdutoSearchDelegate extends SearchDelegate<Produto?> {
  final List<Produto> produtos;

  _ProdutoSearchDelegate(this.produtos)
      : super(searchFieldLabel: 'Buscar produto...');

  @override
  List<Widget> buildActions(BuildContext context) =>
      [IconButton(icon: const Icon(Icons.clear), onPressed: () => query = '')];

  @override
  Widget buildLeading(BuildContext context) =>
      IconButton(icon: const Icon(Icons.arrow_back), onPressed: () => close(context, null));

  @override
  Widget buildResults(BuildContext context) => _buildList();

  @override
  Widget buildSuggestions(BuildContext context) => _buildList();

  Widget _buildList() {
    final fmt = NumberFormat.currency(locale: 'pt_BR', symbol: 'R\$');
    final filtrados = query.isEmpty
        ? produtos
        : produtos.where((p) {
            final q = query.toLowerCase();
            return p.descricao.toLowerCase().contains(q) ||
                (p.codigo?.toLowerCase().contains(q) ?? false) ||
                (p.gtin?.contains(q) ?? false);
          }).toList();

    return ListView.builder(
      itemCount: filtrados.length,
      itemBuilder: (ctx, i) {
        final p = filtrados[i];
        return ListTile(
          title: Text(p.descricao),
          subtitle: Text('${p.codigo ?? ''} - ${fmt.format(p.preco)} / ${p.unidade}'),
          trailing: p.gtin != null ? Text(p.gtin!, style: const TextStyle(fontSize: 11)) : null,
          onTap: () => close(ctx, p),
        );
      },
    );
  }
}
