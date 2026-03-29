import 'package:drift/drift.dart';

/// Tabela de clientes (destinatários da NFCe)
class Clientes extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get nome => text()();
  TextColumn get cpfCnpj => text().nullable()(); // CPF (11) ou CNPJ (14)
  TextColumn get email => text().nullable()();
  TextColumn get telefone => text().nullable()();
  // Endereço
  TextColumn get logradouro => text().nullable()();
  TextColumn get numero => text().nullable()();
  TextColumn get complemento => text().nullable()();
  TextColumn get bairro => text().nullable()();
  TextColumn get municipio => text().nullable()();
  TextColumn get uf => text().nullable()();
  TextColumn get cep => text().nullable()();
  // Controle
  BoolColumn get ativo => boolean().withDefault(const Constant(true))();
  DateTimeColumn get criadoEm => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get atualizadoEm => dateTime().withDefault(currentDateAndTime)();
}
