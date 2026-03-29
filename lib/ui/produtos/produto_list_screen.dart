import 'package:drift/drift.dart' hide Column;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../data/database/app_database.dart';
import '../../providers/providers.dart';

class ProdutoListScreen extends ConsumerWidget {
  const ProdutoListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final produtos = ref.watch(produtosProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Produtos'),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () => _buscarProduto(context, ref),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.push('/produtos/novo'),
        child: const Icon(Icons.add),
      ),
      body: produtos.when(
        data: (list) => list.isEmpty
            ? const Center(child: Text('Nenhum produto cadastrado.\nClique em + para adicionar.', textAlign: TextAlign.center))
            : ListView.builder(
                itemCount: list.length,
                itemBuilder: (context, index) {
                  final p = list[index];
                  return ListTile(
                    leading: CircleAvatar(child: Text('${p.id}')),
                    title: Text(p.descricao),
                    subtitle: Text('NCM: ${p.ncm} | CFOP: ${p.cfop} | R\$ ${p.preco.toStringAsFixed(2)}'),
                    trailing: PopupMenuButton<String>(
                      onSelected: (action) => _onAction(context, ref, action, p),
                      itemBuilder: (context) => [
                        const PopupMenuItem(value: 'editar', child: Text('Editar')),
                        const PopupMenuItem(value: 'duplicar', child: Text('Duplicar')),
                        const PopupMenuItem(value: 'excluir', child: Text('Excluir')),
                      ],
                    ),
                    onTap: () => context.push('/produtos/${p.id}'),
                  );
                },
              ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Erro: $e')),
      ),
    );
  }

  void _onAction(BuildContext context, WidgetRef ref, String action, Produto p) async {
    final db = ref.read(databaseProvider);
    switch (action) {
      case 'editar':
        context.push('/produtos/${p.id}');
        break;
      case 'duplicar':
        await db.insertProduto(ProdutosCompanion.insert(
          descricao: '${p.descricao} (Cópia)',
          ncm: Value(p.ncm),
          cest: Value(p.cest),
          cfop: Value(p.cfop),
          unidade: Value(p.unidade),
          preco: Value(p.preco),
          gtin: Value(p.gtin),
          grupoTributacaoId: Value(p.grupoTributacaoId),
          informacoesAdicionais: Value(p.informacoesAdicionais),
          codigo: Value(p.codigo),
        ));
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Produto duplicado!')),
          );
        }
        break;
      case 'excluir':
        final confirm = await showDialog<bool>(
          context: context,
          builder: (ctx) => AlertDialog(
            title: const Text('Excluir Produto'),
            content: Text('Excluir "${p.descricao}"?'),
            actions: [
              TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancelar')),
              FilledButton(onPressed: () => Navigator.pop(ctx, true), child: const Text('Excluir')),
            ],
          ),
        );
        if (confirm == true) {
          await db.deleteProduto(p.id);
        }
        break;
    }
  }

  void _buscarProduto(BuildContext context, WidgetRef ref) {
    showSearch(context: context, delegate: _ProdutoSearchDelegate(ref));
  }
}

class _ProdutoSearchDelegate extends SearchDelegate<Produto?> {
  final WidgetRef ref;

  _ProdutoSearchDelegate(this.ref);

  @override
  List<Widget> buildActions(BuildContext context) => [
        IconButton(icon: const Icon(Icons.clear), onPressed: () => query = ''),
      ];

  @override
  Widget buildLeading(BuildContext context) =>
      IconButton(icon: const Icon(Icons.arrow_back), onPressed: () => close(context, null));

  @override
  Widget buildResults(BuildContext context) => _buildSearch(context);

  @override
  Widget buildSuggestions(BuildContext context) => _buildSearch(context);

  Widget _buildSearch(BuildContext context) {
    if (query.isEmpty) return const Center(child: Text('Digite para buscar'));

    final db = ref.read(databaseProvider);
    return FutureBuilder<List<Produto>>(
      future: db.buscarProdutos(query),
      builder: (context, snapshot) {
        if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());
        final results = snapshot.data!;
        if (results.isEmpty) return const Center(child: Text('Nenhum produto encontrado'));
        return ListView.builder(
          itemCount: results.length,
          itemBuilder: (context, index) {
            final p = results[index];
            return ListTile(
              title: Text(p.descricao),
              subtitle: Text('R\$ ${p.preco.toStringAsFixed(2)}'),
              onTap: () {
                close(context, p);
                context.push('/produtos/${p.id}');
              },
            );
          },
        );
      },
    );
  }
}
