import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import 'tables/tables.dart';

part 'app_database.g.dart';

@DriftDatabase(tables: [
  Empresas,
  GruposTributacao,
  Produtos,
  Clientes,
  Nfces,
  ItensNfce,
  Pagamentos,
  Eventos,
])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  AppDatabase.forTesting(super.e);

  @override
  int get schemaVersion => 3;

  @override
  MigrationStrategy get migration {
    return MigrationStrategy(
      onCreate: (Migrator m) async {
        await m.createAll();
      },
      onUpgrade: (Migrator m, int from, int to) async {
        if (from < 2) {
          await m.createTable(clientes);
        }
        if (from < 3) {
          await m.addColumn(nfces, nfces.clienteId);
        }
      },
    );
  }

  // ==================== EMPRESA ====================

  Future<List<Empresa>> getEmpresas() => select(empresas).get();

  Stream<List<Empresa>> watchEmpresas() => select(empresas).watch();

  Future<Empresa> getEmpresa(int id) =>
      (select(empresas)..where((e) => e.id.equals(id))).getSingle();

  Future<Empresa?> getEmpresaAtiva() =>
      (select(empresas)..where((e) => e.ativo.equals(true))).getSingleOrNull();

  Future<int> insertEmpresa(EmpresasCompanion empresa) =>
      into(empresas).insert(empresa);

  Future<bool> updateEmpresa(EmpresasCompanion empresa) =>
      update(empresas).replace(empresa);

  Future<int> deleteEmpresa(int id) =>
      (delete(empresas)..where((e) => e.id.equals(id))).go();

  Future<void> incrementarNumeroNfce(int empresaId) async {
    final empresa = await getEmpresa(empresaId);
    await (update(empresas)..where((e) => e.id.equals(empresaId))).write(
      EmpresasCompanion(
        proximoNumero: Value(empresa.proximoNumero + 1),
        atualizadoEm: Value(DateTime.now()),
      ),
    );
  }

  // ==================== GRUPO TRIBUTAÇÃO ====================

  Future<List<GruposTributacaoData>> getGruposTributacao() =>
      select(gruposTributacao).get();

  Stream<List<GruposTributacaoData>> watchGruposTributacao() =>
      select(gruposTributacao).watch();

  Future<GruposTributacaoData> getGrupoTributacao(int id) =>
      (select(gruposTributacao)..where((g) => g.id.equals(id))).getSingle();

  Future<int> insertGrupoTributacao(GruposTributacaoCompanion grupo) =>
      into(gruposTributacao).insert(grupo);

  Future<bool> updateGrupoTributacao(GruposTributacaoCompanion grupo) =>
      update(gruposTributacao).replace(grupo);

  Future<int> deleteGrupoTributacao(int id) =>
      (delete(gruposTributacao)..where((g) => g.id.equals(id))).go();

  // ==================== PRODUTO ====================

  Future<List<Produto>> getProdutos() => select(produtos).get();

  Stream<List<Produto>> watchProdutos() => select(produtos).watch();

  Future<List<Produto>> getProdutosPaginado({int limit = 200, int offset = 0}) =>
      (select(produtos)..limit(limit, offset: offset)).get();

  Future<int> countProdutos() async {
    final count = countAll();
    final query = selectOnly(produtos)..addColumns([count]);
    final result = await query.getSingle();
    return result.read(count) ?? 0;
  }

  Future<Produto> getProduto(int id) =>
      (select(produtos)..where((p) => p.id.equals(id))).getSingle();

  Future<int> insertProduto(ProdutosCompanion produto) =>
      into(produtos).insert(produto);

  Future<bool> updateProduto(ProdutosCompanion produto) =>
      update(produtos).replace(produto);

  Future<int> deleteProduto(int id) =>
      (delete(produtos)..where((p) => p.id.equals(id))).go();

  Future<List<Produto>> buscarProdutos(String termo) {
    return (select(produtos)
          ..where((p) =>
              p.descricao.like('%$termo%') |
              p.codigo.like('%$termo%') |
              p.gtin.like('%$termo%')))
        .get();
  }

  // ==================== CLIENTE ====================

  Future<List<Cliente>> getClientes() => select(clientes).get();

  Stream<List<Cliente>> watchClientes() => select(clientes).watch();

  Future<List<Cliente>> getClientesPaginado({int limit = 200, int offset = 0}) =>
      (select(clientes)..limit(limit, offset: offset)).get();

  Future<int> countClientes() async {
    final count = countAll();
    final query = selectOnly(clientes)..addColumns([count]);
    final result = await query.getSingle();
    return result.read(count) ?? 0;
  }

  Future<Cliente> getCliente(int id) =>
      (select(clientes)..where((c) => c.id.equals(id))).getSingle();

  Future<int> insertCliente(ClientesCompanion cliente) =>
      into(clientes).insert(cliente);

  Future<bool> updateCliente(ClientesCompanion cliente) =>
      update(clientes).replace(cliente);

  Future<int> deleteCliente(int id) =>
      (delete(clientes)..where((c) => c.id.equals(id))).go();

  Future<List<Cliente>> buscarClientes(String termo) {
    return (select(clientes)
          ..where((c) =>
              c.nome.like('%$termo%') |
              c.cpfCnpj.like('%$termo%')))
        .get();
  }

  // ==================== NFCE ====================

  Future<List<Nfce>> getNfces() =>
      (select(nfces)..orderBy([(n) => OrderingTerm.desc(n.dataEmissao)])).get();

  Stream<List<Nfce>> watchNfces() =>
      (select(nfces)..orderBy([(n) => OrderingTerm.desc(n.dataEmissao)])).watch();

  Future<List<Nfce>> getNfcesPaginado({int limit = 200, int offset = 0}) =>
      (select(nfces)
            ..orderBy([(n) => OrderingTerm.desc(n.dataEmissao)])
            ..limit(limit, offset: offset))
          .get();

  Future<int> countNfces() async {
    final count = countAll();
    final query = selectOnly(nfces)..addColumns([count]);
    final result = await query.getSingle();
    return result.read(count) ?? 0;
  }

  Future<List<Nfce>> buscarNfces(String termo) {
    return (select(nfces)
          ..where((n) =>
              n.numero.cast<String>().like('%$termo%') |
              n.chaveAcesso.like('%$termo%') |
              n.destNome.like('%$termo%') |
              n.destCpfCnpj.like('%$termo%'))
          ..orderBy([(n) => OrderingTerm.desc(n.dataEmissao)]))
        .get();
  }

  Future<Nfce> getNfce(int id) =>
      (select(nfces)..where((n) => n.id.equals(id))).getSingle();

  Future<Nfce?> getNfcePorChave(String chaveAcesso) =>
      (select(nfces)..where((n) => n.chaveAcesso.equals(chaveAcesso))).getSingleOrNull();

  Future<int> insertNfce(NfcesCompanion nfce) =>
      into(nfces).insert(nfce);

  Future<bool> updateNfce(NfcesCompanion nfce) =>
      update(nfces).replace(nfce);

  Future<List<Nfce>> getNfcesPorStatus(NfceStatus status) =>
      (select(nfces)..where((n) => n.status.equalsValue(status))).get();

  Future<List<Nfce>> getNfcesPorPeriodo(DateTime inicio, DateTime fim) =>
      (select(nfces)
            ..where((n) =>
                n.dataEmissao.isBiggerOrEqualValue(inicio) &
                n.dataEmissao.isSmallerOrEqualValue(fim))
            ..orderBy([(n) => OrderingTerm.desc(n.dataEmissao)]))
          .get();

  Stream<List<Nfce>> watchNfcesContingencia() =>
      (select(nfces)..where((n) => n.status.equalsValue(NfceStatus.contingencia)))
          .watch();

  // ==================== ITENS NFCE ====================

  Future<List<ItensNfceData>> getItensNfce(int nfceId) =>
      (select(itensNfce)
            ..where((i) => i.nfceId.equals(nfceId))
            ..orderBy([(i) => OrderingTerm.asc(i.numeroItem)]))
          .get();

  Future<int> insertItemNfce(ItensNfceCompanion item) =>
      into(itensNfce).insert(item);

  Future<int> deleteItensNfce(int nfceId) =>
      (delete(itensNfce)..where((i) => i.nfceId.equals(nfceId))).go();

  // ==================== PAGAMENTO ====================

  Future<List<Pagamento>> getPagamentos(int nfceId) =>
      (select(pagamentos)..where((p) => p.nfceId.equals(nfceId))).get();

  Future<int> insertPagamento(PagamentosCompanion pagamento) =>
      into(pagamentos).insert(pagamento);

  Future<int> deletePagamentos(int nfceId) =>
      (delete(pagamentos)..where((p) => p.nfceId.equals(nfceId))).go();

  // ==================== EVENTO ====================

  Future<List<Evento>> getEventos(int nfceId) =>
      (select(eventos)
            ..where((e) => e.nfceId.equals(nfceId))
            ..orderBy([(e) => OrderingTerm.desc(e.dataEvento)]))
          .get();

  Future<int> insertEvento(EventosCompanion evento) =>
      into(eventos).insert(evento);

  // ==================== RELATÓRIOS ====================

  Future<Map<String, double>> getTotaisVendas(DateTime inicio, DateTime fim) async {
    final notas = await getNfcesPorPeriodo(inicio, fim);
    final autorizadas = notas.where((n) => n.status == NfceStatus.autorizada);

    return {
      'totalVendas': autorizadas.fold(0.0, (sum, n) => sum + n.valorTotal),
      'totalProdutos': autorizadas.fold(0.0, (sum, n) => sum + n.valorProdutos),
      'totalDescontos': autorizadas.fold(0.0, (sum, n) => sum + n.valorDesconto),
      'totalIcms': autorizadas.fold(0.0, (sum, n) => sum + n.valorIcms),
      'totalPis': autorizadas.fold(0.0, (sum, n) => sum + n.valorPis),
      'totalCofins': autorizadas.fold(0.0, (sum, n) => sum + n.valorCofins),
      'quantidade': autorizadas.length.toDouble(),
    };
  }
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'nfce_app.sqlite'));
    return NativeDatabase.createInBackground(file);
  });
}
