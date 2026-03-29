import 'dart:convert';
import 'package:crypto/crypto.dart';

import '../../data/database/app_database.dart';
import '../constants/fiscal_constants.dart';

/// Serviço para geração do XML da NFCe no layout 4.00.
class NfceXmlBuilder {
  /// Gera o XML completo da NFCe (sem assinatura).
  static String buildXml({
    required Empresa empresa,
    required Nfce nfce,
    required List<ItensNfceData> itens,
    required List<Pagamento> pagamentos,
    required String chaveAcesso,
  }) {
    final buffer = StringBuffer();
    buffer.write('<NFe xmlns="http://www.portalfiscal.inf.br/nfe">');
    buffer.write('<infNFe Id="NFe$chaveAcesso" versao="${FiscalConstants.versaoLayout}">');

    // IDE - Identificação da NFCe
    _writeIde(buffer, empresa, nfce, chaveAcesso);

    // EMIT - Emitente
    _writeEmit(buffer, empresa);

    // DEST - Destinatário (opcional para NFCe)
    if (nfce.destCpfCnpj != null && nfce.destCpfCnpj!.isNotEmpty) {
      _writeDest(buffer, nfce);
    }

    // DET - Itens
    for (final item in itens) {
      _writeDet(buffer, item, empresa);
    }

    // TOTAL
    _writeTotal(buffer, nfce);

    // TRANSP
    _writeTransp(buffer);

    // PAG - Pagamentos
    _writePag(buffer, pagamentos, nfce);

    // INF ADIC
    if (nfce.informacoesComplementares != null) {
      buffer.write('<infAdic>');
      buffer.write('<infCpl>${_escapeXml(nfce.informacoesComplementares!)}</infCpl>');
      buffer.write('</infAdic>');
    }

    buffer.write('</infNFe>');

    // InfNFeSupl - QR Code e URL consulta (para NFCe)
    _writeInfNFeSupl(buffer, empresa, chaveAcesso, nfce);

    buffer.write('</NFe>');

    return buffer.toString();
  }

  static void _writeIde(StringBuffer buffer, Empresa empresa, Nfce nfce, String chaveAcesso) {
    final codigoUf = chaveAcesso.substring(0, 2);
    final cNf = chaveAcesso.substring(35, 43);
    final cDv = chaveAcesso.substring(43, 44);

    buffer.write('<ide>');
    buffer.write('<cUF>$codigoUf</cUF>');
    buffer.write('<cNF>$cNf</cNF>');
    buffer.write('<natOp>VENDA</natOp>');
    buffer.write('<mod>${FiscalConstants.modeloNFCe}</mod>');
    buffer.write('<serie>${nfce.serie}</serie>');
    buffer.write('<nNF>${nfce.numero}</nNF>');
    buffer.write('<dhEmi>${_formatDateTime(nfce.dataEmissao)}</dhEmi>');
    buffer.write('<tpNF>${FiscalConstants.tpNFSaida}</tpNF>');
    buffer.write('<idDest>1</idDest>');
    buffer.write('<cMunFG>${empresa.codigoMunicipio ?? "3550308"}</cMunFG>');
    buffer.write('<tpImp>4</tpImp>'); // 4 = DANFE NFCe
    buffer.write('<tpEmis>${nfce.tipoEmissao}</tpEmis>');
    buffer.write('<cDV>$cDv</cDV>');
    buffer.write('<tpAmb>${nfce.ambiente}</tpAmb>');
    buffer.write('<finNFe>${FiscalConstants.finNFeNormal}</finNFe>');
    buffer.write('<indFinal>1</indFinal>'); // Consumidor final
    buffer.write('<indPres>${FiscalConstants.indPresPresencial}</indPres>');
    buffer.write('<procEmi>0</procEmi>'); // Emissão com aplicativo próprio
    buffer.write('<verProc>NFCE_APP_1.0</verProc>');
    buffer.write('</ide>');
  }

