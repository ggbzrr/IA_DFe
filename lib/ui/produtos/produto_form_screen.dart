import 'package:drift/drift.dart' hide Column;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/constants/fiscal_constants.dart';
import '../../data/database/app_database.dart';
import '../../providers/providers.dart';

class ProdutoFormScreen extends ConsumerStatefulWidget {
  final int? produtoId;

  const ProdutoFormScreen({super.key, this.produtoId});

  @override
  ConsumerState<ProdutoFormScreen> createState() => _ProdutoFormScreenState();
}

class _ProdutoFormScreenState extends ConsumerState<ProdutoFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _codigoController = TextEditingController();
  final _descricaoController = TextEditingController();
  final _ncmController = TextEditingController(text: '00000000');
  final _cestController = TextEditingController();
  final _cfopController = TextEditingController(text: '5102');
  final _precoController = TextEditingController(text: '0.00');
  final _gtinController = TextEditingController();
  final _infoController = TextEditingController();

  String _unidade = 'UN';
  int? _grupoTributacaoId;
  bool _isLoading = false;

  bool get isEditing => widget.produtoId != null;

  @override
  void initState() {
    super.initState();
    if (isEditing) _loadProduto();
  }

  Future<void> _loadProduto() async {
    final db = ref.read(databaseProvider);
    final p = await db.getProduto(widget.produtoId!);
    setState(() {
      _codigoController.text = p.codigo ?? '';
      _descricaoController.text = p.descricao;
      _ncmController.text = p.ncm;
      _cestController.text = p.cest ?? '';
      _cfopController.text = p.cfop;
      _precoController.text = p.preco.toStringAsFixed(2);
      _gtinController.text = p.gtin ?? '';
      _infoController.text = p.informacoesAdicionais ?? '';
      _unidade = p.unidade;
      _grupoTributacaoId = p.grupoTributacaoId;
    });
  }

  @override
  void dispose() {
    _codigoController.dispose();
    _descricaoController.dispose();
    _ncmController.dispose();
    _cestController.dispose();
    _cfopController.dispose();
    _precoController.dispose();
    _gtinController.dispose();
    _infoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final grupos = ref.watch(gruposTributacaoProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(isEditing ? 'Editar Produto' : 'Novo Produto'),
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
                    Row(
                      children: [
                        Expanded(
                          child: TextFormField(
                            controller: _codigoController,
                            decoration: const InputDecoration(labelText: 'Código'),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: TextFormField(
                            controller: _gtinController,
                            decoration: const InputDecoration(labelText: 'GTIN (Código de Barras)'),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: _descricaoController,
                      decoration: const InputDecoration(labelText: 'Descrição *'),
                      validator: (v) => v == null || v.isEmpty ? 'Campo obrigatório' : null,
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: TextFormField(
                            controller: _ncmController,
                            decoration: const InputDecoration(labelText: 'NCM *'),
                            maxLength: 8,
                            validator: (v) => v == null || v.length != 8 ? 'NCM deve ter 8 dígitos' : null,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: TextFormField(
                            controller: _cestController,
                            decoration: const InputDecoration(labelText: 'CEST'),
                            maxLength: 7,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: DropdownButtonFormField<String>(
                            value: _unidade,
                            decoration: const InputDecoration(labelText: 'Unidade'),
                            items: FiscalConstants.unidadesMedida
                                .map((u) => DropdownMenuItem(value: u, child: Text(u)))
                                .toList(),
                            onChanged: (v) => setState(() => _unidade = v!),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: _precoController,
                      decoration: const InputDecoration(labelText: 'Preço Unitário *', prefixText: 'R\$ '),
                      keyboardType: const TextInputType.numberWithOptions(decimal: true),
                      validator: (v) {
                        if (v == null || v.isEmpty) return 'Campo obrigatório';
                        if (double.tryParse(v) == null) return 'Valor inválido';
                        return null;
                      },
                    ),
                    const SizedBox(height: 12),
                    grupos.when(
                      data: (list) => DropdownButtonFormField<int?>(
                        value: _grupoTributacaoId,
                        decoration: const InputDecoration(labelText: 'Grupo de Tributação'),
                        items: [
                          const DropdownMenuItem(value: null, child: Text('Nenhum')),
                          ...list.map((g) => DropdownMenuItem(value: g.id, child: Text(g.nome))),
                        ],
                        onChanged: (v) => setState(() => _grupoTributacaoId = v),
                      ),
                      loading: () => const LinearProgressIndicator(),
                      error: (e, _) => Text('Erro: $e'),
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: _infoController,
                      decoration: const InputDecoration(labelText: 'Informações Adicionais'),
                      maxLines: 2,
                    ),
                    const SizedBox(height: 24),
                    FilledButton.icon(
                      onPressed: _salvar,
                      icon: const Icon(Icons.save),
                      label: Text(isEditing ? 'Salvar Alterações' : 'Cadastrar Produto'),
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
      final companion = ProdutosCompanion(
        id: isEditing ? Value(widget.produtoId!) : const Value.absent(),
        codigo: Value(_codigoController.text.isEmpty ? null : _codigoController.text),
        descricao: Value(_descricaoController.text),
        ncm: Value(_ncmController.text),
        cest: Value(_cestController.text.isEmpty ? null : _cestController.text),
        cfop: Value(_cfopController.text),
        unidade: Value(_unidade),
        preco: Value(double.parse(_precoController.text)),
        gtin: Value(_gtinController.text.isEmpty ? null : _gtinController.text),
        grupoTributacaoId: Value(_grupoTributacaoId),
        informacoesAdicionais: Value(_infoController.text.isEmpty ? null : _infoController.text),
        ativo: const Value(true),
        atualizadoEm: Value(DateTime.now()),
      );

      if (isEditing) {
        await db.updateProduto(companion);
      } else {
        await db.insertProduto(companion);
      }

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(isEditing ? 'Produto atualizado!' : 'Produto cadastrado!')),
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
