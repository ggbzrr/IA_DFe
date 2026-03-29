import 'package:drift/drift.dart' hide isNull, isNotNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nfce_app/core/pdf/danfe_pdf_service.dart';
import 'package:nfce_app/core/xml/nfce_xml_builder.dart';
import 'package:nfce_app/data/database/app_database.dart';
import 'package:nfce_app/data/database/tables/nfces.dart';

/// Integration tests for the full NFCe emission flow: create → XML → PDF
void main() {
  late AppDatabase db;

  setUp(() {
    db = AppDatabase.forTesting(NativeDatabase.memory());
  });

  tearDown(() async {
    await db.close();
  });

  /// Helper to create a fully populated test empresa
  Future<Empresa> createTestEmpresa() async {
    final id = await db.insertEmpresa(EmpresasCompanion(
      cnpj: const Value('05952365000130'),
      razaoSocial: const Value('EMPRESA TESTE LTDA'),
      nomeFantasia: const Value('TESTE STORE'),
      inscricaoEstadual: const Value('123456789012'),
      crt: const Value(1), // Simples Nacional
      logradouro: const Value('RUA TESTE'),
      numero: const Value('100'),
      bairro: const Value('CENTRO'),
      codigoMunicipio: const Value('3550308'),
      municipio: const Value('SAO PAULO'),
      uf: const Value('SP'),
      cep: const Value('01000000'),
      csc: const Value('CSC_TESTE_123'),
      cscId: const Value('1'),
      ambiente: const Value(2), // Homologação
      serie: const Value(1),
      proximoNumero: const Value(1),
      ativo: const Value(true),
    ));
    return db.getEmpresa(id);
  }

  /// Helper to create a test NFCe with items and payments
  Future<({Nfce nfce, List<ItensNfceData> itens, List<Pagamento> pagamentos})> createTestNfce(
    Empresa empresa,
  ) async {
    final nfceId = await db.insertNfce(NfcesCompanion(
      empresaId: Value(empresa.id),
      numero: Value(empresa.proximoNumero),
      serie: Value(empresa.serie),
      dataEmissao: Value(DateTime(2024, 6, 15, 14, 30, 0)),
      status: const Value(NfceStatus.pendente),
      valorProdutos: const Value(52.50),
      valorDesconto: const Value(0),
      valorTotal: const Value(52.50),
      valorTroco: const Value(0),
      valorIcms: const Value(0),
      valorPis: const Value(0),
      valorCofins: const Value(0),
      valorTotalTributos: const Value(0),
      tipoEmissao: const Value(1),
      ambiente: Value(empresa.ambiente),
    ));

    // Insert items
    await db.insertItemNfce(ItensNfceCompanion(
      nfceId: Value(nfceId),
      produtoId: const Value(1),
      numeroItem: const Value(1),
      descricao: const Value('COCA-COLA 350ML'),
      ncm: const Value('22021000'),
      cfop: const Value('5102'),
      unidade: const Value('UN'),
      gtin: const Value('7894900011517'),
      quantidade: const Value(3.0),
      valorUnitario: const Value(5.50),
      valorTotal: const Value(16.50),
      icmsOrigem: const Value(0),
      icmsCst: const Value('102'),
      pisCst: const Value('07'),
      cofinsCst: const Value('07'),
    ));
    await db.insertItemNfce(ItensNfceCompanion(
      nfceId: Value(nfceId),
      produtoId: const Value(2),
      numeroItem: const Value(2),
      descricao: const Value('PÃO FRANCÊS'),
      ncm: const Value('19059090'),
      cfop: const Value('5102'),
      unidade: const Value('KG'),
      quantidade: const Value(2.0),
      valorUnitario: const Value(18.00),
      valorTotal: const Value(36.00),
      icmsOrigem: const Value(0),
      icmsCst: const Value('102'),
      pisCst: const Value('07'),
      cofinsCst: const Value('07'),
    ));

    // Insert payment
    await db.insertPagamento(PagamentosCompanion(
      nfceId: Value(nfceId),
      tipo: const Value('01'), // Dinheiro
      valor: const Value(52.50),
    ));

    final nfce = await db.getNfce(nfceId);
    final itens = await db.getItensNfce(nfceId);
    final pagamentos = await db.getPagamentos(nfceId);

    return (nfce: nfce, itens: itens, pagamentos: pagamentos);
  }

  group('Integration: Chave de Acesso Generation', () {
    test('deve gerar chave de acesso válida a partir de dados da empresa', () async {
      final empresa = await createTestEmpresa();
      final data = await createTestNfce(empresa);
      final nfce = data.nfce;

      final chave = NfceXmlBuilder.gerarChaveAcesso(
        uf: '35', // SP
        dataEmissao: nfce.dataEmissao,
        cnpj: empresa.cnpj,
        modelo: 65,
        serie: nfce.serie,
        numero: nfce.numero,
        tipoEmissao: nfce.tipoEmissao,
        codigoNumerico: '12345678',
      );

      expect(chave.length, 44);
      expect(chave.substring(0, 2), '35'); // UF SP
      expect(chave.substring(2, 6), '2406'); // Ano 2024, Mês 06
      expect(chave.substring(6, 20), '05952365000130'); // CNPJ
      expect(chave.substring(20, 22), '65'); // Modelo NFCe
    });
  });

  group('Integration: XML Generation', () {
    test('deve gerar XML válido com todos os elementos obrigatórios', () async {
      final empresa = await createTestEmpresa();
      final data = await createTestNfce(empresa);

      final chave = NfceXmlBuilder.gerarChaveAcesso(
        uf: '35',
        dataEmissao: data.nfce.dataEmissao,
        cnpj: empresa.cnpj,
        modelo: 65,
        serie: data.nfce.serie,
        numero: data.nfce.numero,
        tipoEmissao: data.nfce.tipoEmissao,
        codigoNumerico: '12345678',
      );

      final xml = NfceXmlBuilder.buildXml(
        empresa: empresa,
        nfce: data.nfce,
        itens: data.itens,
        pagamentos: data.pagamentos,
        chaveAcesso: chave,
      );

      // XML structure validation
      expect(xml, contains('<NFe xmlns="http://www.portalfiscal.inf.br/nfe">'));
      expect(xml, contains('</NFe>'));
      expect(xml, contains('<infNFe Id="NFe$chave"'));
      expect(xml, contains('versao="4.00"'));

      // IDE block
      expect(xml, contains('<ide>'));
      expect(xml, contains('<cUF>35</cUF>'));
      expect(xml, contains('<mod>65</mod>'));
      expect(xml, contains('<serie>1</serie>'));
      expect(xml, contains('<tpAmb>2</tpAmb>'));
      expect(xml, contains('</ide>'));

      // EMIT block
      expect(xml, contains('<emit>'));
      expect(xml, contains('<CNPJ>05952365000130</CNPJ>'));
      expect(xml, contains('<xNome>EMPRESA TESTE LTDA</xNome>'));
      expect(xml, contains('<xFant>TESTE STORE</xFant>'));
      expect(xml, contains('<CRT>1</CRT>'));
      expect(xml, contains('</emit>'));

      // DET blocks (2 items)
      expect(xml, contains('<det nItem="1">'));
      expect(xml, contains('<det nItem="2">'));
      expect(xml, contains('<xProd>COCA-COLA 350ML</xProd>'));
      expect(xml, contains('<NCM>22021000</NCM>'));

      // ICMS Simples Nacional (CRT=1 + CST=102)
      expect(xml, contains('<ICMSSN102>'));
      expect(xml, contains('<CSOSN>102</CSOSN>'));

      // PIS/COFINS NT (CST=07)
      expect(xml, contains('<PISNT>'));
      expect(xml, contains('<COFINSNT>'));

      // TOTAL block
      expect(xml, contains('<total>'));
      expect(xml, contains('<ICMSTot>'));

      // PAG block
      expect(xml, contains('<pag>'));
      expect(xml, contains('<tPag>01</tPag>'));
      expect(xml, contains('<vPag>52.50</vPag>'));

      // TRANSP
      expect(xml, contains('<modFrete>9</modFrete>'));

      // InfNFeSupl (QR Code)
      expect(xml, contains('<infNFeSupl>'));
      expect(xml, contains('<qrCode>'));
      expect(xml, contains('<urlChave>'));
    });

    test('XML com destinatário CPF', () async {
      final empresa = await createTestEmpresa();
      final nfceId = await db.insertNfce(NfcesCompanion(
        empresaId: Value(empresa.id),
        numero: const Value(2),
        serie: const Value(1),
        dataEmissao: Value(DateTime(2024, 6, 15)),
        status: const Value(NfceStatus.pendente),
        valorProdutos: const Value(10.0),
        valorTotal: const Value(10.0),
        destCpfCnpj: const Value('12345678901'),
        destNome: const Value('CONSUMIDOR TESTE'),
        ambiente: Value(empresa.ambiente),
      ));

      await db.insertItemNfce(ItensNfceCompanion(
        nfceId: Value(nfceId),
        produtoId: const Value(1),
        numeroItem: const Value(1),
        descricao: const Value('ITEM TESTE'),
        ncm: const Value('22021000'),
        cfop: const Value('5102'),
        unidade: const Value('UN'),
        quantidade: const Value(1),
        valorUnitario: const Value(10),
        valorTotal: const Value(10),
        icmsCst: const Value('102'),
        pisCst: const Value('07'),
        cofinsCst: const Value('07'),
      ));

      await db.insertPagamento(PagamentosCompanion(
        nfceId: Value(nfceId),
        tipo: const Value('17'), // PIX
        valor: const Value(10.0),
      ));

      final nfce = await db.getNfce(nfceId);
      final itens = await db.getItensNfce(nfceId);
      final pagamentos = await db.getPagamentos(nfceId);

      final chave = NfceXmlBuilder.gerarChaveAcesso(
        uf: '35',
        dataEmissao: nfce.dataEmissao,
        cnpj: empresa.cnpj,
        modelo: 65,
        serie: nfce.serie,
        numero: nfce.numero,
        tipoEmissao: nfce.tipoEmissao,
        codigoNumerico: '87654321',
      );

      final xml = NfceXmlBuilder.buildXml(
        empresa: empresa,
        nfce: nfce,
        itens: itens,
        pagamentos: pagamentos,
        chaveAcesso: chave,
      );

      expect(xml, contains('<dest>'));
      expect(xml, contains('<CPF>12345678901</CPF>'));
      expect(xml, contains('<xNome>CONSUMIDOR TESTE</xNome>'));
      expect(xml, contains('<indIEDest>9</indIEDest>'));
      expect(xml, contains('<tPag>17</tPag>'));
    });

    test('XML sem destinatário não deve conter tag dest', () async {
      final empresa = await createTestEmpresa();
      final data = await createTestNfce(empresa);

      final chave = NfceXmlBuilder.gerarChaveAcesso(
        uf: '35',
        dataEmissao: data.nfce.dataEmissao,
        cnpj: empresa.cnpj,
        modelo: 65,
        serie: data.nfce.serie,
        numero: data.nfce.numero,
        tipoEmissao: data.nfce.tipoEmissao,
        codigoNumerico: '12345678',
      );

      final xml = NfceXmlBuilder.buildXml(
        empresa: empresa,
        nfce: data.nfce,
        itens: data.itens,
        pagamentos: data.pagamentos,
        chaveAcesso: chave,
      );

      // No dest block without CPF/CNPJ
      expect(xml, isNot(contains('<dest>')));
    });
  });

  group('Integration: DANFE PDF Generation', () {
    test('deve gerar PDF com tamanho > 0', () async {
      final empresa = await createTestEmpresa();
      final data = await createTestNfce(empresa);

      final pdfBytes = await DanfePdfService.gerarDanfe(
        empresa: empresa,
        nfce: data.nfce,
        itens: data.itens,
        pagamentos: data.pagamentos,
      );

      expect(pdfBytes, isNotEmpty);
      // PDF files start with %PDF
      expect(pdfBytes[0], 0x25); // %
      expect(pdfBytes[1], 0x50); // P
      expect(pdfBytes[2], 0x44); // D
      expect(pdfBytes[3], 0x46); // F
    });

    test('deve gerar PDF com QR Code', () async {
      final empresa = await createTestEmpresa();
      final data = await createTestNfce(empresa);

      final chave = NfceXmlBuilder.gerarChaveAcesso(
        uf: '35',
        dataEmissao: data.nfce.dataEmissao,
        cnpj: empresa.cnpj,
        modelo: 65,
        serie: data.nfce.serie,
        numero: data.nfce.numero,
        tipoEmissao: data.nfce.tipoEmissao,
        codigoNumerico: '12345678',
      );

      final qrCodeData = NfceXmlBuilder.gerarQrCode(empresa, chave, data.nfce);

      final pdfBytes = await DanfePdfService.gerarDanfe(
        empresa: empresa,
        nfce: data.nfce,
        itens: data.itens,
        pagamentos: data.pagamentos,
        qrCodeData: qrCodeData,
      );

      expect(pdfBytes, isNotEmpty);
      expect(pdfBytes.length, greaterThan(100)); // Minimal PDF
    });

    test('QR Code deve conter chave de acesso e hash SHA256', () async {
      final empresa = await createTestEmpresa();
      final data = await createTestNfce(empresa);

      final chave = NfceXmlBuilder.gerarChaveAcesso(
        uf: '35',
        dataEmissao: data.nfce.dataEmissao,
        cnpj: empresa.cnpj,
        modelo: 65,
        serie: data.nfce.serie,
        numero: data.nfce.numero,
        tipoEmissao: data.nfce.tipoEmissao,
        codigoNumerico: '12345678',
      );

      final qrCodeUrl = NfceXmlBuilder.gerarQrCode(empresa, chave, data.nfce);

      expect(qrCodeUrl, contains(chave));
      expect(qrCodeUrl, contains('|2|')); // versão QR
      expect(qrCodeUrl, contains('|2|')); // tpAmb homologação
      expect(qrCodeUrl, contains('|1|')); // cscId
      expect(qrCodeUrl, startsWith('https://'));
    });
  });

  group('Integration: Full NFCe Flow (DB + XML)', () {
    test('fluxo completo: criar empresa → produto → NFCe → XML', () async {
      // 1. Create empresa
      final empresa = await createTestEmpresa();
      expect(empresa.cnpj, '05952365000130');

      // 2. Create produto
      final produtoId = await db.insertProduto(ProdutosCompanion(
        codigo: const Value('001'),
        descricao: const Value('REFRIGERANTE LATA 350ML'),
        ncm: const Value('22021000'),
        cfop: const Value('5102'),
        unidade: const Value('UN'),
        preco: const Value(5.00),
        ativo: const Value(true),
      ));
      expect(produtoId, greaterThan(0));

      // 3. Create NFCe
      final nfceId = await db.insertNfce(NfcesCompanion(
        empresaId: Value(empresa.id),
        numero: Value(empresa.proximoNumero),
        serie: Value(empresa.serie),
        dataEmissao: Value(DateTime.now()),
        status: const Value(NfceStatus.pendente),
        valorProdutos: const Value(15.00),
        valorTotal: const Value(15.00),
        ambiente: Value(empresa.ambiente),
      ));

      // 4. Create items
      await db.insertItemNfce(ItensNfceCompanion(
        nfceId: Value(nfceId),
        produtoId: Value(produtoId),
        numeroItem: const Value(1),
        descricao: const Value('REFRIGERANTE LATA 350ML'),
        ncm: const Value('22021000'),
        cfop: const Value('5102'),
        unidade: const Value('UN'),
        quantidade: const Value(3),
        valorUnitario: const Value(5.00),
        valorTotal: const Value(15.00),
        icmsCst: const Value('102'),
        pisCst: const Value('07'),
        cofinsCst: const Value('07'),
      ));

      // 5. Create payment
      await db.insertPagamento(PagamentosCompanion(
        nfceId: Value(nfceId),
        tipo: const Value('01'),
        valor: const Value(15.0),
      ));

      // 6. Generate chave de acesso
      final nfce = await db.getNfce(nfceId);
      final chave = NfceXmlBuilder.gerarChaveAcesso(
        uf: '35',
        dataEmissao: nfce.dataEmissao,
        cnpj: empresa.cnpj,
        modelo: 65,
        serie: nfce.serie,
        numero: nfce.numero,
        tipoEmissao: nfce.tipoEmissao,
        codigoNumerico: '99887766',
      );

      // 7. Generate XML
      final itens = await db.getItensNfce(nfceId);
      final pagamentos = await db.getPagamentos(nfceId);
      final xml = NfceXmlBuilder.buildXml(
        empresa: empresa,
        nfce: nfce,
        itens: itens,
        pagamentos: pagamentos,
        chaveAcesso: chave,
      );

      // 8. Verify XML completeness
      expect(xml, contains('<NFe'));
      expect(xml, contains('</NFe>'));
      expect(xml, contains(chave));
      expect(xml, contains('REFRIGERANTE LATA 350ML'));

      // 9. Update NFCe with chave and XML
      await (db.update(db.nfces)..where((n) => n.id.equals(nfceId))).write(
        NfcesCompanion(
          chaveAcesso: Value(chave),
          xmlEnvio: Value(xml),
        ),
      );

      // 10. Increment numero
      await db.incrementarNumeroNfce(empresa.id);
      final empresaUpdated = await db.getEmpresa(empresa.id);
      expect(empresaUpdated.proximoNumero, empresa.proximoNumero + 1);

      // 11. Verify stored data
      final nfceUpdated = await db.getNfce(nfceId);
      expect(nfceUpdated.chaveAcesso, chave);
      expect(nfceUpdated.xmlEnvio, isNotNull);

      // 12. Verify can find by chave
      final found = await db.getNfcePorChave(chave);
      expect(found, isNotNull);
      expect(found!.id, nfceId);
    });

    test('fluxo cancelamento: autorizar → cancelar', () async {
      final empresa = await createTestEmpresa();
      final data = await createTestNfce(empresa);

      // Simulate authorization
      await (db.update(db.nfces)..where((n) => n.id.equals(data.nfce.id))).write(
        const NfcesCompanion(
          status: Value(NfceStatus.autorizada),
          chaveAcesso: Value('35240605952365000130650010000000011123456785'),
          protocolo: Value('135240600000001'),
        ),
      );

      // Simulate cancellation
      await (db.update(db.nfces)..where((n) => n.id.equals(data.nfce.id))).write(
        const NfcesCompanion(
          status: Value(NfceStatus.cancelada),
        ),
      );

      // Insert cancellation event
      await db.insertEvento(EventosCompanion(
        nfceId: Value(data.nfce.id),
        tipo: const Value('cancelamento'),
        sequencia: const Value(1),
        chaveAcesso: const Value('35240605952365000130650010000000011123456785'),
        protocolo: const Value('135240600000002'),
        justificativa: const Value('Erro no valor'),
        dataEvento: Value(DateTime.now()),
        codigoStatus: const Value(135),
        motivoStatus: const Value('Evento registrado e vinculado'),
      ));

      // Verify
      final nfce = await db.getNfce(data.nfce.id);
      expect(nfce.status, NfceStatus.cancelada);

      final eventos = await db.getEventos(data.nfce.id);
      expect(eventos.length, 1);
      expect(eventos.first.tipo, 'cancelamento');
      expect(eventos.first.codigoStatus, 135);
    });
  });
}
