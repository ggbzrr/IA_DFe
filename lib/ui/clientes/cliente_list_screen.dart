import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../data/database/app_database.dart';
import '../../providers/providers.dart';

class ClienteListScreen extends ConsumerWidget {
  const ClienteListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final clientes = ref.watch(clientesProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Clientes'),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () => _buscarCliente(context, ref),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.push('/clientes/novo'),
        child: const Icon(Icons.add),
      ),
      body: clientes.when(
        data: (list) => list.isEmpty
            ? const Center(
                child: Text(
                  'Nenhum cliente cadastrado.\nClique em + para adicionar.',
                  textAlign: TextAlign.center,
                ),
              )
            : ListView.builder(
                itemCount: list.length,
                itemBuilder: (context, index) {
                  final c = list[index];
                  return ListTile(
                    leading: CircleAvatar(
                      child: Text(c.nome.isNotEmpty ? c.nome[0].toUpperCase() : '?'),
                    ),
                    title: Text(c.nome),
                    subtitle: Text(c.cpfCnpj != null && c.cpfCnpj!.isNotEmpty
                        ? 'CPF/CNPJ: ${c.cpfCnpj}'
                        : 'Sem documento'),
                    trailing: PopupMenuButton<String>(
                      onSelected: (action) => _onAction(context, ref, action, c),
                      itemBuilder: (context) => const [
                        PopupMenuItem(value: 'editar', child: Text('Editar')),
                        PopupMenuItem(value: 'excluir', child: Text('Excluir')),
                      ],
                    ),
                    onTap: () => context.push('/clientes/${c.id}'),
                  );
                },
              ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Erro: $e')),
      ),
    );
  }

  void _onAction(BuildContext context, WidgetRef ref, String action, Cliente c) async {
    final db = ref.read(databaseProvider);
    switch (action) {
      case 'editar':
        context.push('/clientes/${c.id}');
        break;
      case 'excluir':
        final confirm = await showDialog<bool>(
          context: context,
          builder: (ctx) => AlertDialog(
            title: const Text('Excluir Cliente'),
            content: Text('Excluir "${c.nome}"?'),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(ctx, false),
                child: const Text('Cancelar'),
              ),
              FilledButton(
                onPressed: () => Navigator.pop(ctx, true),
                child: const Text('Excluir'),
              ),
            ],
          ),
        );
        if (confirm == true) {
          await db.deleteCliente(c.id);
        }
        break;
    }
  }

  void _buscarCliente(BuildContext context, WidgetRef ref) {
    showSearch(context: context, delegate: _ClienteSearchDelegate(ref));
  }
}

class _ClienteSearchDelegate extends SearchDelegate<Cliente?> {
  final WidgetRef ref;

  _ClienteSearchDelegate(this.ref);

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
    return FutureBuilder<List<Cliente>>(
      future: db.buscarClientes(query),
      builder: (context, snapshot) {
        if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());
        final results = snapshot.data!;
        if (results.isEmpty) return const Center(child: Text('Nenhum cliente encontrado'));
        return ListView.builder(
          itemCount: results.length,
          itemBuilder: (context, index) {
            final c = results[index];
            return ListTile(
              title: Text(c.nome),
              subtitle: Text(c.cpfCnpj ?? ''),
              onTap: () {
                close(context, c);
                context.push('/clientes/${c.id}');
              },
            );
          },
        );
      },
    );
  }
}
