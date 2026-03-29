import 'package:go_router/go_router.dart';

import '../ui/home/home_screen.dart';
import '../ui/empresa/empresa_list_screen.dart';
import '../ui/empresa/empresa_form_screen.dart';
import '../ui/produtos/produto_list_screen.dart';
import '../ui/produtos/produto_form_screen.dart';
import '../ui/clientes/cliente_list_screen.dart';
import '../ui/clientes/cliente_form_screen.dart';
import '../ui/tributacao/grupo_tributacao_list_screen.dart';
import '../ui/tributacao/grupo_tributacao_form_screen.dart';
import '../ui/nfce/nfce_list_screen.dart';
import '../ui/nfce/nfce_form_screen.dart';
import '../ui/nfce/nfce_detail_screen.dart';
import '../ui/cancelamento/cancelamento_screen.dart';
import '../ui/inutilizacao/inutilizacao_screen.dart';
import '../ui/relatorios/relatorios_screen.dart';
import '../ui/configuracoes/configuracoes_screen.dart';

final goRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const HomeScreen(),
    ),
    // Empresa
    GoRoute(
      path: '/empresas',
      builder: (context, state) => const EmpresaListScreen(),
    ),
    GoRoute(
      path: '/empresas/nova',
      builder: (context, state) => const EmpresaFormScreen(),
    ),
    GoRoute(
      path: '/empresas/:id',
      builder: (context, state) => EmpresaFormScreen(
        empresaId: int.tryParse(state.pathParameters['id'] ?? ''),
      ),
    ),
    // Produtos
    GoRoute(
      path: '/produtos',
      builder: (context, state) => const ProdutoListScreen(),
    ),
    GoRoute(
      path: '/produtos/novo',
      builder: (context, state) => const ProdutoFormScreen(),
    ),
    GoRoute(
      path: '/produtos/:id',
      builder: (context, state) => ProdutoFormScreen(
        produtoId: int.tryParse(state.pathParameters['id'] ?? ''),
      ),
    ),
    // Clientes
    GoRoute(
      path: '/clientes',
      builder: (context, state) => const ClienteListScreen(),
    ),
    GoRoute(
      path: '/clientes/novo',
      builder: (context, state) => const ClienteFormScreen(),
    ),
    GoRoute(
      path: '/clientes/:id',
      builder: (context, state) => ClienteFormScreen(
        clienteId: int.tryParse(state.pathParameters['id'] ?? ''),
      ),
    ),
    // Grupo Tributação
    GoRoute(
      path: '/tributacao',
      builder: (context, state) => const GrupoTributacaoListScreen(),
    ),
    GoRoute(
      path: '/tributacao/novo',
      builder: (context, state) => const GrupoTributacaoFormScreen(),
    ),
    GoRoute(
      path: '/tributacao/:id',
      builder: (context, state) => GrupoTributacaoFormScreen(
        grupoId: int.tryParse(state.pathParameters['id'] ?? ''),
      ),
    ),
    // NFCe
    GoRoute(
      path: '/nfce',
      builder: (context, state) => const NfceListScreen(),
    ),
    GoRoute(
      path: '/nfce/nova',
      builder: (context, state) => const NfceFormScreen(),
    ),
    GoRoute(
      path: '/nfce/duplicar/:id',
      builder: (context, state) => NfceFormScreen(
        duplicarDeId: int.tryParse(state.pathParameters['id'] ?? ''),
      ),
    ),
    GoRoute(
      path: '/nfce/:id',
      builder: (context, state) => NfceDetailScreen(
        nfceId: int.tryParse(state.pathParameters['id'] ?? '') ?? 0,
      ),
    ),
    // Cancelamento
    GoRoute(
      path: '/cancelamento/:id',
      builder: (context, state) => CancelamentoScreen(
        nfceId: int.tryParse(state.pathParameters['id'] ?? '') ?? 0,
      ),
    ),
    // Inutilização
    GoRoute(
      path: '/inutilizacao',
      builder: (context, state) => const InutilizacaoScreen(),
    ),
    // Relatórios
    GoRoute(
      path: '/relatorios',
      builder: (context, state) => const RelatoriosScreen(),
    ),
    // Configurações
    GoRoute(
      path: '/configuracoes',
      builder: (context, state) => const ConfiguracoesScreen(),
    ),
  ],
);
