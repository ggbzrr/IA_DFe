import 'package:drift/drift.dart';
import 'nfces.dart';
import 'produtos.dart';

/// Tabela de itens da NFCe
class ItensNfce extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get nfceId => integer().references(Nfces, #id)();
  IntColumn get produtoId => integer().references(Produtos, #id)();
  IntColumn get numeroItem => integer()();
  // Dados do produto no momento da venda
  TextColumn get descricao => text()();
  TextColumn get ncm => text()();
  TextColumn get cfop => text()();
  TextColumn get unidade => text()();
  TextColumn get gtin => text().nullable()();
  RealColumn get quantidade => real()();
  RealColumn get valorUnitario => real()();
  RealColumn get valorTotal => real()();
  RealColumn get valorDesconto => real().withDefault(const Constant(0.0))();
  // Impostos do item
  IntColumn get icmsOrigem => integer().withDefault(const Constant(0))();
  TextColumn get icmsCst => text()();
  RealColumn get icmsBaseCalculo => real().withDefault(const Constant(0.0))();
  RealColumn get icmsAliquota => real().withDefault(const Constant(0.0))();
  RealColumn get icmsValor => real().withDefault(const Constant(0.0))();
  TextColumn get pisCst => text()();
  RealColumn get pisBaseCalculo => real().withDefault(const Constant(0.0))();
  RealColumn get pisAliquota => real().withDefault(const Constant(0.0))();
  RealColumn get pisValor => real().withDefault(const Constant(0.0))();
  TextColumn get cofinsCst => text()();
  RealColumn get cofinsBaseCalculo => real().withDefault(const Constant(0.0))();
  RealColumn get cofinsAliquota => real().withDefault(const Constant(0.0))();
  RealColumn get cofinsValor => real().withDefault(const Constant(0.0))();
  TextColumn get informacoesAdicionais => text().nullable()();
}
