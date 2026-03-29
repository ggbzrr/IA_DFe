import 'package:drift/drift.dart' hide Column;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../data/database/app_database.dart';
import '../../providers/providers.dart';

class ClienteFormScreen extends ConsumerStatefulWidget {
  final int? clienteId;

  const ClienteFormScreen({super.key, this.clienteId});

  @override
  ConsumerState<ClienteFormScreen> createState() => _ClienteFormScreenState();
}

class _ClienteFormScreenState extends ConsumerState<ClienteFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nomeController = TextEditingController();
  final _cpfCnpjController = TextEditingController();
  final _emailController = TextEditingController();
  final _telefoneController = TextEditingController();
  final _logradouroController = TextEditingController();
  final _numeroController = TextEditingController();
  final _complementoController = TextEditingController();
  final _bairroController = TextEditingController();
  final _municipioController = TextEditingController();
  final _cepController = TextEditingController();

  String? _uf;
  bool _isLoading = false;

  bool get isEditing => widget.clienteId != null;

  @override
  void initState() {
    super.initState();
    if (isEditing) _loadCliente();
  }

  Future<void> _loadCliente() async {
    final db = ref.read(databaseProvider);
    final c = await db.getCliente(widget.clienteId!);
    setState(() {
      _nomeController.text = c.nome;
      _cpfCnpjController.text = c.cpfCnpj ?? '';
      _emailController.text = c.email ?? '';
      _telefoneController.text = c.telefone ?? '';
      _logradouroController.text = c.logradouro ?? '';
      _numeroController.text = c.numero ?? '';
      _complementoController.text = c.complemento ?? '';
      _bairroController.text = c.bairro ?? '';
      _municipioController.text = c.municipio ?? '';
      _cepController.text = c.cep ?? '';
      _uf = c.uf;
    });
  }

  @override
  void dispose() {
    _nomeController.dispose();
    _cpfCnpjController.dispose();
    _emailController.dispose();
    _telefoneController.dispose();
    _logradouroController.dispose();
    _numeroController.dispose();
    _complementoController.dispose();
    _bairroController.dispose();
    _municipioController.dispose();
    _cepController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(isEditing ? 'Editar Cliente' : 'Novo Cliente'),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Dados Pessoais
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Dados do Cliente',
                                style: Theme.of(context).textTheme.titleMedium),
                            const SizedBox(height: 8),
                            TextFormField(
                              controller: _nomeController,
                              decoration: const InputDecoration(labelText: 'Nome *'),
                              validator: (v) =>
                                  v == null || v.isEmpty ? 'Campo obrigatório' : null,
                            ),
                            const SizedBox(height: 12),
                            TextFormField(
                              controller: _cpfCnpjController,
                              decoration: const InputDecoration(
                                labelText: 'CPF / CNPJ',
                                hintText: 'Apenas números',
                              ),
                              keyboardType: TextInputType.number,
                              maxLength: 14,
                              validator: (v) {
                                if (v == null || v.isEmpty) return null;
                                final digits = v.replaceAll(RegExp(r'[^\d]'), '');
                                if (digits.length != 11 && digits.length != 14) {
                                  return 'CPF deve ter 11 dígitos ou CNPJ 14';
                                }
                                return null;
                              },
                            ),
                            const SizedBox(height: 12),
                            Row(
                              children: [
                                Expanded(
                                  child: TextFormField(
                                    controller: _emailController,
                                    decoration: const InputDecoration(labelText: 'E-mail'),
                                    keyboardType: TextInputType.emailAddress,
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: TextFormField(
                                    controller: _telefoneController,
                                    decoration: const InputDecoration(labelText: 'Telefone'),
                                    keyboardType: TextInputType.phone,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Endereço
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Endereço', style: Theme.of(context).textTheme.titleMedium),
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                Expanded(
                                  flex: 3,
                                  child: TextFormField(
                                    controller: _logradouroController,
                                    decoration: const InputDecoration(labelText: 'Logradouro'),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: TextFormField(
                                    controller: _numeroController,
                                    decoration: const InputDecoration(labelText: 'Número'),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                Expanded(
                                  child: TextFormField(
                                    controller: _complementoController,
                                    decoration: const InputDecoration(labelText: 'Complemento'),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: TextFormField(
                                    controller: _bairroController,
                                    decoration: const InputDecoration(labelText: 'Bairro'),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                Expanded(
                                  child: TextFormField(
                                    controller: _municipioController,
                                    decoration: const InputDecoration(labelText: 'Município'),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: DropdownButtonFormField<String>(
                                    value: _uf,
                                    decoration: const InputDecoration(labelText: 'UF'),
                                    items: [null, 'AC','AL','AM','AP','BA','CE','DF','ES','GO','MA','MG','MS','MT',
                                            'PA','PB','PE','PI','PR','RJ','RN','RO','RR','RS','SC','SE','SP','TO']
                                        .map((uf) => DropdownMenuItem(
                                            value: uf,
                                            child: Text(uf ?? 'Selecione')))
                                        .toList(),
                                    onChanged: (v) => setState(() => _uf = v),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: TextFormField(
                                    controller: _cepController,
                                    decoration: const InputDecoration(labelText: 'CEP'),
                                    keyboardType: TextInputType.number,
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
                      label: Text(isEditing ? 'Salvar Alterações' : 'Cadastrar Cliente'),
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
      final cpfCnpj = _cpfCnpjController.text.replaceAll(RegExp(r'[^\d]'), '');
      final companion = ClientesCompanion(
        id: isEditing ? Value(widget.clienteId!) : const Value.absent(),
        nome: Value(_nomeController.text),
        cpfCnpj: Value(cpfCnpj.isEmpty ? null : cpfCnpj),
        email: Value(_emailController.text.isEmpty ? null : _emailController.text),
        telefone: Value(_telefoneController.text.isEmpty ? null : _telefoneController.text),
        logradouro: Value(_logradouroController.text.isEmpty ? null : _logradouroController.text),
        numero: Value(_numeroController.text.isEmpty ? null : _numeroController.text),
        complemento: Value(_complementoController.text.isEmpty ? null : _complementoController.text),
        bairro: Value(_bairroController.text.isEmpty ? null : _bairroController.text),
        municipio: Value(_municipioController.text.isEmpty ? null : _municipioController.text),
        uf: Value(_uf),
        cep: Value(_cepController.text.isEmpty ? null : _cepController.text),
        ativo: const Value(true),
        atualizadoEm: Value(DateTime.now()),
      );

      if (isEditing) {
        await db.updateCliente(companion);
      } else {
        await db.insertCliente(companion);
      }

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(isEditing ? 'Cliente atualizado!' : 'Cliente cadastrado!')),
        );
        context.pop();
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Erro: $e')),
        );
      }
    } finally {
      setState(() => _isLoading = false);
    }
  }
}
