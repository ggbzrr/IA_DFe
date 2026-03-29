import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../providers/providers.dart';

class EmpresaListScreen extends ConsumerWidget {
  const EmpresaListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final empresas = ref.watch(empresasProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Empresas')),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.push('/empresas/nova'),
        child: const Icon(Icons.add),
      ),
      body: empresas.when(
        data: (list) => list.isEmpty
            ? const Center(child: Text('Nenhuma empresa cadastrada.\nClique em + para adicionar.', textAlign: TextAlign.center))
            : ListView.builder(
                itemCount: list.length,
                itemBuilder: (context, index) {
                  final e = list[index];
                  return ListTile(
                    leading: CircleAvatar(
                      child: Icon(e.ativo ? Icons.business : Icons.business_outlined),
                    ),
                    title: Text(e.nomeFantasia ?? e.razaoSocial),
                    subtitle: Text('CNPJ: ${_formatCnpj(e.cnpj)} | ${e.uf} | ${e.ambiente == 1 ? "Produção" : "Homologação"}'),
                    trailing: e.ativo
                        ? const Chip(label: Text('Ativa', style: TextStyle(fontSize: 11)))
                        : null,
                    onTap: () => context.push('/empresas/${e.id}'),
                  );
                },
              ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Erro: $e')),
      ),
    );
  }

  String _formatCnpj(String cnpj) {
    if (cnpj.length != 14) return cnpj;
    return '${cnpj.substring(0, 2)}.${cnpj.substring(2, 5)}.${cnpj.substring(5, 8)}/'
        '${cnpj.substring(8, 12)}-${cnpj.substring(12, 14)}';
  }
}
