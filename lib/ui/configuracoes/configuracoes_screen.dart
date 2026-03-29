import 'package:drift/drift.dart' hide Column;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/sefaz/sefaz_client.dart';
import '../../data/database/app_database.dart';
import '../../providers/providers.dart';

class ConfiguracoesScreen extends ConsumerStatefulWidget {
  const ConfiguracoesScreen({super.key});

  @override
  ConsumerState<ConfiguracoesScreen> createState() => _ConfiguracoesScreenState();
}

class _ConfiguracoesScreenState extends ConsumerState<ConfiguracoesScreen> {
  Empresa? _empresa;
  bool _isLoading = true;
  bool _isTestingSefaz = false;
  String? _sefazStatus;

  // Controllers criados uma vez e reutilizados
  final _serieController = TextEditingController();
  final _numeroController = TextEditingController();
  final _cscController = TextEditingController();
  final _cscIdController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadEmpresa();
  }

  Future<void> _loadEmpresa() async {
    final db = ref.read(databaseProvider);
    final empresa = await db.getEmpresaAtiva();
    setState(() {
      _empresa = empresa;
      _isLoading = false;
      // Atualizar controllers com dados da empresa
      _serieController.text = empresa?.serie.toString() ?? '1';
      _numeroController.text = empresa?.proximoNumero.toString() ?? '1';
      _cscController.text = empresa?.csc ?? '';
      _cscIdController.text = empresa?.cscId ?? '';
    });
  }

  @override
  void dispose() {
    _serieController.dispose();
    _numeroController.dispose();
    _cscController.dispose();
    _cscIdController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Configurações')),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Empresa ativa
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              const Icon(Icons.business),
                              const SizedBox(width: 8),
                              Text('Empresa Ativa', style: theme.textTheme.titleMedium),
                            ],
                          ),
                          const Divider(),
                          if (_empresa != null) ...[
                            Text(_empresa!.razaoSocial, style: const TextStyle(fontWeight: FontWeight.bold)),
                            Text('CNPJ: ${_empresa!.cnpj}'),
                            Text('UF: ${_empresa!.uf}'),
                            Text('Ambiente: ${_empresa!.ambiente == 2 ? "Homologação" : "Produção"}'),
                            const SizedBox(height: 8),
                            OutlinedButton(
                              onPressed: () => context.push('/empresas/${_empresa!.id}'),
                              child: const Text('Editar Empresa'),
                            ),
                          ] else ...[
                            const Text('Nenhuma empresa ativa'),
                            const SizedBox(height: 8),
                            FilledButton(
                              onPressed: () => context.push('/empresas/nova'),
                              child: const Text('Cadastrar Empresa'),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Ambiente
                  if (_empresa != null)
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                const Icon(Icons.cloud),
                                const SizedBox(width: 8),
                                Text('Ambiente SEFAZ', style: theme.textTheme.titleMedium),
                              ],
                            ),
                            const Divider(),
                            SegmentedButton<int>(
                              segments: const [
                                ButtonSegment(value: 2, label: Text('Homologação'), icon: Icon(Icons.science)),
                                ButtonSegment(value: 1, label: Text('Produção'), icon: Icon(Icons.public)),
                              ],
                              selected: {_empresa!.ambiente},
                              onSelectionChanged: (v) => _alterarAmbiente(v.first),
                            ),
                            const SizedBox(height: 12),
                            OutlinedButton.icon(
                              onPressed: _isTestingSefaz ? null : _testarConexaoSefaz,
                              icon: _isTestingSefaz
                                  ? const SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2))
                                  : const Icon(Icons.network_check),
                              label: Text(_isTestingSefaz ? 'Testando...' : 'Testar Conexão SEFAZ'),
                            ),
                            if (_sefazStatus != null) ...[
                              const SizedBox(height: 8),
                              Text(_sefazStatus!, style: TextStyle(
                                color: _sefazStatus!.contains('online') ? Colors.green : Colors.red,
                              )),
                            ],
                          ],
                        ),
                      ),
                    ),
                  const SizedBox(height: 16),

                  // Numeração NFCe
                  if (_empresa != null)
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                const Icon(Icons.format_list_numbered),
                                const SizedBox(width: 8),
                                Text('Numeração NFCe', style: theme.textTheme.titleMedium),
                              ],
                            ),
                            const Divider(),
                            _buildNumeracaoFields(),
                          ],
                        ),
                      ),
                    ),
                  const SizedBox(height: 16),

                  // CSC (Código de Segurança do Contribuinte)
                  if (_empresa != null)
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                const Icon(Icons.vpn_key),
                                const SizedBox(width: 8),
                                Text('CSC - QR Code', style: theme.textTheme.titleMedium),
                              ],
                            ),
                            const Divider(),
                            _buildCscField(),
                          ],
                        ),
                      ),
                    ),

                  const SizedBox(height: 32),

                  // Info
                  Card(
                    color: theme.colorScheme.surfaceContainerHighest,
                    child: const Padding(
                      padding: EdgeInsets.all(16),
                      child: Column(
                        children: [
                          Text('NFCe App', style: TextStyle(fontWeight: FontWeight.bold)),
                          SizedBox(height: 4),
                          Text('Versão 1.0.0'),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
    );
  }

  Widget _buildNumeracaoFields() {
    return Column(
      children: [
        TextField(
          controller: _serieController,
          decoration: const InputDecoration(labelText: 'Série'),
          keyboardType: TextInputType.number,
        ),
        const SizedBox(height: 8),
        TextField(
          controller: _numeroController,
          decoration: const InputDecoration(labelText: 'Próximo Número'),
          keyboardType: TextInputType.number,
        ),
        const SizedBox(height: 8),
        OutlinedButton(
          onPressed: () => _salvarNumeracao(
            int.tryParse(_serieController.text) ?? 1,
            int.tryParse(_numeroController.text) ?? 1,
          ),
          child: const Text('Salvar Numeração'),
        ),
      ],
    );
  }

  Widget _buildCscField() {
    return Column(
      children: [
        TextField(
          controller: _cscIdController,
          decoration: const InputDecoration(labelText: 'ID do CSC'),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: _cscController,
          decoration: const InputDecoration(labelText: 'Token CSC'),
        ),
        const SizedBox(height: 8),
        OutlinedButton(
          onPressed: () => _salvarCsc(_cscIdController.text, _cscController.text),
          child: const Text('Salvar CSC'),
        ),
      ],
    );
  }

  Future<void> _alterarAmbiente(int ambiente) async {
    if (_empresa == null) return;
    final db = ref.read(databaseProvider);
    await (db.update(db.empresas)..where((e) => e.id.equals(_empresa!.id))).write(EmpresasCompanion(
      ambiente: Value(ambiente),
    ));
    await _loadEmpresa();
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Ambiente alterado para ${ambiente == 2 ? "Homologação" : "Produção"}')),
      );
    }
  }

  Future<void> _testarConexaoSefaz() async {
    if (_empresa == null || _empresa!.certificadoBytes == null) {
      setState(() => _sefazStatus = 'Certificado não configurado.');
      return;
    }

    setState(() {
      _isTestingSefaz = true;
      _sefazStatus = null;
    });

    try {
      debugPrint('[SEFAZ] Iniciando teste de conexão...');
      debugPrint('[SEFAZ] UF: ${_empresa!.uf}, Ambiente: ${_empresa!.ambiente}');
      
      final sefaz = SefazClient(
        uf: _empresa!.uf,
        ambiente: _empresa!.ambiente,
        certificateBytes: _empresa!.certificadoBytes!,
        certificatePassword: _empresa!.certificadoSenha ?? '',
      );

      debugPrint('[SEFAZ] SefazClient criado, chamando statusServico()...');
      final resp = await sefaz.statusServico();
      debugPrint('[SEFAZ] Resposta: success=${resp.success}, statusCode=${resp.statusCode}, message=${resp.message}');
      
      setState(() {
        _sefazStatus = resp.success
            ? 'SEFAZ online - ${resp.message}'
            : 'SEFAZ indisponível - ${resp.message}';
      });
    } catch (e, stack) {
      debugPrint('[SEFAZ] ERRO: $e');
      debugPrint('[SEFAZ] Stack: $stack');
      setState(() => _sefazStatus = 'Erro: $e');
    } finally {
      setState(() => _isTestingSefaz = false);
    }
  }

  Future<void> _salvarNumeracao(int serie, int proximoNumero) async {
    if (_empresa == null) return;
    final db = ref.read(databaseProvider);
    await (db.update(db.empresas)..where((e) => e.id.equals(_empresa!.id))).write(EmpresasCompanion(
      serie: Value(serie),
      proximoNumero: Value(proximoNumero),
    ));
    await _loadEmpresa();
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Numeração salva com sucesso!'), backgroundColor: Colors.green),
      );
    }
  }

  Future<void> _salvarCsc(String cscId, String csc) async {
    if (_empresa == null) return;
    final db = ref.read(databaseProvider);
    await (db.update(db.empresas)..where((e) => e.id.equals(_empresa!.id))).write(EmpresasCompanion(
      cscId: Value(cscId),
      csc: Value(csc),
    ));
    await _loadEmpresa();
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('CSC salvo com sucesso!'), backgroundColor: Colors.green),
      );
    }
  }

}
