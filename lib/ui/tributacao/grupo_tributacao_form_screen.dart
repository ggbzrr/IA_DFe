import 'package:drift/drift.dart' hide Column;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/constants/fiscal_constants.dart';
import '../../data/database/app_database.dart';
import '../../providers/providers.dart';

class GrupoTributacaoFormScreen extends ConsumerStatefulWidget {
  final int? grupoId;
  const GrupoTributacaoFormScreen({super.key, this.grupoId});

  @override
  ConsumerState<GrupoTributacaoFormScreen> createState() => _GrupoTributacaoFormScreenState();
}

class _GrupoTributacaoFormScreenState extends ConsumerState<GrupoTributacaoFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nomeController = TextEditingController();
  final _icmsAliqController = TextEditingController(text: '0.00');
  final _icmsReducaoController = TextEditingController(text: '0.00');
  final _icmsStAliqController = TextEditingController(text: '0.00');
  final _icmsStMvaController = TextEditingController(text: '0.00');
  final _pisAliqController = TextEditingController(text: '0.00');
  final _cofinsAliqController = TextEditingController(text: '0.00');
  final _cfopDentroController = TextEditingController(text: '5102');
  final _cfopForaController = TextEditingController(text: '6102');

  int _icmsOrigem = 0;
  String _icmsCst = '00';
  String _pisCst = '07';
  String _cofinsCst = '07';
  bool _isLoading = false;

  bool get isEditing => widget.grupoId != null;

  @override
  void initState() {
    super.initState();
    if (isEditing) _loadGrupo();
  }

  Future<void> _loadGrupo() async {
    final db = ref.read(databaseProvider);
    final g = await db.getGrupoTributacao(widget.grupoId!);
    setState(() {
      _nomeController.text = g.nome;
      _icmsOrigem = g.icmsOrigem;
      _icmsCst = g.icmsCst;
      _icmsAliqController.text = g.icmsAliquota.toStringAsFixed(2);
      _icmsReducaoController.text = g.icmsReducao.toStringAsFixed(2);
      _icmsStAliqController.text = g.icmsStAliquota.toStringAsFixed(2);
      _icmsStMvaController.text = g.icmsStMva.toStringAsFixed(2);
      _pisCst = g.pisCst;
      _pisAliqController.text = g.pisAliquota.toStringAsFixed(2);
      _cofinsCst = g.cofinsCst;
      _cofinsAliqController.text = g.cofinsAliquota.toStringAsFixed(2);
      _cfopDentroController.text = g.cfopDentroEstado;
      _cfopForaController.text = g.cfopForaEstado;
    });
  }

  @override
  void dispose() {
    _nomeController.dispose();
    _icmsAliqController.dispose();
    _icmsReducaoController.dispose();
    _icmsStAliqController.dispose();
    _icmsStMvaController.dispose();
    _pisAliqController.dispose();
    _cofinsAliqController.dispose();
    _cfopDentroController.dispose();
    _cfopForaController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(isEditing ? 'Editar Grupo' : 'Novo Grupo de Tributação')),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    TextFormField(
                      controller: _nomeController,
                      decoration: const InputDecoration(labelText: 'Nome do Grupo *'),
                      validator: (v) => v == null || v.isEmpty ? 'Campo obrigatório' : null,
                    ),
                    const SizedBox(height: 16),

                    // ICMS
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('ICMS', style: Theme.of(context).textTheme.titleMedium),
                            const SizedBox(height: 8),
                            DropdownButtonFormField<int>(
                              value: _icmsOrigem,
                              decoration: const InputDecoration(labelText: 'Origem'),
                              items: FiscalConstants.origens.entries
                                  .map((e) => DropdownMenuItem(value: e.key, child: Text('${e.key} - ${e.value}')))
                                  .toList(),
                              onChanged: (v) => setState(() => _icmsOrigem = v!),
                            ),
                            const SizedBox(height: 8),
                            DropdownButtonFormField<String>(
                              value: FiscalConstants.cstIcms.containsKey(_icmsCst) ? _icmsCst : null,
                              decoration: const InputDecoration(labelText: 'CST ICMS'),
                              items: [
                                ...FiscalConstants.cstIcms.entries
                                    .map((e) => DropdownMenuItem(value: e.key, child: Text('${e.key} - ${e.value}'))),
                                const DropdownMenuItem(value: null, child: Text('CSOSN (Simples Nacional)')),
                              ],
                              onChanged: (v) {
                                if (v != null) setState(() => _icmsCst = v);
                              },
                            ),
                            const SizedBox(height: 8),
                            if (!FiscalConstants.cstIcms.containsKey(_icmsCst))
                              DropdownButtonFormField<String>(
                                value: FiscalConstants.csosn.containsKey(_icmsCst) ? _icmsCst : '102',
                                decoration: const InputDecoration(labelText: 'CSOSN'),
                                items: FiscalConstants.csosn.entries
                                    .map((e) => DropdownMenuItem(value: e.key, child: Text('${e.key} - ${e.value}')))
                                    .toList(),
                                onChanged: (v) => setState(() => _icmsCst = v ?? '102'),
                              ),
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                Expanded(
                                  child: TextFormField(
                                    controller: _icmsAliqController,
                                    decoration: const InputDecoration(labelText: 'Alíquota ICMS %'),
                                    keyboardType: const TextInputType.numberWithOptions(decimal: true),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: TextFormField(
                                    controller: _icmsReducaoController,
                                    decoration: const InputDecoration(labelText: 'Redução BC %'),
                                    keyboardType: const TextInputType.numberWithOptions(decimal: true),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),

                    // PIS
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('PIS', style: Theme.of(context).textTheme.titleMedium),
                            const SizedBox(height: 8),
                            DropdownButtonFormField<String>(
                              value: _pisCst,
                              decoration: const InputDecoration(labelText: 'CST PIS'),
                              items: FiscalConstants.cstPisCofins.entries
                                  .map((e) => DropdownMenuItem(value: e.key, child: Text('${e.key} - ${e.value}')))
                                  .toList(),
                              onChanged: (v) => setState(() => _pisCst = v ?? '07'),
                            ),
                            const SizedBox(height: 8),
                            TextFormField(
                              controller: _pisAliqController,
                              decoration: const InputDecoration(labelText: 'Alíquota PIS %'),
                              keyboardType: const TextInputType.numberWithOptions(decimal: true),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),

                    // COFINS
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('COFINS', style: Theme.of(context).textTheme.titleMedium),
                            const SizedBox(height: 8),
                            DropdownButtonFormField<String>(
                              value: _cofinsCst,
                              decoration: const InputDecoration(labelText: 'CST COFINS'),
                              items: FiscalConstants.cstPisCofins.entries
                                  .map((e) => DropdownMenuItem(value: e.key, child: Text('${e.key} - ${e.value}')))
                                  .toList(),
                              onChanged: (v) => setState(() => _cofinsCst = v ?? '07'),
                            ),
                            const SizedBox(height: 8),
                            TextFormField(
                              controller: _cofinsAliqController,
                              decoration: const InputDecoration(labelText: 'Alíquota COFINS %'),
                              keyboardType: const TextInputType.numberWithOptions(decimal: true),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),

                    // CFOP
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('CFOP', style: Theme.of(context).textTheme.titleMedium),
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                Expanded(
                                  child: TextFormField(
                                    controller: _cfopDentroController,
                                    decoration: const InputDecoration(labelText: 'Dentro do Estado'),
                                    maxLength: 4,
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: TextFormField(
                                    controller: _cfopForaController,
                                    decoration: const InputDecoration(labelText: 'Fora do Estado'),
                                    maxLength: 4,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),

                    FilledButton.icon(
                      onPressed: _salvar,
                      icon: const Icon(Icons.save),
                      label: Text(isEditing ? 'Salvar Alterações' : 'Cadastrar Grupo'),
                    ),
                  ],
                ),
              ),
            ),
    );
  }

  Future<void> _salvar() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isLoading = true);

    try {
      final db = ref.read(databaseProvider);
      final companion = GruposTributacaoCompanion(
        id: isEditing ? Value(widget.grupoId!) : const Value.absent(),
        nome: Value(_nomeController.text),
        icmsOrigem: Value(_icmsOrigem),
        icmsCst: Value(_icmsCst),
        icmsAliquota: Value(double.tryParse(_icmsAliqController.text) ?? 0),
        icmsReducao: Value(double.tryParse(_icmsReducaoController.text) ?? 0),
        icmsStAliquota: Value(double.tryParse(_icmsStAliqController.text) ?? 0),
        icmsStMva: Value(double.tryParse(_icmsStMvaController.text) ?? 0),
        pisCst: Value(_pisCst),
        pisAliquota: Value(double.tryParse(_pisAliqController.text) ?? 0),
        cofinsCst: Value(_cofinsCst),
        cofinsAliquota: Value(double.tryParse(_cofinsAliqController.text) ?? 0),
        cfopDentroEstado: Value(_cfopDentroController.text),
        cfopForaEstado: Value(_cfopForaController.text),
        ativo: const Value(true),
        atualizadoEm: Value(DateTime.now()),
      );

      if (isEditing) {
        await db.updateGrupoTributacao(companion);
      } else {
        await db.insertGrupoTributacao(companion);
      }

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(isEditing ? 'Grupo atualizado!' : 'Grupo cadastrado!')),
        );
        context.pop();
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Erro: $e')));
      }
    } finally {
      setState(() => _isLoading = false);
    }
  }
}
