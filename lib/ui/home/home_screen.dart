import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../providers/providers.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final contingenciaCount = ref.watch(contadorContingenciaProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Emissor NFCe'),
        actions: [
          contingenciaCount.when(
            data: (count) => count > 0
                ? Badge(
                    label: Text('$count'),
                    child: IconButton(
                      icon: const Icon(Icons.cloud_off),
                      onPressed: () => _mostrarContingencia(context, ref),
                      tooltip: '$count nota(s) em contingência',
                    ),
                  )
                : const SizedBox.shrink(),
            loading: () => const SizedBox.shrink(),
            error: (_, __) => const SizedBox.shrink(),
          ),
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () => context.push('/configuracoes'),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: LayoutBuilder(
          builder: (context, constraints) {
            final crossAxisCount = constraints.maxWidth > 600 ? 4 : 2;
            return GridView.count(
              crossAxisCount: crossAxisCount,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              children: [
                _MenuCard(
                  icon: Icons.receipt_long,
                  title: 'NFCe',
                  subtitle: 'Notas fiscais',
                  color: Colors.blue,
                  onTap: () => context.push('/nfce'),
                ),
                _MenuCard(
                  icon: Icons.inventory_2,
                  title: 'Produtos',
                  subtitle: 'Cadastro de produtos',
                  color: Colors.orange,
                  onTap: () => context.push('/produtos'),
                ),
                _MenuCard(
                  icon: Icons.people,
                  title: 'Clientes',
                  subtitle: 'Cadastro de clientes',
                  color: Colors.cyan,
                  onTap: () => context.push('/clientes'),
                ),
                _MenuCard(
                  icon: Icons.account_balance,
                  title: 'Tributação',
                  subtitle: 'Grupos de tributação',
                  color: Colors.purple,
                  onTap: () => context.push('/tributacao'),
                ),
                _MenuCard(
                  icon: Icons.business,
                  title: 'Empresa',
                  subtitle: 'Dados da empresa',
                  color: Colors.teal,
                  onTap: () => context.push('/empresas'),
                ),
                _MenuCard(
                  icon: Icons.cancel,
                  title: 'Inutilização',
                  subtitle: 'Inutilizar numeração',
                  color: Colors.red,
                  onTap: () => context.push('/inutilizacao'),
                ),
                _MenuCard(
                  icon: Icons.bar_chart,
                  title: 'Relatórios',
                  subtitle: 'Vendas e totais',
                  color: Colors.indigo,
                  onTap: () => context.push('/relatorios'),
                ),
                _MenuCard(
                  icon: Icons.settings,
                  title: 'Configurações',
                  subtitle: 'Ambiente e certificado',
                  color: Colors.grey,
                  onTap: () => context.push('/configuracoes'),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  void _mostrarContingencia(BuildContext context, WidgetRef ref) async {
    final service = ref.read(contingenciaServiceProvider);
    final result = await service.transmitirPendentes();

    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            result.allSuccess
                ? 'Todas as notas foram transmitidas!'
                : 'Transmitidas: ${result.transmitidas}/${result.totalPendentes}',
          ),
        ),
      );
      ref.invalidate(contadorContingenciaProvider);
    }
  }
}

class _MenuCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;
  final VoidCallback onTap;

  const _MenuCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 48, color: color),
              const SizedBox(height: 8),
              Text(
                title,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 4),
              Text(
                subtitle,
                style: Theme.of(context).textTheme.bodySmall,
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