  static void _writeEmit(StringBuffer buffer, Empresa empresa) {
    buffer.write('<emit>');
    buffer.write('<CNPJ>${empresa.cnpj}</CNPJ>');
    buffer.write('<xNome>${_escapeXml(empresa.razaoSocial)}</xNome>');
    if (empresa.nomeFantasia != null && empresa.nomeFantasia!.isNotEmpty) {
      buffer.write('<xFant>${_escapeXml(empresa.nomeFantasia!)}</xFant>');
    }
    buffer.write('<enderEmit>');
    buffer.write('<xLgr>${_escapeXml(empresa.logradouro ?? "")}</xLgr>');
    buffer.write('<nro>${_escapeXml(empresa.numero ?? "S/N")}</nro>');
    if (empresa.complemento != null && empresa.complemento!.isNotEmpty) {
      buffer.write('<xCpl>${_escapeXml(empresa.complemento!)}</xCpl>');
    }
    buffer.write('<xBairro>${_escapeXml(empresa.bairro ?? "")}</xBairro>');
    buffer.write('<cMun>${empresa.codigoMunicipio ?? "3550308"}</cMun>');
    buffer.write('<xMun>${_escapeXml(empresa.municipio ?? "SAO PAULO")}</xMun>');
    buffer.write('<UF>${empresa.uf}</UF>');
    buffer.write('<CEP>${empresa.cep ?? "00000000"}</CEP>');
    buffer.write('<cPais>1058</cPais>');
    buffer.write('<xPais>BRASIL</xPais>');
    if (empresa.telefone != null && empresa.telefone!.isNotEmpty) {
      buffer.write('<fone>${empresa.telefone}</fone>');
    }
    buffer.write('</enderEmit>');
    buffer.write('<IE>${empresa.inscricaoEstadual ?? ""}</IE>');
    buffer.write('<CRT>${empresa.crt}</CRT>');
    buffer.write('</emit>');
  }

  static void _writeDest(StringBuffer buffer, Nfce nfce) {
    buffer.write('<dest>');
    final cpfCnpj = nfce.destCpfCnpj!.replaceAll(RegExp(r'[^\d]'), '');
    if (cpfCnpj.length == 11) {
      buffer.write('<CPF>$cpfCnpj</CPF>');
    } else if (cpfCnpj.length == 14) {
      buffer.write('<CNPJ>$cpfCnpj</CNPJ>');
    }
    if (nfce.destNome != null && nfce.destNome!.isNotEmpty) {
      buffer.write('<xNome>${_escapeXml(nfce.destNome!)}</xNome>');
    }
    buffer.write('<indIEDest>9</indIEDest>'); // 9 = Não contribuinte
    buffer.write('</dest>');
  }

  static void _writeDet(StringBuffer buffer, ItensNfceData item, Empresa empresa) {
    buffer.write('<det nItem="${item.numeroItem}">');

    // Produto
    buffer.write('<prod>');
    buffer.write('<cProd>${item.produtoId}</cProd>');
    buffer.write('<cEAN>${item.gtin ?? "SEM GTIN"}</cEAN>');
    buffer.write('<xProd>${_escapeXml(item.descricao)}</xProd>');
    buffer.write('<NCM>${item.ncm}</NCM>');
    buffer.write('<CFOP>${item.cfop}</CFOP>');
    buffer.write('<uCom>${item.unidade}</uCom>');
    buffer.write('<qCom>${_formatDecimal(item.quantidade, 4)}</qCom>');
    buffer.write('<vUnCom>${_formatDecimal(item.valorUnitario, 10)}</vUnCom>');
    buffer.write('<vProd>${_formatDecimal(item.valorTotal, 2)}</vProd>');
    buffer.write('<cEANTrib>${item.gtin ?? "SEM GTIN"}</cEANTrib>');
    buffer.write('<uTrib>${item.unidade}</uTrib>');
    buffer.write('<qTrib>${_formatDecimal(item.quantidade, 4)}</qTrib>');
    buffer.write('<vUnTrib>${_formatDecimal(item.valorUnitario, 10)}</vUnTrib>');
    if (item.valorDesconto > 0) {
      buffer.write('<vDesc>${_formatDecimal(item.valorDesconto, 2)}</vDesc>');
    }
    buffer.write('<indTot>1</indTot>');
    buffer.write('</prod>');

    // Impostos
    buffer.write('<imposto>');
    _writeIcms(buffer, item, empresa);
    _writePis(buffer, item);
    _writeCofins(buffer, item);
    buffer.write('</imposto>');

    if (item.informacoesAdicionais != null && item.informacoesAdicionais!.isNotEmpty) {
      buffer.write('<infAdProd>${_escapeXml(item.informacoesAdicionais!)}</infAdProd>');
    }

    buffer.write('</det>');
  }

