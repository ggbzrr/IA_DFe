import 'package:drift/drift.dart';

/// Tabela de grupos de tributação
class GruposTributacao extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get nome => text()();
  // ICMS
  IntColumn get icmsOrigem => integer().withDefault(const Constant(0))();
  TextColumn get icmsCst => text().withDefault(const Constant('00'))();  // CST ou CSOSN
  RealColumn get icmsAliquota => real().withDefault(const Constant(0.0))();
  RealColumn get icmsReducao => real().withDefault(const Constant(0.0))();
  // ICMS ST
  RealColumn get icmsStAliquota => real().withDefault(const Constant(0.0))();
  RealColumn get icmsStMva => real().withDefault(const Constant(0.0))();
  // PIS
  TextColumn get pisCst => text().withDefault(const Constant('07'))();
  RealColumn get pisAliquota => real().withDefault(const Constant(0.0))();
  // COFINS
  TextColumn get cofinsCst => text().withDefault(const Constant('07'))();
  RealColumn get cofinsAliquota => real().withDefault(const Constant(0.0))();
  // IPI (para NFe quando necessário)
  TextColumn get ipiCst => text().withDefault(const Constant('99'))();
  RealColumn get ipiAliquota => real().withDefault(const Constant(0.0))();
  // Controle
  TextColumn get cfopDentroEstado => text().withDefault(const Constant('5102'))();
  TextColumn get cfopForaEstado => text().withDefault(const Constant('6102'))();
  BoolColumn get ativo => boolean().withDefault(const Constant(true))();
  DateTimeColumn get criadoEm => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get atualizadoEm => dateTime().withDefault(currentDateAndTime)();
}
