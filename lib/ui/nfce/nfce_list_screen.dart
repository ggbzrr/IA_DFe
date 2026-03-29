import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../data/database/app_database.dart';
import '../../data/database/tables/nfces.dart';
import '../../providers/providers.dart';

class NfceListScreen extends ConsumerStatefulWidget {
  const NfceListScreen({super.key});

  @override
  ConsumerState<NfceListScreen> createState() => _NfceListScreenState();
}

class _NfceListScreenState extends ConsumerState<NfceListScreen> {
  NfceStatus? _filtroStatus;
  DateTimeRange? _filtroPeriodo;

  @override
  Widget build(BuildContext context) {
    final nfcesAsync = ref.watch(nfcesProvider);
    final fmt = DateFormat('dd/MM/yyyy HH:mm');
    final fmtMoeda = NumberFormat.currency(locale: 'pt_BR', symbol: 'R\$');

    return Scaffold(
      appBar: AppBar(
        title: const Text('Notas Fiscais (NFCe)'),
        actions: [
          PopupMenuButton<NfceStatus?>(
            icon: Icon(_filtroStatus != null ? Icons.filter_alt : Icons.filter_alt_outlined),
            tooltip: 'Filtrar por status',
            onSelected: (v) => setState(() => _filtroStatus = v),
            itemBuilder: (_) => [
              const PopupMenuItem(value: null, child: Text('Todos')),
              ...NfceStatus.values.map((s) => PopupMenuItem(
                    value: s,
                    child: Text(_statusLabel(s)),
                  )),
            ],
          ),
          IconButton(
            icon: const Icon(Icons.date_range),
            tooltip: 'Filtrar por período',
            onPressed: _selecionarPeriodo,
          ),
        ],
      ),
      body: nfcesAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Erro: $e')),
        data: (nfces) {
          var lista = nfces;

          if (_filtroStatus != null) {
            lista = lista.where((n) => n.status == _filtroStatus).toList();
          }
          if (_filtroPeriodo != null) {
            lista = lista.where((n) {
              final dt = n.dataEmissao;
              return dt.isAfter(_filtroPeriodo!.start.subtract(const Duration(days: 1))) &&
                  dt.isBefore(_filtroPeriodo!.end.add(const Duration(days: 1)));
            }).toList();
          }

          if (lista.isEmpty) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.receipt_long, size: 64, color: Theme.of(context).colorScheme.outline),
                  const SizedBox(height: 16),
                  const Text('Nenhuma NFCe encontrada'),
                  if (_filtroStatus != null || _filtroPeriodo != null)
                    TextButton(
                      onPressed: () => setState(() {
                        _filtroStatus = null;
                        _filtroPeriodo = null;
                      }),
                      child: const Text('Limpar filtros'),
                    ),
                ],
              ),
            );
          }

          return ListView.builder(
            itemCount: lista.length,
            itemBuilder: (_, i) {
              final n = lista[i];
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                child: ListTile(
                  leading: _statusIcon(n.status),
                  title: Text('NFCe nº ${n.numero} - Série ${n.serie}'),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(fmtMoeda.format(n.valorTotal)),
                      Text(fmt.format(n.dataEmissao)),
                      if (n.chaveAcesso != null)
                        Text(
                          'Chave: ${n.chaveAcesso!.substring(0, 22)}...',
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                    ],
                  ),
                  trailing: PopupMenuButton<String>(
                    onSelected: (action) => _onAction(action, n),
                    itemBuilder: (_) => [
                      const PopupMenuItem(value: 'ver', child: Text('Ver Detalhes')),
                      if (n.status == NfceStatus.pendente || n.status == NfceStatus.rejeitada)
                        const PopupMenuItem(value: 'enviar', child: Text('Enviar para SEFAZ')),
                      if (n.status == NfceStatus.autorizada)
                        const PopupMenuItem(value: 'cancelar', child: Text('Cancelar')),
                      const PopupMenuItem(value: 'duplicar', child: Text('Duplicar')),
                    ],
                  ),
                  onTap: () => context.push('/nfce/${n.id}'),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push('/nfce/nova'),
        icon: const Icon(Icons.add),
        label: const Text('Nova NFCe'),
      ),
    );
  }

  void _onAction(String action, Nfce n) {
    switch (action) {
      case 'ver':
        context.push('/nfce/${n.id}');
        break;
      case 'enviar':
        _enviarNfce(n);
        break;
      case 'cancelar':
        context.push('/cancelamento/${n.id}');
        break;
      case 'duplicar':
        context.push('/nfce/duplicar/${n.id}');
        break;
    }
  }

  Future<void> _enviarNfce(Nfce nfce) async {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Enviando NFCe para SEFAZ...')),
    );
    
    try {
      final db = ref.read(databaseProvider);
      final empresa = await db.getEmpresa(nfce.empresaId);
      
      if (empresa.certificadoBytes == null) {
        throw Exception('Certificado não configurado');
      }
      
      // Importar serviços necessários
      final nfceService = ref.read(nfceServiceProvider);
      final result = await nfceService.emitirNfce(
        nfceId: nfce.id,
        empresa: empresa,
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
        ref.invalidate(nfcesProvider);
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

  Future<void> _selecionarPeriodo() async {
    final range = await showDateRangePicker(
      context: context,
      firstDate: DateTime(2020),
      lastDate: DateTime.now().add(const Duration(days: 1)),
      initialDateRange: _filtroPeriodo,
    );
    if (range != null) {
      setState(() => _filtroPeriodo = range);
    }
  }

  Widget _statusIcon(NfceStatus status) {
    final (IconData icon, Color color) = switch (status) {
      NfceStatus.pendente => (Icons.hourglass_empty, Colors.orange),
      NfceStatus.autorizada => (Icons.check_circle, Colors.green),
      NfceStatus.cancelada => (Icons.cancel, Colors.red),
      NfceStatus.denegada => (Icons.block, Colors.red),
      NfceStatus.rejeitada => (Icons.error, Colors.deepOrange),
      NfceStatus.inutilizada => (Icons.do_not_disturb, Colors.grey),
      NfceStatus.contingencia => (Icons.wifi_off, Colors.amber),
    };
    return Icon(icon, color: color);
  }

  String _statusLabel(NfceStatus s) => switch (s) {
        NfceStatus.pendente => 'Pendente',
        NfceStatus.autorizada => 'Autorizada',
        NfceStatus.cancelada => 'Cancelada',
        NfceStatus.denegada => 'Denegada',
        NfceStatus.rejeitada => 'Rejeitada',
        NfceStatus.inutilizada => 'Inutilizada',
        NfceStatus.contingencia => 'Contingência',
      };
}