  static void _writeIcms(StringBuffer buffer, ItensNfceData item, Empresa empresa) {
    buffer.write('<ICMS>');

    // Se Simples Nacional, usar CSOSN, senão CST
    if (empresa.crt == FiscalConstants.crtSimplesNacional ||
        empresa.crt == FiscalConstants.crtSimplesNacExcesso) {
      _writeIcmsSn(buffer, item);
    } else {
      _writeIcmsNormal(buffer, item);
    }

    buffer.write('</ICMS>');
  }

  static void _writeIcmsNormal(StringBuffer buffer, ItensNfceData item) {
    switch (item.icmsCst) {
      case '00':
        buffer.write('<ICMS00>');
        buffer.write('<orig>${item.icmsOrigem}</orig>');
        buffer.write('<CST>00</CST>');
        buffer.write('<modBC>3</modBC>');
        buffer.write('<vBC>${_formatDecimal(item.icmsBaseCalculo, 2)}</vBC>');
        buffer.write('<pICMS>${_formatDecimal(item.icmsAliquota, 4)}</pICMS>');
        buffer.write('<vICMS>${_formatDecimal(item.icmsValor, 2)}</vICMS>');
        buffer.write('</ICMS00>');
        break;
      case '20':
        buffer.write('<ICMS20>');
        buffer.write('<orig>${item.icmsOrigem}</orig>');
        buffer.write('<CST>20</CST>');
        buffer.write('<modBC>3</modBC>');
        buffer.write('<pRedBC>0.00</pRedBC>'); // TODO: pegar do grupo tributação
        buffer.write('<vBC>${_formatDecimal(item.icmsBaseCalculo, 2)}</vBC>');
        buffer.write('<pICMS>${_formatDecimal(item.icmsAliquota, 4)}</pICMS>');
        buffer.write('<vICMS>${_formatDecimal(item.icmsValor, 2)}</vICMS>');
        buffer.write('</ICMS20>');
        break;
      case '40':
      case '41':
      case '50':
        buffer.write('<ICMS40>');
        buffer.write('<orig>${item.icmsOrigem}</orig>');
        buffer.write('<CST>${item.icmsCst}</CST>');
        buffer.write('</ICMS40>');
        break;
      case '60':
        buffer.write('<ICMS60>');
        buffer.write('<orig>${item.icmsOrigem}</orig>');
        buffer.write('<CST>60</CST>');
        buffer.write('</ICMS60>');
        break;
      default:
        buffer.write('<ICMS90>');
        buffer.write('<orig>${item.icmsOrigem}</orig>');
        buffer.write('<CST>90</CST>');
        buffer.write('<modBC>3</modBC>');
        buffer.write('<vBC>${_formatDecimal(item.icmsBaseCalculo, 2)}</vBC>');
        buffer.write('<pICMS>${_formatDecimal(item.icmsAliquota, 4)}</pICMS>');
        buffer.write('<vICMS>${_formatDecimal(item.icmsValor, 2)}</vICMS>');
        buffer.write('</ICMS90>');
    }
  }

