import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/database/app_database.dart';
import '../core/sefaz/contingencia_service.dart';
import '../core/services/nfce_service.dart';

/// Provider global do banco de dados
final databaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase();
  ref.onDispose(() => db.close());
  return db;
});

/// Provider do serviço de contingência
final contingenciaServiceProvider = Provider<ContingenciaService>((ref) {
  final db = ref.watch(databaseProvider);
  final service = ContingenciaService(db);
  service.iniciarMonitoramento();
  ref.onDispose(() => service.pararMonitoramento());
  return service;
});

// ==================== EMPRESA ====================

final empresasProvider = StreamProvider<List<Empresa>>((ref) {
  final db = ref.watch(databaseProvider);
  return db.watchEmpresas();
});

final empresaAtivaProvider = FutureProvider<Empresa?>((ref) {
  final db = ref.watch(databaseProvider);
  return db.getEmpresaAtiva();
});

// ==================== GRUPO TRIBUTAÇÃO ====================

final gruposTributacaoProvider = StreamProvider<List<GruposTributacaoData>>((ref) {
  final db = ref.watch(databaseProvider);
  return db.watchGruposTributacao();
});

// ==================== PRODUTO ====================

final produtosProvider = StreamProvider<List<Produto>>((ref) {
  final db = ref.watch(databaseProvider);
  return db.watchProdutos();
});

// ==================== CLIENTE ====================

final clientesProvider = StreamProvider<List<Cliente>>((ref) {
  final db = ref.watch(databaseProvider);
  return db.watchClientes();
});

// ==================== NFCE ====================

final nfcesProvider = StreamProvider<List<Nfce>>((ref) {
  final db = ref.watch(databaseProvider);
  return db.watchNfces();
});

/// Provider do serviço de emissão de NFCe
final nfceServiceProvider = Provider<NfceService>((ref) {
  final db = ref.watch(databaseProvider);
  return NfceService(db);
});

final nfcesContingenciaProvider = StreamProvider<List<Nfce>>((ref) {
  final db = ref.watch(databaseProvider);
  return db.watchNfcesContingencia();
});

/// Provider para a contagem de notas em contingência (badge)
final contadorContingenciaProvider = FutureProvider<int>((ref) {
  final contingencia = ref.watch(contingenciaServiceProvider);
  return contingencia.contarPendentes();
});
