import 'package:drift/drift.dart' hide Column;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../data/database/app_database.dart';
import '../../providers/providers.dart';

class GrupoTributacaoListScreen extends ConsumerWidget {
  const GrupoTributacaoListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final grupos = ref.watch(gruposTributacaoProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Grupos de Tributação')),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.push('/tributacao/novo'),
        child: const Icon(Icons.add),
      ),
      body: grupos.when(
        data: (list) => list.isEmpty
            ? const Center(child: Text('Nenhum grupo cadastrado.\nClique em + para adicionar.', textAlign: TextAlign.center))
            : ListView.builder(
                itemCount: list.length,
                itemBuilder: (context, index) {
                  final g = list[index];
                  return ListTile(
                    leading: CircleAvatar(child: Text('${g.id}')),
                    title: Text(g.nome),
                    subtitle: Text(
                      'ICMS CST: ${g.icmsCst} (${g.icmsAliquota}%) | '
                      'PIS: ${g.pisCst} | COFINS: ${g.cofinsCst}',
                    ),
                    trailing: PopupMenuButton<String>(
                      onSelected: (action) => _onAction(context, ref, action, g),
                      itemBuilder: (context) => [
                        const PopupMenuItem(value: 'editar', child: Text('Editar')),
                        const PopupMenuItem(value: 'duplicar', child: Text('Duplicar')),
                        const PopupMenuItem(value: 'excluir', child: Text('Excluir')),
                      ],
                    ),
                    onTap: () => context.push('/tributacao/${g.id}'),
                  );
                },
              ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Erro: $e')),
      ),
    );
  }

  void _onAction(BuildContext context, WidgetRef ref, String action, GruposTributacaoData g) async {
    final db = ref.read(databaseProvider);
    switch (action) {
      case 'editar':
        context.push('/tributacao/${g.id}');
        break;
      case 'duplicar':
        await db.insertGrupoTributacao(GruposTributacaoCompanion.insert(
          nome: '${g.nome} (Cópia)',
          icmsOrigem: Value(g.icmsOrigem),
          icmsCst: Value(g.icmsCst),
          icmsAliquota: Value(g.icmsAliquota),
          icmsReducao: Value(g.icmsReducao),
          pisCst: Value(g.pisCst),
          pisAliquota: Value(g.pisAliquota),
          cofinsCst: Value(g.cofinsCst),
          cofinsAliquota: Value(g.cofinsAliquota),
          cfopDentroEstado: Value(g.cfopDentroEstado),
          cfopForaEstado: Value(g.cfopForaEstado),
        ));
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Grupo duplicado!')),
          );
        }
        break;
      case 'excluir':
        final confirm = await showDialog<bool>(
          context: context,
          builder: (ctx) => AlertDialog(
            title: const Text('Excluir Grupo'),
            content: Text('Excluir "${g.nome}"?'),
            actions: [
              TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancelar')),
              FilledButton(onPressed: () => Navigator.pop(ctx, true), child: const Text('Excluir')),
            ],
          ),
        );
        if (confirm == true) {
          await db.deleteGrupoTributacao(g.id);
        }
        break;
    }
  }
}