  static void _writeIcmsSn(StringBuffer buffer, ItensNfceData item) {
    switch (item.icmsCst) {
      case '102':
      case '103':
      case '300':
      case '400':
        buffer.write('<ICMSSN102>');
        buffer.write('<orig>${item.icmsOrigem}</orig>');
        buffer.write('<CSOSN>${item.icmsCst}</CSOSN>');
        buffer.write('</ICMSSN102>');
        break;
      case '500':
        buffer.write('<ICMSSN500>');
        buffer.write('<orig>${item.icmsOrigem}</orig>');
        buffer.write('<CSOSN>500</CSOSN>');
        buffer.write('</ICMSSN500>');
        break;
      default:
        buffer.write('<ICMSSN900>');
        buffer.write('<orig>${item.icmsOrigem}</orig>');
        buffer.write('<CSOSN>900</CSOSN>');
        buffer.write('<modBC>3</modBC>');
        buffer.write('<vBC>${_formatDecimal(item.icmsBaseCalculo, 2)}</vBC>');
        buffer.write('<pICMS>${_formatDecimal(item.icmsAliquota, 4)}</pICMS>');
        buffer.write('<vICMS>${_formatDecimal(item.icmsValor, 2)}</vICMS>');
        buffer.write('</ICMSSN900>');
    }
  }

  static void _writePis(StringBuffer buffer, ItensNfceData item) {
    buffer.write('<PIS>');
    switch (item.pisCst) {
      case '01':
      case '02':
        buffer.write('<PISAliq>');
        buffer.write('<CST>${item.pisCst}</CST>');
        buffer.write('<vBC>${_formatDecimal(item.pisBaseCalculo, 2)}</vBC>');
        buffer.write('<pPIS>${_formatDecimal(item.pisAliquota, 4)}</pPIS>');
        buffer.write('<vPIS>${_formatDecimal(item.pisValor, 2)}</vPIS>');
        buffer.write('</PISAliq>');
        break;
      case '04':
      case '05':
      case '06':
      case '07':
      case '08':
      case '09':
        buffer.write('<PISNT>');
        buffer.write('<CST>${item.pisCst}</CST>');
        buffer.write('</PISNT>');
        break;
      default:
        buffer.write('<PISOutr>');
        buffer.write('<CST>${item.pisCst}</CST>');
        buffer.write('<vBC>${_formatDecimal(item.pisBaseCalculo, 2)}</vBC>');
        buffer.write('<pPIS>${_formatDecimal(item.pisAliquota, 4)}</pPIS>');
        buffer.write('<vPIS>${_formatDecimal(item.pisValor, 2)}</vPIS>');
        buffer.write('</PISOutr>');
    }
    buffer.write('</PIS>');
  }

  static void _writeCofins(StringBuffer buffer, ItensNfceData item) {
    buffer.write('<COFINS>');
    switch (item.cofinsCst) {
      case '01':
      case '02':
        buffer.write('<COFINSAliq>');
        buffer.write('<CST>${item.cofinsCst}</CST>');
        buffer.write('<vBC>${_formatDecimal(item.cofinsBaseCalculo, 2)}</vBC>');
        buffer.write('<pCOFINS>${_formatDecimal(item.cofinsAliquota, 4)}</pCOFINS>');
        buffer.write('<vCOFINS>${_formatDecimal(item.cofinsValor, 2)}</vCOFINS>');
        buffer.write('</COFINSAliq>');
        break;
      case '04':
      case '05':
      case '06':
      case '07':
      case '08':
      case '09':
        buffer.write('<COFINSNT>');
        buffer.write('<CST>${item.cofinsCst}</CST>');
        buffer.write('</COFINSNT>');
        break;
      default:
        buffer.write('<COFINSOutr>');
        buffer.write('<CST>${item.cofinsCst}</CST>');
        buffer.write('<vBC>${_formatDecimal(item.cofinsBaseCalculo, 2)}</vBC>');
        buffer.write('<pCOFINS>${_formatDecimal(item.cofinsAliquota, 4)}</pCOFINS>');
        buffer.write('<vCOFINS>${_formatDecimal(item.cofinsValor, 2)}</vCOFINS>');
        buffer.write('</COFINSOutr>');
    }
    buffer.write('</COFINS>');
  }

