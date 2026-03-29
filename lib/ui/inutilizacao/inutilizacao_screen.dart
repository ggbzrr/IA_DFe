import 'package:drift/drift.dart' hide Column;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/sefaz/sefaz_client.dart';
import '../../data/database/app_database.dart';
import '../../data/database/tables/nfces.dart';
import '../../providers/providers.dart';

class InutilizacaoScreen extends ConsumerStatefulWidget {
  const InutilizacaoScreen({super.key});

  @override
  ConsumerState<InutilizacaoScreen> createState() => _InutilizacaoScreenState();
}

class _InutilizacaoScreenState extends ConsumerState<InutilizacaoScreen> {
  final _formKey = GlobalKey<FormState>();
  final _inicioController = TextEditingController();
  final _fimController = TextEditingController();
  final _justificativaController = TextEditingController();
  int _serie = 1;
  bool _isProcessing = false;

  @override
  void dispose() {
    _inicioController.dispose();
    _fimController.dispose();
    _justificativaController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Inutilização de Numeração')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Card(
                color: Colors.amber.shade50,
                child: const Padding(
                  padding: EdgeInsets.all(16),
                  child: Column(
                    children: [
                      Icon(Icons.info_outline, color: Colors.amber, size: 40),
                      SizedBox(height: 8),
                      Text(
                        'Inutilize faixas de numeração que foram perdidas '
                        'por falhas no sistema ou outros motivos.',
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              DropdownButtonFormField<int>(
                value: _serie,
                decoration: const InputDecoration(
                  labelText: 'Série',
                  border: OutlineInputBorder(),
                ),
                items: List.generate(10, (i) => DropdownMenuItem(value: i + 1, child: Text('${i + 1}'))),
                onChanged: (v) => setState(() => _serie = v ?? 1),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: _inicioController,
                      decoration: const InputDecoration(
                        labelText: 'Número Inicial *',
                        border: OutlineInputBorder(),
                      ),
                      keyboardType: TextInputType.number,
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                      validator: (v) => v == null || v.isEmpty ? 'Obrigatório' : null,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: TextFormField(
                      controller: _fimController,
                      decoration: const InputDecoration(
                        labelText: 'Número Final *',
                        border: OutlineInputBorder(),
                      ),
                      keyboardType: TextInputType.number,
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                      validator: (v) => v == null || v.isEmpty ? 'Obrigatório' : null,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _justificativaController,
                decoration: const InputDecoration(
                  labelText: 'Justificativa *',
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
                onPressed: _isProcessing ? null : _inutilizar,
                icon: _isProcessing
                    ? const SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2))
                    : const Icon(Icons.do_not_disturb),
                label: Text(_isProcessing ? 'Processando...' : 'Inutilizar Numeração'),
                style: FilledButton.styleFrom(backgroundColor: Colors.deepOrange),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _inutilizar() async {
    if (!_formKey.currentState!.validate()) return;

    final inicio = int.tryParse(_inicioController.text);
    final fim = int.tryParse(_fimController.text);

    if (inicio == null || fim == null || inicio > fim) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Número inicial deve ser menor ou igual ao final.')),
      );
      return;
    }

    setState(() => _isProcessing = true);

    try {
      final db = ref.read(databaseProvider);
      final empresa = await db.getEmpresaAtiva();

      if (empresa == null) {
        throw Exception('Nenhuma empresa ativa cadastrada.');
      }

      final sefaz = SefazClient(
        uf: empresa.uf,
        ambiente: empresa.ambiente,
        certificateBytes: empresa.certificadoBytes!,
        certificatePassword: empresa.certificadoSenha ?? '',
      );

      final resposta = await sefaz.inutilizar(
        cnpj: empresa.cnpj,
        serie: _serie,
        numeroInicial: inicio,
        numeroFinal: fim,
        justificativa: _justificativaController.text.trim(),
        ano: DateTime.now().year % 100,
      );

      if (resposta.success) {
        // Registrar cada número inutilizado no banco
        for (int num = inicio; num <= fim; num++) {
          await db.insertNfce(NfcesCompanion(
            empresaId: Value(empresa.id),
            numero: Value(num),
            serie: Value(_serie),
            status: const Value(NfceStatus.inutilizada),
            dataEmissao: Value(DateTime.now()),
          ));
        }

        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Numeração inutilizada com sucesso!'), backgroundColor: Colors.green),
          );
          context.pop();
        }
      } else {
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
      if (mounted) setState(() => _isProcessing = false);
    }
  }
}
