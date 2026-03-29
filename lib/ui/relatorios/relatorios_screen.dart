import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../data/database/app_database.dart';
import '../../data/database/tables/nfces.dart';
import '../../providers/providers.dart';

class RelatoriosScreen extends ConsumerStatefulWidget {
  const RelatoriosScreen({super.key});

  @override
  ConsumerState<RelatoriosScreen> createState() => _RelatoriosScreenState();
}

class _RelatoriosScreenState extends ConsumerState<RelatoriosScreen> {
  DateTime _inicio = DateTime.now().subtract(const Duration(days: 30));
  DateTime _fim = DateTime.now();
  Map<String, double>? _totais;
  List<Nfce>? _notas;
  bool _isLoading = false;

  final fmtMoeda = NumberFormat.currency(locale: 'pt_BR', symbol: 'R\$');
  final fmtData = DateFormat('dd/MM/yyyy');

  @override
  void initState() {
    super.initState();
    _gerarRelatorio();
  }

  Future<void> _gerarRelatorio() async {
    setState(() => _isLoading = true);
    try {
      final db = ref.read(databaseProvider);
      final totais = await db.getTotaisVendas(_inicio, _fim);
      final notas = await db.getNfcesPorPeriodo(_inicio, _fim);
      setState(() {
        _totais = totais;
        _notas = notas;
      });
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Relatórios de Vendas')),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Filtro de período
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Período', style: theme.textTheme.titleMedium),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              Expanded(
                                child: OutlinedButton.icon(
                                  onPressed: () async {
                                    final date = await showDatePicker(
                                      context: context,
                                      initialDate: _inicio,
                                      firstDate: DateTime(2020),
                                      lastDate: DateTime.now(),
                                    );
                                    if (date != null) setState(() => _inicio = date);
                                  },
                                  icon: const Icon(Icons.calendar_today, size: 16),
                                  label: Text(fmtData.format(_inicio)),
                                ),
                              ),
                              const Padding(
                                padding: EdgeInsets.symmetric(horizontal: 8),
                                child: Text('até'),
                              ),
                              Expanded(
                                child: OutlinedButton.icon(
                                  onPressed: () async {
                                    final date = await showDatePicker(
                                      context: context,
                                      initialDate: _fim,
                                      firstDate: DateTime(2020),
                                      lastDate: DateTime.now().add(const Duration(days: 1)),
                                    );
                                    if (date != null) setState(() => _fim = date);
                                  },
                                  icon: const Icon(Icons.calendar_today, size: 16),
                                  label: Text(fmtData.format(_fim)),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Center(
                            child: FilledButton.icon(
                              onPressed: _gerarRelatorio,
                              icon: const Icon(Icons.refresh),
                              label: const Text('Gerar Relatório'),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),

                  if (_totais != null) ...[
                    // Cards de resumo
                    Row(
                      children: [
                        Expanded(child: _buildResumoCard('Total Vendas', _totais!['totalVendas'] ?? 0, Colors.green, theme)),
                        const SizedBox(width: 8),
                        Expanded(child: _buildResumoCard('Total Descontos', _totais!['totalDescontos'] ?? 0, Colors.orange, theme)),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Expanded(child: _buildResumoCard('Total ICMS', _totais!['totalIcms'] ?? 0, Colors.blue, theme)),
                        const SizedBox(width: 8),
                        Expanded(child: _buildResumoCard('Total PIS', _totais!['totalPis'] ?? 0, Colors.purple, theme)),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Expanded(child: _buildResumoCard('Total COFINS', _totais!['totalCofins'] ?? 0, Colors.teal, theme)),
                        const SizedBox(width: 8),
                        Expanded(child: _buildResumoCard('Qtd Notas', (_totais!['quantidadeNotas'] ?? 0), Colors.indigo, theme, isMoeda: false)),
                      ],
                    ),
                    const SizedBox(height: 16),
                  ],

                  // Detalhamento por nota
                  if (_notas != null && _notas!.isNotEmpty) ...[
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Detalhamento (${_notas!.length} notas)', style: theme.textTheme.titleMedium),
                            const Divider(),
                            // Resumo por status
                            ..._buildResumoStatus(),
                            const Divider(),
                            // Lista
                            for (final nfce in _notas!)
                              ListTile(
                                dense: true,
                                leading: _statusIcon(nfce.status),
                                title: Text('NFCe nº ${nfce.numero}'),
                                subtitle: Text(fmtData.format(nfce.dataEmissao)),
                                trailing: Text(fmtMoeda.format(nfce.valorTotal)),
                              ),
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

  Widget _buildResumoCard(String label, double valor, Color color, ThemeData theme, {bool isMoeda = true}) {
    return Card(
      color: color.withValues(alpha: 0.1),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: theme.textTheme.bodySmall),
            const SizedBox(height: 4),
            Text(
              isMoeda ? fmtMoeda.format(valor) : valor.toStringAsFixed(0),
              style: theme.textTheme.titleMedium?.copyWith(color: color, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildResumoStatus() {
    if (_notas == null) return [];

    final contagem = <NfceStatus, int>{};
    for (final n in _notas!) {
      contagem[n.status] = (contagem[n.status] ?? 0) + 1;
    }

    return contagem.entries.map((e) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 2),
        child: Row(
          children: [
            _statusIcon(e.key),
            const SizedBox(width: 8),
            Text(_statusLabel(e.key)),
            const Spacer(),
            Text('${e.value}', style: const TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
      );
    }).toList();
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
    return Icon(icon, color: color, size: 20);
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