  static void _writeTotal(StringBuffer buffer, Nfce nfce) {
    buffer.write('<total>');
    buffer.write('<ICMSTot>');
    buffer.write('<vBC>0.00</vBC>');
    buffer.write('<vICMS>${_formatDecimal(nfce.valorIcms, 2)}</vICMS>');
    buffer.write('<vICMSDeson>0.00</vICMSDeson>');
    buffer.write('<vFCPUFDest>0.00</vFCPUFDest>');
    buffer.write('<vICMSUFDest>0.00</vICMSUFDest>');
    buffer.write('<vICMSUFRemet>0.00</vICMSUFRemet>');
    buffer.write('<vFCP>0.00</vFCP>');
    buffer.write('<vBCST>0.00</vBCST>');
    buffer.write('<vST>0.00</vST>');
    buffer.write('<vFCPST>0.00</vFCPST>');
    buffer.write('<vFCPSTRet>0.00</vFCPSTRet>');
    buffer.write('<vProd>${_formatDecimal(nfce.valorProdutos, 2)}</vProd>');
    buffer.write('<vFrete>${_formatDecimal(nfce.valorFrete, 2)}</vFrete>');
    buffer.write('<vSeg>0.00</vSeg>');
    buffer.write('<vDesc>${_formatDecimal(nfce.valorDesconto, 2)}</vDesc>');
    buffer.write('<vII>0.00</vII>');
    buffer.write('<vIPI>0.00</vIPI>');
    buffer.write('<vIPIDevol>0.00</vIPIDevol>');
    buffer.write('<vPIS>${_formatDecimal(nfce.valorPis, 2)}</vPIS>');
    buffer.write('<vCOFINS>${_formatDecimal(nfce.valorCofins, 2)}</vCOFINS>');
    buffer.write('<vOutro>${_formatDecimal(nfce.valorOutros, 2)}</vOutro>');
    buffer.write('<vNF>${_formatDecimal(nfce.valorTotal, 2)}</vNF>');
    buffer.write('<vTotTrib>${_formatDecimal(nfce.valorTotalTributos, 2)}</vTotTrib>');
    buffer.write('</ICMSTot>');
    buffer.write('</total>');
  }

  static void _writeTransp(StringBuffer buffer) {
    buffer.write('<transp>');
    buffer.write('<modFrete>9</modFrete>'); // 9 = Sem frete
    buffer.write('</transp>');
  }

  static void _writePag(StringBuffer buffer, List<Pagamento> pagamentos, Nfce nfce) {
    buffer.write('<pag>');
    for (final pag in pagamentos) {
      buffer.write('<detPag>');
      buffer.write('<tPag>${pag.tipo}</tPag>');
      buffer.write('<vPag>${_formatDecimal(pag.valor, 2)}</vPag>');
      buffer.write('</detPag>');
    }
    if (nfce.valorTroco > 0) {
      buffer.write('<vTroco>${_formatDecimal(nfce.valorTroco, 2)}</vTroco>');
    }
    buffer.write('</pag>');
  }

  static void _writeInfNFeSupl(StringBuffer buffer, Empresa empresa, String chaveAcesso, Nfce nfce) {
    final qrCodeUrl = gerarQrCode(empresa, chaveAcesso, nfce);
    final urlConsulta = _getUrlConsulta(empresa.uf);

    buffer.write('<infNFeSupl>');
    buffer.write('<qrCode><![CDATA[$qrCodeUrl]]></qrCode>');
    buffer.write('<urlChave>$urlConsulta</urlChave>');
    buffer.write('</infNFeSupl>');
  }

