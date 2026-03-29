import 'package:drift/drift.dart';
import 'nfces.dart';

/// Tabela de eventos (cancelamento, inutilização)
class Eventos extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get nfceId => integer().nullable().references(Nfces, #id)();
  TextColumn get tipo => text()(); // 'cancelamento', 'inutilizacao'
  TextColumn get chaveAcesso => text().nullable()();
  TextColumn get protocolo => text().nullable()();
  IntColumn get sequencia => integer().withDefault(const Constant(1))();
  TextColumn get justificativa => text().nullable()();
  TextColumn get xmlEnvio => text().nullable()();
  TextColumn get xmlRetorno => text().nullable()();
  IntColumn get codigoStatus => integer().nullable()();
  TextColumn get motivoStatus => text().nullable()();
  DateTimeColumn get dataEvento => dateTime().withDefault(currentDateAndTime)();
  // Para inutilização
  IntColumn get numeroInicial => integer().nullable()();
  IntColumn get numeroFinal => integer().nullable()();
  IntColumn get serie => integer().nullable()();
}
