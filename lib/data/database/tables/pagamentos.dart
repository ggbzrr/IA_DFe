import 'package:drift/drift.dart';
import 'nfces.dart';

/// Tabela de pagamentos da NFCe
class Pagamentos extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get nfceId => integer().references(Nfces, #id)();
  TextColumn get tipo => text()(); // código tPag (01=Dinheiro, 03=Crédito, etc.)
  RealColumn get valor => real()();
  // Dados do cartão (quando aplicável)
  TextColumn get cnpjOperadora => text().nullable()();
  TextColumn get bandeira => text().nullable()();
  TextColumn get autorizacao => text().nullable()();
}