  /// Gera a URL do QR Code da NFCe.
  static String gerarQrCode(Empresa empresa, String chaveAcesso, Nfce nfce) {
    // Formato: URL?p=chNFe|versaoQRCode|tpAmb|csc_id
    // Hash: hex(sha256(chNFe|versaoQRCode|tpAmb|csc))
    final baseUrl = _getQrCodeBaseUrl(empresa.uf, nfce.ambiente);
    final cscId = empresa.cscId ?? '1';
    final csc = empresa.csc ?? '';

    // Dados para hash
    final dadosHash = '$chaveAcesso|2|${nfce.ambiente}|$csc';
    final hashHex = sha256.convert(utf8.encode(dadosHash)).toString();

    return '$baseUrl?p=$chaveAcesso|2|${nfce.ambiente}|$cscId|$hashHex';
  }

  static String _getQrCodeBaseUrl(String uf, int ambiente) {
    const urls = {
      'SP': {
        1: 'https://www.nfce.fazenda.sp.gov.br/NFCeConsultaPublica/Paginas/ConsultaQRCode.aspx',
        2: 'https://www.homologacao.nfce.fazenda.sp.gov.br/NFCeConsultaPublica/Paginas/ConsultaQRCode.aspx',
      },
      'RS': {
        1: 'https://www.sefaz.rs.gov.br/NFCE/NFCE-COM.aspx',
        2: 'https://www.sefaz.rs.gov.br/NFCE/NFCE-COM.aspx',
      },
      'PR': {
        1: 'http://www.nfce.fazenda.pr.gov.br/nfce/qrcode',
        2: 'http://www.nfce.fazenda.pr.gov.br/nfce-homologacao/qrcode',
      },
      'MT': {
        1: 'https://www.sefaz.mt.gov.br/nfce/consultanfce',
        2: 'https://homologacao.sefaz.mt.gov.br/nfce/consultanfce',
      },
      'MS': {
        1: 'http://www.dfe.ms.gov.br/nfce/qrcode',
        2: 'http://www.dfe.ms.gov.br/nfce-homologacao/qrcode',
      },
      'GO': {
        1: 'http://nfe.sefaz.go.gov.br/nfeweb/sites/nfce/danfeNFCe',
        2: 'http://homologacao.sefaz.go.gov.br/nfeweb/sites/nfce/danfeNFCe',
      },
      'MG': {
        1: 'https://nfce.fazenda.mg.gov.br/portalnfce/sistema/qrcode.xhtml',
        2: 'https://hnfce.fazenda.mg.gov.br/portalnfce/sistema/qrcode.xhtml',
      },
    };

    // SVRS - UFs que usam o QR Code via SVRS
    const svrsQr = {
      1: 'https://www.sefaz.rs.gov.br/NFCE/NFCE-COM.aspx',
      2: 'https://www.sefaz.rs.gov.br/NFCE/NFCE-COM.aspx',
    };

    const ufsSvrs = {
      'AC', 'AL', 'AP', 'BA', 'CE', 'DF', 'ES', 'MA', 'PA', 'PB', 'PE',
      'PI', 'RJ', 'RN', 'RO', 'RR', 'SC', 'SE', 'TO',
    };

    final upperUf = uf.toUpperCase();
    if (urls.containsKey(upperUf)) {
      return urls[upperUf]![ambiente] ?? urls[upperUf]![2]!;
    }
    if (ufsSvrs.contains(upperUf)) {
      return svrsQr[ambiente] ?? svrsQr[2]!;
    }
    return urls['SP']![2]!;
  }

