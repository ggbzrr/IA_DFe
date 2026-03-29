import 'package:drift/drift.dart' hide isNull, isNotNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nfce_app/data/database/app_database.dart';
import 'package:nfce_app/data/database/tables/nfces.dart';

AppDatabase _createTestDb() {
  return AppDatabase.forTesting(NativeDatabase.memory());
}

void main() {
  late AppDatabase db;

  setUp(() {
    db = _createTestDb();
  });

  tearDown(() async {
    await db.close();
  });

  group('Empresa CRUD', () {
    EmpresasCompanion empresaCompanion({String cnpj = '05952365000130'}) {
      return EmpresasCompanion(
        cnpj: Value(cnpj),
        razaoSocial: const Value('Empresa Teste LTDA'),
        nomeFantasia: const Value('Teste'),
        uf: const Value('SP'),
        crt: const Value(1),
        ambiente: const Value(2),
        serie: const Value(1),
        proximoNumero: const Value(1),
        ativo: const Value(true),
      );
    }

    test('deve inserir empresa e retornar ID', () async {
      final id = await db.insertEmpresa(empresaCompanion());
      expect(id, greaterThan(0));
    });

    test('deve buscar empresa por ID', () async {
      final id = await db.insertEmpresa(empresaCompanion());
      final empresa = await db.getEmpresa(id);
      expect(empresa.cnpj, '05952365000130');
      expect(empresa.razaoSocial, 'Empresa Teste LTDA');
      expect(empresa.uf, 'SP');
    });

    test('deve listar todas as empresas', () async {
      await db.insertEmpresa(empresaCompanion(cnpj: '11111111000111'));
      await db.insertEmpresa(empresaCompanion(cnpj: '22222222000222'));
      final empresas = await db.getEmpresas();
      expect(empresas.length, 2);
    });

    test('deve buscar empresa ativa', () async {
      await db.insertEmpresa(empresaCompanion());
      final ativa = await db.getEmpresaAtiva();
      expect(ativa, isNotNull);
      expect(ativa!.ativo, isTrue);
    });

    test('deve retornar null quando sem empresa ativa', () async {
      await db.insertEmpresa(EmpresasCompanion(
        cnpj: const Value('05952365000130'),
        razaoSocial: const Value('Inativa'),
        uf: const Value('SP'),
        ativo: const Value(false),
      ));
      final ativa = await db.getEmpresaAtiva();
      expect(ativa, isNull);
    });

    test('deve deletar empresa', () async {
      final id = await db.insertEmpresa(empresaCompanion());
      final count = await db.deleteEmpresa(id);
      expect(count, 1);
      final empresas = await db.getEmpresas();
      expect(empresas, isEmpty);
    });

    test('deve incrementar número NFCe', () async {
      final id = await db.insertEmpresa(empresaCompanion());
      var empresa = await db.getEmpresa(id);
      expect(empresa.proximoNumero, 1);

      await db.incrementarNumeroNfce(id);
      empresa = await db.getEmpresa(id);
      expect(empresa.proximoNumero, 2);

      await db.incrementarNumeroNfce(id);
      empresa = await db.getEmpresa(id);
      expect(empresa.proximoNumero, 3);
    });

    test('watchEmpresas deve emitir atualizações', () async {
      final stream = db.watchEmpresas();
      final first = await stream.first;
      expect(first, isEmpty);

      await db.insertEmpresa(empresaCompanion());
      final updated = await stream.first;
      expect(updated.length, 1);
    });
  });

  group('GrupoTributacao CRUD', () {
    GruposTributacaoCompanion grupoCompanion({String nome = 'Grupo Teste'}) {
      return GruposTributacaoCompanion(
        nome: Value(nome),
        icmsOrigem: const Value(0),
        icmsCst: const Value('102'),
        icmsAliquota: const Value(0),
        icmsReducao: const Value(0),
        icmsStAliquota: const Value(0),
        icmsStMva: const Value(0),
        pisCst: const Value('07'),
        pisAliquota: const Value(0),
        cofinsCst: const Value('07'),
        cofinsAliquota: const Value(0),
        cfopDentroEstado: const Value('5102'),
        cfopForaEstado: const Value('6102'),
        ativo: const Value(true),
      );
    }

    test('deve inserir grupo tributação e retornar ID', () async {
      final id = await db.insertGrupoTributacao(grupoCompanion());
      expect(id, greaterThan(0));
    });

    test('deve buscar grupo por ID', () async {
      final id = await db.insertGrupoTributacao(grupoCompanion());
      final grupo = await db.getGrupoTributacao(id);
      expect(grupo.nome, 'Grupo Teste');
      expect(grupo.icmsCst, '102');
    });

    test('deve listar todos os grupos', () async {
      await db.insertGrupoTributacao(grupoCompanion(nome: 'Grupo A'));
      await db.insertGrupoTributacao(grupoCompanion(nome: 'Grupo B'));
      final grupos = await db.getGruposTributacao();
      expect(grupos.length, 2);
    });

    test('deve deletar grupo', () async {
      final id = await db.insertGrupoTributacao(grupoCompanion());
      await db.deleteGrupoTributacao(id);
      final grupos = await db.getGruposTributacao();
      expect(grupos, isEmpty);
    });
  });

  group('Produto CRUD', () {
    ProdutosCompanion produtoCompanion({
      String descricao = 'Produto Teste',
      String codigo = '001',
    }) {
      return ProdutosCompanion(
        codigo: Value(codigo),
        descricao: Value(descricao),
        ncm: const Value('22021000'),
        cfop: const Value('5102'),
        unidade: const Value('UN'),
        preco: const Value(10.50),
        gtin: const Value('7891234567890'),
        ativo: const Value(true),
      );
    }

    test('deve inserir produto e retornar ID', () async {
      final id = await db.insertProduto(produtoCompanion());
      expect(id, greaterThan(0));
    });

    test('deve buscar produto por ID', () async {
      final id = await db.insertProduto(produtoCompanion());
      final produto = await db.getProduto(id);
      expect(produto.descricao, 'Produto Teste');
      expect(produto.preco, 10.50);
    });

    test('deve buscar produtos por termo na descrição', () async {
      await db.insertProduto(produtoCompanion(descricao: 'Coca Cola 350ml'));
      await db.insertProduto(produtoCompanion(
        descricao: 'Pepsi 350ml',
        codigo: '002',
      ));
      await db.insertProduto(produtoCompanion(
        descricao: 'Guaraná Antarctica',
        codigo: '003',
      ));

      final results = await db.buscarProdutos('350ml');
      expect(results.length, 2);
    });

    test('deve buscar produtos por código', () async {
      await db.insertProduto(produtoCompanion(
        descricao: 'Produto A',
        codigo: 'ABC123',
      ));
      await db.insertProduto(produtoCompanion(
        descricao: 'Produto B',
        codigo: 'DEF456',
      ));

      final results = await db.buscarProdutos('ABC');
      expect(results.length, 1);
      expect(results.first.descricao, 'Produto A');
    });

    test('deve deletar produto', () async {
      final id = await db.insertProduto(produtoCompanion());
      await db.deleteProduto(id);
      final produtos = await db.getProdutos();
      expect(produtos, isEmpty);
    });
  });

  group('NFCe CRUD', () {
    late int empresaId;

    setUp(() async {
      empresaId = await db.insertEmpresa(EmpresasCompanion(
        cnpj: const Value('05952365000130'),
        razaoSocial: const Value('Empresa Teste'),
        uf: const Value('SP'),
        ativo: const Value(true),
      ));
    });

    NfcesCompanion nfceCompanion({
      int numero = 1,
      NfceStatus status = NfceStatus.pendente,
      DateTime? dataEmissao,
    }) {
      return NfcesCompanion(
        empresaId: Value(empresaId),
        numero: Value(numero),
        serie: const Value(1),
        dataEmissao: Value(dataEmissao ?? DateTime(2024, 1, 15, 10, 30)),
        status: Value(status),
        valorProdutos: const Value(100.0),
        valorTotal: const Value(100.0),
        ambiente: const Value(2),
      );
    }

    test('deve inserir NFCe e retornar ID', () async {
      final id = await db.insertNfce(nfceCompanion());
      expect(id, greaterThan(0));
    });

    test('deve buscar NFCe por ID', () async {
      final id = await db.insertNfce(nfceCompanion());
      final nfce = await db.getNfce(id);
      expect(nfce.numero, 1);
      expect(nfce.empresaId, empresaId);
    });

    test('deve buscar NFCe por chave de acesso', () async {
      const chave = '35240105952365000130650010000000011123456780';
      await db.insertNfce(NfcesCompanion(
        empresaId: Value(empresaId),
        numero: const Value(1),
        serie: const Value(1),
        dataEmissao: Value(DateTime.now()),
        status: const Value(NfceStatus.autorizada),
        chaveAcesso: const Value(chave),
      ));

      final nfce = await db.getNfcePorChave(chave);
      expect(nfce, isNotNull);
      expect(nfce!.chaveAcesso, chave);
    });

    test('deve retornar null para chave inexistente', () async {
      final nfce = await db.getNfcePorChave('chave_inexistente');
      expect(nfce, isNull);
    });

    test('deve buscar NFCes por status', () async {
      await db.insertNfce(nfceCompanion(numero: 1, status: NfceStatus.autorizada));
      await db.insertNfce(nfceCompanion(numero: 2, status: NfceStatus.autorizada));
      await db.insertNfce(nfceCompanion(numero: 3, status: NfceStatus.cancelada));

      final autorizadas = await db.getNfcesPorStatus(NfceStatus.autorizada);
      expect(autorizadas.length, 2);

      final canceladas = await db.getNfcesPorStatus(NfceStatus.cancelada);
      expect(canceladas.length, 1);
    });

    test('deve buscar NFCes por período', () async {
      await db.insertNfce(nfceCompanion(
        numero: 1,
        dataEmissao: DateTime(2024, 1, 10),
      ));
      await db.insertNfce(nfceCompanion(
        numero: 2,
        dataEmissao: DateTime(2024, 1, 15),
      ));
      await db.insertNfce(nfceCompanion(
        numero: 3,
        dataEmissao: DateTime(2024, 2, 10),
      ));

      final janeiro = await db.getNfcesPorPeriodo(
        DateTime(2024, 1, 1),
        DateTime(2024, 1, 31),
      );
      expect(janeiro.length, 2);
    });

    test('deve listar NFCes ordenadas por dataEmissao DESC', () async {
      await db.insertNfce(nfceCompanion(
        numero: 1,
        dataEmissao: DateTime(2024, 1, 1),
      ));
      await db.insertNfce(nfceCompanion(
        numero: 2,
        dataEmissao: DateTime(2024, 1, 15),
      ));

      final nfces = await db.getNfces();
      expect(nfces.length, 2);
      expect(nfces.first.numero, 2); // Mais recente primeiro
    });
  });

  group('ItensNfce CRUD', () {
    late int empresaId;
    late int nfceId;

    setUp(() async {
      empresaId = await db.insertEmpresa(EmpresasCompanion(
        cnpj: const Value('05952365000130'),
        razaoSocial: const Value('Empresa Teste'),
        uf: const Value('SP'),
      ));
      nfceId = await db.insertNfce(NfcesCompanion(
        empresaId: Value(empresaId),
        numero: const Value(1),
        serie: const Value(1),
        dataEmissao: Value(DateTime.now()),
        status: const Value(NfceStatus.pendente),
      ));
    });

    ItensNfceCompanion itemCompanion({int numeroItem = 1}) {
      return ItensNfceCompanion(
        nfceId: Value(nfceId),
        produtoId: const Value(1),
        numeroItem: Value(numeroItem),
        descricao: const Value('Produto Teste'),
        ncm: const Value('22021000'),
        cfop: const Value('5102'),
        unidade: const Value('UN'),
        quantidade: const Value(2.0),
        valorUnitario: const Value(10.50),
        valorTotal: const Value(21.0),
        icmsCst: const Value('102'),
        pisCst: const Value('07'),
        cofinsCst: const Value('07'),
      );
    }

    test('deve inserir item de NFCe', () async {
      final id = await db.insertItemNfce(itemCompanion());
      expect(id, greaterThan(0));
    });

    test('deve buscar itens por NFCe ID ordenados por numeroItem', () async {
      await db.insertItemNfce(itemCompanion(numeroItem: 2));
      await db.insertItemNfce(itemCompanion(numeroItem: 1));

      final itens = await db.getItensNfce(nfceId);
      expect(itens.length, 2);
      expect(itens.first.numeroItem, 1);
      expect(itens.last.numeroItem, 2);
    });

    test('deve deletar todos os itens de uma NFCe', () async {
      await db.insertItemNfce(itemCompanion(numeroItem: 1));
      await db.insertItemNfce(itemCompanion(numeroItem: 2));

      await db.deleteItensNfce(nfceId);
      final itens = await db.getItensNfce(nfceId);
      expect(itens, isEmpty);
    });
  });

  group('Pagamento CRUD', () {
    late int empresaId;
    late int nfceId;

    setUp(() async {
      empresaId = await db.insertEmpresa(EmpresasCompanion(
        cnpj: const Value('05952365000130'),
        razaoSocial: const Value('Empresa Teste'),
        uf: const Value('SP'),
      ));
      nfceId = await db.insertNfce(NfcesCompanion(
        empresaId: Value(empresaId),
        numero: const Value(1),
        serie: const Value(1),
        dataEmissao: Value(DateTime.now()),
        status: const Value(NfceStatus.pendente),
      ));
    });

    test('deve inserir pagamento', () async {
      final id = await db.insertPagamento(PagamentosCompanion(
        nfceId: Value(nfceId),
        tipo: const Value('01'),
        valor: const Value(50.0),
      ));
      expect(id, greaterThan(0));
    });

    test('deve buscar pagamentos por NFCe', () async {
      await db.insertPagamento(PagamentosCompanion(
        nfceId: Value(nfceId),
        tipo: const Value('01'), // Dinheiro
        valor: const Value(50.0),
      ));
      await db.insertPagamento(PagamentosCompanion(
        nfceId: Value(nfceId),
        tipo: const Value('04'), // Débito
        valor: const Value(50.0),
      ));

      final pagamentos = await db.getPagamentos(nfceId);
      expect(pagamentos.length, 2);
    });

    test('deve deletar todos os pagamentos de uma NFCe', () async {
      await db.insertPagamento(PagamentosCompanion(
        nfceId: Value(nfceId),
        tipo: const Value('01'),
        valor: const Value(100.0),
      ));

      await db.deletePagamentos(nfceId);
      final pagamentos = await db.getPagamentos(nfceId);
      expect(pagamentos, isEmpty);
    });
  });

  group('Evento CRUD', () {
    late int empresaId;
    late int nfceId;

    setUp(() async {
      empresaId = await db.insertEmpresa(EmpresasCompanion(
        cnpj: const Value('05952365000130'),
        razaoSocial: const Value('Empresa Teste'),
        uf: const Value('SP'),
      ));
      nfceId = await db.insertNfce(NfcesCompanion(
        empresaId: Value(empresaId),
        numero: const Value(1),
        serie: const Value(1),
        dataEmissao: Value(DateTime.now()),
        status: const Value(NfceStatus.autorizada),
      ));
    });

    test('deve inserir evento de cancelamento', () async {
      final id = await db.insertEvento(EventosCompanion(
        nfceId: Value(nfceId),
        tipo: const Value('cancelamento'),
        sequencia: const Value(1),
        chaveAcesso: const Value('35240105952365000130650010000000011123456780'),
        justificativa: const Value('Erro no valor da venda'),
        dataEvento: Value(DateTime.now()),
        codigoStatus: const Value(135),
        motivoStatus: const Value('Evento registrado'),
      ));
      expect(id, greaterThan(0));
    });

    test('deve buscar eventos por NFCe ordenados por data DESC', () async {
      await db.insertEvento(EventosCompanion(
        nfceId: Value(nfceId),
        tipo: const Value('cancelamento'),
        sequencia: const Value(1),
        dataEvento: Value(DateTime(2024, 1, 1)),
      ));
      await db.insertEvento(EventosCompanion(
        nfceId: Value(nfceId),
        tipo: const Value('carta_correcao'),
        sequencia: const Value(2),
        dataEvento: Value(DateTime(2024, 1, 2)),
      ));

      final eventos = await db.getEventos(nfceId);
      expect(eventos.length, 2);
      expect(eventos.first.tipo, 'carta_correcao'); // Mais recente primeiro
    });
  });

  group('Relatórios', () {
    late int empresaId;

    setUp(() async {
      empresaId = await db.insertEmpresa(EmpresasCompanion(
        cnpj: const Value('05952365000130'),
        razaoSocial: const Value('Empresa Teste'),
        uf: const Value('SP'),
      ));
    });

    test('getTotaisVendas deve retornar totais corretos', () async {
      await db.insertNfce(NfcesCompanion(
        empresaId: Value(empresaId),
        numero: const Value(1),
        serie: const Value(1),
        dataEmissao: Value(DateTime(2024, 1, 15)),
        status: const Value(NfceStatus.autorizada),
        valorTotal: const Value(100.0),
        valorProdutos: const Value(100.0),
        valorDesconto: const Value(5.0),
        valorIcms: const Value(18.0),
        valorPis: const Value(1.65),
        valorCofins: const Value(7.60),
      ));
      await db.insertNfce(NfcesCompanion(
        empresaId: Value(empresaId),
        numero: const Value(2),
        serie: const Value(1),
        dataEmissao: Value(DateTime(2024, 1, 20)),
        status: const Value(NfceStatus.autorizada),
        valorTotal: const Value(200.0),
        valorProdutos: const Value(200.0),
        valorDesconto: const Value(10.0),
        valorIcms: const Value(36.0),
        valorPis: const Value(3.30),
        valorCofins: const Value(15.20),
      ));
      // NFCe cancelada não deve ser contabilizada
      await db.insertNfce(NfcesCompanion(
        empresaId: Value(empresaId),
        numero: const Value(3),
        serie: const Value(1),
        dataEmissao: Value(DateTime(2024, 1, 25)),
        status: const Value(NfceStatus.cancelada),
        valorTotal: const Value(50.0),
        valorProdutos: const Value(50.0),
      ));

      final totais = await db.getTotaisVendas(
        DateTime(2024, 1, 1),
        DateTime(2024, 1, 31),
      );

      expect(totais['totalVendas'], 300.0);
      expect(totais['totalProdutos'], 300.0);
      expect(totais['totalDescontos'], 15.0);
      expect(totais['totalIcms'], 54.0);
      expect(totais['totalPis'], closeTo(4.95, 0.01));
      expect(totais['totalCofins'], closeTo(22.80, 0.01));
      expect(totais['quantidade'], 2.0); // Apenas autorizadas
    });

    test('getTotaisVendas sem vendas deve retornar zeros', () async {
      final totais = await db.getTotaisVendas(
        DateTime(2024, 1, 1),
        DateTime(2024, 1, 31),
      );

      expect(totais['totalVendas'], 0.0);
      expect(totais['quantidade'], 0.0);
    });
  });

  group('NfceStatus enum', () {
    test('deve ter 7 valores', () {
      expect(NfceStatus.values.length, 7);
    });

    test('deve conter todos os status', () {
      expect(NfceStatus.values, contains(NfceStatus.pendente));
      expect(NfceStatus.values, contains(NfceStatus.autorizada));
      expect(NfceStatus.values, contains(NfceStatus.cancelada));
      expect(NfceStatus.values, contains(NfceStatus.denegada));
      expect(NfceStatus.values, contains(NfceStatus.rejeitada));
      expect(NfceStatus.values, contains(NfceStatus.inutilizada));
      expect(NfceStatus.values, contains(NfceStatus.contingencia));
    });
  });
}
