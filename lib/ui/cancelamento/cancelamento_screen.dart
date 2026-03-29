import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/sefaz/sefaz_client.dart';
import '../../data/database/app_database.dart';
import '../../data/database/tables/nfces.dart';
import '../../providers/providers.dart';
import 'package:drift/drift.dart' hide Column;

class CancelamentoScreen extends ConsumerStatefulWidget {
  final int nfceId;
  const CancelamentoScreen({super.key, required this.nfceId});

  @override
  ConsumerState<CancelamentoScreen> createState() => _CancelamentoScreenState();
}

class _CancelamentoScreenState extends ConsumerState<CancelamentoScreen> {
  final _justificativaController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  Nfce? _nfce;
  Empresa? _empresa;
  bool _isLoading = true;
  bool _isCancelling = false;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    final db = ref.read(databaseProvider);
    final nfce = await db.getNfce(widget.nfceId);
    final empresa = await db.getEmpresa(nfce.empresaId);
    setState(() {
      _nfce = nfce;
      _empresa = empresa;
      _isLoading = false;
    });
  }

  @override
  void dispose() {
    _justificativaController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Cancelar NFCe')),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _nfce == null
              ? const Center(child: Text('NFCe não encontrada'))
              : SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Card(
                          color: Colors.red.shade50,
                          child: Padding(
                            padding: const EdgeInsets.all(16),
                            child: Column(
                              children: [
                                const Icon(Icons.warning_amber, color: Colors.red, size: 48),
                                const SizedBox(height: 8),
                                const Text(
                                  'Atenção: Esta ação é irreversível!',
                                  style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold, fontSize: 16),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  'NFCe nº ${_nfce!.numero} - Série ${_nfce!.serie}',
                                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                                ),
                                if (_nfce!.chaveAcesso != null) ...[
                                  const SizedBox(height: 4),
                                  Text(
                                    'Chave: ${_nfce!.chaveAcesso}',
                                    style: const TextStyle(fontSize: 11),
                                  ),
                                ],
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 24),
                        TextFormField(
                          controller: _justificativaController,
                          decoration: const InputDecoration(
                            labelText: 'Justificativa do Cancelamento *',
                            hintText: 'Mínimo 15 caracteres',
                            border: OutlineInputBorder(),
                          ),
                          maxLines: 3,
                          maxLength: 255,
                          validator: (v) {
                            if (v == null || v.trim().length < 15) {
                              return 'Justificativa deve ter no mínimo 15 caracteres';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 24),
                        FilledButton.icon(
                          onPressed: _isCancelling ? null : _cancelar,
                          icon: _isCancelling
                              ? const SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2))
                              : const Icon(Icons.cancel),
                          label: Text(_isCancelling ? 'Cancelando...' : 'Confirmar Cancelamento'),
                          style: FilledButton.styleFrom(backgroundColor: Colors.red),
                        ),
                      ],
                    ),
                  ),
                ),
    );
  }

  Future<void> _cancelar() async {
    if (!_formKey.currentState!.validate()) return;
    if (_nfce == null || _empresa == null) return;

    if (_nfce!.status != NfceStatus.autorizada) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Somente NFCe autorizadas podem ser canceladas.')),
      );
      return;
    }

    setState(() => _isCancelling = true);

    try {
      final db = ref.read(databaseProvider);
      final empresa = _empresa!;
      final nfce = _nfce!;

      final sefaz = SefazClient(
        uf: empresa.uf,
        ambiente: empresa.ambiente,
        certificateBytes: empresa.certificadoBytes!,
        certificatePassword: empresa.certificadoSenha ?? '',
      );

      final resposta = await sefaz.cancelarNfce(
        chaveAcesso: nfce.chaveAcesso!,
        protocolo: nfce.protocolo!,
        justificativa: _justificativaController.text.trim(),
        cnpj: empresa.cnpj,
        sequencia: 1,
      );

      if (resposta.success) {
        await (db.update(db.nfces)..where((n) => n.id.equals(nfce.id))).write(NfcesCompanion(
          status: const Value(NfceStatus.cancelada),
          xmlCancelamento: Value(resposta.xmlRetorno),
        ));

        await db.insertEvento(EventosCompanion(
          nfceId: Value(nfce.id),
          tipo: const Value('cancelamento'),
          sequencia: const Value(1),
          protocolo: Value(resposta.protocolo),
          chaveAcesso: Value(nfce.chaveAcesso),
          dataEvento: Value(DateTime.now()),
          justificativa: Value(_justificativaController.text.trim()),
          xmlEnvio: Value(resposta.xmlRetorno),
          xmlRetorno: Value(resposta.xmlRetorno),
          codigoStatus: Value(resposta.statusCode),
          motivoStatus: Value(resposta.message),
        ));

        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('NFCe cancelada com sucesso!'), backgroundColor: Colors.green),
          );
          context.pop();
        }
      } else {
        await db.insertEvento(EventosCompanion(
          nfceId: Value(nfce.id),
          tipo: const Value('cancelamento'),
          sequencia: const Value(1),
          dataEvento: Value(DateTime.now()),
          justificativa: Value(_justificativaController.text.trim()),
          codigoStatus: Value(resposta.statusCode),
          motivoStatus: Value(resposta.message),
        ));

        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Erro: ${resposta.message}'), backgroundColor: Colors.red),
          );
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Erro: $e'), backgroundColor: Colors.red),
        );
      }
    } finally {
      if (mounted) setState(() => _isCancelling = false);
    }
  }
}