  static String _getUrlConsulta(String uf) {
    const urls = {
      'SP': 'https://www.nfce.fazenda.sp.gov.br/consulta',
      'RS': 'https://www.sefaz.rs.gov.br/NFCE/NFCE-COM.aspx',
      'PR': 'http://www.nfce.fazenda.pr.gov.br',
      'MT': 'https://www.sefaz.mt.gov.br/nfce/consultanfce',
      'MS': 'http://www.dfe.ms.gov.br/nfce',
      'GO': 'http://nfe.sefaz.go.gov.br/nfeweb/sites/nfce/danfeNFCe',
      'MG': 'https://nfce.fazenda.mg.gov.br/portalnfce',
    };

    // UFs que usam SVRS
    const ufsSvrs = {
      'AC', 'AL', 'AP', 'BA', 'CE', 'DF', 'ES', 'MA', 'PA', 'PB', 'PE',
      'PI', 'RJ', 'RN', 'RO', 'RR', 'SC', 'SE', 'TO',
    };

    final upperUf = uf.toUpperCase();
    if (urls.containsKey(upperUf)) return urls[upperUf]!;
    if (ufsSvrs.contains(upperUf)) return 'https://www.sefaz.rs.gov.br/NFCE/NFCE-COM.aspx';
    return 'https://www.nfce.fazenda.sp.gov.br/consulta';
  }

  /// Gera a chave de acesso de 44 dígitos.
  static String gerarChaveAcesso({
    required String uf,
    required DateTime dataEmissao,
    required String cnpj,
    required int modelo,
    required int serie,
    required int numero,
    required int tipoEmissao,
    required String codigoNumerico,
  }) {
    final buffer = StringBuffer();
    // 2 - UF
    buffer.write(uf.padLeft(2, '0'));
    // 4 - AAMM
    final ano = (dataEmissao.year % 100).toString().padLeft(2, '0');
    final mes = dataEmissao.month.toString().padLeft(2, '0');
    buffer.write('$ano$mes');
    // 14 - CNPJ
    buffer.write(cnpj.padLeft(14, '0'));
    // 2 - Modelo
    buffer.write(modelo.toString().padLeft(2, '0'));
    // 3 - Série
    buffer.write(serie.toString().padLeft(3, '0'));
    // 9 - Número
    buffer.write(numero.toString().padLeft(9, '0'));
    // 1 - Tipo emissão
    buffer.write(tipoEmissao.toString());
    // 8 - Código numérico
    buffer.write(codigoNumerico.padLeft(8, '0'));

    // Calcular dígito verificador
    final chave = buffer.toString();
    final dv = _calcularDigitoVerificador(chave);
    return '$chave$dv';
  }

  static int _calcularDigitoVerificador(String chave) {
    final pesos = [2, 3, 4, 5, 6, 7, 8, 9];
    var soma = 0;
    var pesoIdx = 0;

    for (var i = chave.length - 1; i >= 0; i--) {
      soma += int.parse(chave[i]) * pesos[pesoIdx];
      pesoIdx = (pesoIdx + 1) % pesos.length;
    }

    final resto = soma % 11;
    return resto < 2 ? 0 : 11 - resto;
  }

  static String _formatDecimal(double value, int decimals) {
    return value.toStringAsFixed(decimals);
  }

  static String _formatDateTime(DateTime dt) {
    // Usa o offset real do timezone do sistema
    final offset = dt.timeZoneOffset;
    final sign = offset.isNegative ? '-' : '+';
    final hours = offset.inHours.abs().toString().padLeft(2, '0');
    final minutes = (offset.inMinutes.abs() % 60).toString().padLeft(2, '0');
    final iso = dt.toIso8601String().split('.')[0];
    return '$iso$sign$hours:$minutes';
  }

  static String _escapeXml(String text) {
    return text
        .replaceAll('&', '&amp;')
        .replaceAll('<', '&lt;')
        .replaceAll('>', '&gt;')
        .replaceAll('"', '&quot;')
        .replaceAll("'", '&apos;');
  }
}
