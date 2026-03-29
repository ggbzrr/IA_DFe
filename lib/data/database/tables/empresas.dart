import 'package:drift/drift.dart';

/// Tabela de empresas emissoras
class Empresas extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get cnpj => text().withLength(min: 14, max: 14)();
  TextColumn get razaoSocial => text()();
  TextColumn get nomeFantasia => text().nullable()();
  TextColumn get inscricaoEstadual => text().nullable()();
  TextColumn get inscricaoMunicipal => text().nullable()();
  IntColumn get crt => integer().withDefault(const Constant(1))();
  // Endereço
  TextColumn get logradouro => text().nullable()();
  TextColumn get numero => text().nullable()();
  TextColumn get complemento => text().nullable()();
  TextColumn get bairro => text().nullable()();
  TextColumn get codigoMunicipio => text().nullable()();
  TextColumn get municipio => text().nullable()();
  TextColumn get uf => text().withLength(min: 2, max: 2).withDefault(const Constant('SP'))();
  TextColumn get cep => text().nullable()();
  TextColumn get telefone => text().nullable()();
  // Configurações NFCe
  TextColumn get csc => text().nullable()();
  TextColumn get cscId => text().nullable()();
  IntColumn get ambiente => integer().withDefault(const Constant(2))();
  IntColumn get serie => integer().withDefault(const Constant(1))();
  IntColumn get proximoNumero => integer().withDefault(const Constant(1))();
  // Certificado
  TextColumn get certificadoPath => text().nullable()();
  BlobColumn get certificadoBytes => blob().nullable()();
  TextColumn get certificadoSenha => text().nullable()();
  DateTimeColumn get certificadoValidade => dateTime().nullable()();
  // Controle
  BoolColumn get ativo => boolean().withDefault(const Constant(true))();
  DateTimeColumn get criadoEm => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get atualizadoEm => dateTime().withDefault(currentDateAndTime)();
}
