import 'package:drift/drift.dart';
import 'grupos_tributacao.dart';

/// Tabela de produtos
class Produtos extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get codigo => text().nullable()();
  TextColumn get descricao => text()();
  TextColumn get ncm => text().withDefault(const Constant('00000000'))();
  TextColumn get cest => text().nullable()();
  TextColumn get cfop => text().withDefault(const Constant('5102'))();
  TextColumn get unidade => text().withDefault(const Constant('UN'))();
  RealColumn get preco => real().withDefault(const Constant(0.0))();
  TextColumn get gtin => text().nullable()(); // código de barras
  TextColumn get gtinTributario => text().nullable()();
  IntColumn get grupoTributacaoId => integer().nullable().references(GruposTributacao, #id)();
  // Informações adicionais
  TextColumn get informacoesAdicionais => text().nullable()();
  RealColumn get pesoLiquido => real().nullable()();
  RealColumn get pesoBruto => real().nullable()();
  // Controle
  BoolColumn get ativo => boolean().withDefault(const Constant(true))();
  DateTimeColumn get criadoEm => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get atualizadoEm => dateTime().withDefault(currentDateAndTime)();
}
