import 'package:drift/drift.dart';
import 'empresas.dart';
import 'clientes.dart';

/// Status da NFCe
enum NfceStatus {
  pendente,
  autorizada,
  cancelada,
  denegada,
  rejeitada,
  inutilizada,
  contingencia,
}

/// Tabela de NFCe emitidas
class Nfces extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get empresaId => integer().references(Empresas, #id)();
  IntColumn get numero => integer()();
  IntColumn get serie => integer().withDefault(const Constant(1))();
  TextColumn get chaveAcesso => text().nullable()();
  TextColumn get protocolo => text().nullable()();
  IntColumn get status => intEnum<NfceStatus>()();
  // XML
  TextColumn get xmlEnvio => text().nullable()();
  TextColumn get xmlRetorno => text().nullable()();
  TextColumn get xmlCancelamento => text().nullable()();
  // Dados da nota
  DateTimeColumn get dataEmissao => dateTime()();
  RealColumn get valorProdutos => real().withDefault(const Constant(0.0))();
  RealColumn get valorDesconto => real().withDefault(const Constant(0.0))();
  RealColumn get valorFrete => real().withDefault(const Constant(0.0))();
  RealColumn get valorOutros => real().withDefault(const Constant(0.0))();
  RealColumn get valorTotal => real().withDefault(const Constant(0.0))();
  RealColumn get valorTroco => real().withDefault(const Constant(0.0))();
  // Impostos totais
  RealColumn get valorIcms => real().withDefault(const Constant(0.0))();
  RealColumn get valorPis => real().withDefault(const Constant(0.0))();
  RealColumn get valorCofins => real().withDefault(const Constant(0.0))();
  RealColumn get valorTotalTributos => real().withDefault(const Constant(0.0))();
  // Destinatário
  IntColumn get clienteId => integer().nullable().references(Clientes, #id)()
      ;
  TextColumn get destCpfCnpj => text().nullable()();
  TextColumn get destNome => text().nullable()();
  // Emissão
  IntColumn get tipoEmissao => integer().withDefault(const Constant(1))();
  IntColumn get ambiente => integer().withDefault(const Constant(2))();
  TextColumn get informacoesComplementares => text().nullable()();
  // Controle
  DateTimeColumn get criadoEm => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get atualizadoEm => dateTime().withDefault(currentDateAndTime)();
}
