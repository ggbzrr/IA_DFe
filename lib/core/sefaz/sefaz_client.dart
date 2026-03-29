import 'dart:io';
import 'dart:typed_data';
import 'dart:convert';

import '../constants/sefaz_endpoints.dart';
import 'curl_http_client.dart';

/// Cliente SOAP para comunicação com webservices da SEFAZ.
/// Utiliza mTLS (certificado digital A1) para autenticação.
/// 
/// Estratégia de fallback para NO_RENEGOTIATION:
/// 1. Tenta usar HttpClient nativo (mais rápido)
/// 2. Se falhar com NO_RENEGOTIATION, usa cURL via Process.run
/// 
/// O BoringSSL (usado pelo Dart) não suporta renegociação TLS que é
/// solicitada pelos servidores SEFAZ. O cURL usa OpenSSL que suporta.
class SefazClient {
  final Uint8List? _certificateBytes;
  final String? _certificatePassword;
  final String _uf;
  final int _ambiente;
  String? _initError;
  bool _useCurlFallback = false;
  
  static const int _maxRetries = 3;

  SefazClient({
    required String uf,
    required int ambiente,
    Uint8List? certificateBytes,
    String? certificatePassword,
  })  : _uf = uf,
        _ambiente = ambiente,
        _certificateBytes = certificateBytes,
        _certificatePassword = certificatePassword {
    
    // Validar certificado
    if (certificateBytes == null || certificatePassword == null || certificatePassword.isEmpty) {
      _initError = 'Certificado ou senha não configurados';
    } else {
      // Validar que o certificado pode ser carregado
      try {
        final context = SecurityContext();
        context.useCertificateChainBytes(certificateBytes, password: certificatePassword);
        context.usePrivateKeyBytes(certificateBytes, password: certificatePassword);
      } on TlsException catch (e) {
        _initError = 'Erro no certificado: ${e.message}';
      } catch (e) {
        _initError = 'Erro ao validar certificado: $e';
      }
    }
  }

  /// Cria um novo HttpClient com mTLS configurado
  HttpClient _createHttpClient() {
    final context = SecurityContext();
    context.useCertificateChainBytes(_certificateBytes!, password: _certificatePassword);
    context.usePrivateKeyBytes(_certificateBytes!, password: _certificatePassword);
    
    final client = HttpClient(context: context);
    client.badCertificateCallback = (cert, host, port) => true;
    // Desabilitar conexões persistentes para evitar NO_RENEGOTIATION
    client.idleTimeout = Duration.zero;
    client.maxConnectionsPerHost = 1;
    client.connectionTimeout = const Duration(seconds: 30);
    return client;
  }

  /// Envia NFCe para autorização na SEFAZ
  Future<SefazResponse> autorizarNfce(String xmlAssinado) async {
    final soapBody = _buildSoapEnvelope(
      'nfeAutorizacaoLote',
      '<enviNFe xmlns="http://www.portalfiscal.inf.br/nfe" versao="4.00">'
          '<idLote>${DateTime.now().millisecondsSinceEpoch}</idLote>'
          '<indSinc>1</indSinc>' // Síncrono para NFCe
          '$xmlAssinado'
          '</enviNFe>',
    );

    return _sendRequest('NFeAutorizacao', soapBody);
  }

  /// Consulta retorno de autorização
  Future<SefazResponse> consultarRetorno(String recibo) async {
    final soapBody = _buildSoapEnvelope(
      'nfeRetAutorizacaoLote',
      '<consReciNFe xmlns="http://www.portalfiscal.inf.br/nfe" versao="4.00">'
          '<tpAmb>$_ambiente</tpAmb>'
          '<nRec>$recibo</nRec>'
          '</consReciNFe>',
    );

    return _sendRequest('NFeRetAutorizacao', soapBody);
  }

  /// Consulta protocolo (status) de uma NFCe pela chave de acesso
  Future<SefazResponse> consultarProtocolo(String chaveAcesso) async {
    final soapBody = _buildSoapEnvelope(
      'nfeConsultaNF',
      '<consSitNFe xmlns="http://www.portalfiscal.inf.br/nfe" versao="4.00">'
          '<tpAmb>$_ambiente</tpAmb>'
          '<xServ>CONSULTAR</xServ>'
          '<chNFe>$chaveAcesso</chNFe>'
          '</consSitNFe>',
    );

    return _sendRequest('NFeConsultaProtocolo', soapBody);
  }

  /// Verifica status do serviço SEFAZ
  Future<SefazResponse> statusServico() async {
    final soapBody = _buildSoapEnvelope(
      'nfeStatusServicoNF',
      '<consStatServ xmlns="http://www.portalfiscal.inf.br/nfe" versao="4.00">'
          '<tpAmb>$_ambiente</tpAmb>'
          '<cUF>${SefazEndpoints.getCodigoUf(_uf)}</cUF>'
          '<xServ>STATUS</xServ>'
          '</consStatServ>',
    );

    return _sendRequest('NFeStatusServico', soapBody);
  }

  /// Envia evento de cancelamento
  Future<SefazResponse> cancelarNfce({
    required String chaveAcesso,
    required String protocolo,
    required String justificativa,
    required String cnpj,
    required int sequencia,
  }) async {
    final orgao = SefazEndpoints.getCodigoUf(_uf);
    final dataEvento = _formatDateTime(DateTime.now());
    final idEvento = 'ID110111$chaveAcesso${sequencia.toString().padLeft(2, '0')}';

    final eventoXml = '<envEvento xmlns="http://www.portalfiscal.inf.br/nfe" versao="4.00">'
        '<idLote>${DateTime.now().millisecondsSinceEpoch}</idLote>'
        '<evento versao="4.00">'
        '<infEvento Id="$idEvento">'
        '<cOrgao>$orgao</cOrgao>'
        '<tpAmb>$_ambiente</tpAmb>'
        '<CNPJ>$cnpj</CNPJ>'
        '<chNFe>$chaveAcesso</chNFe>'
        '<dhEvento>$dataEvento</dhEvento>'
        '<tpEvento>110111</tpEvento>'
        '<nSeqEvento>$sequencia</nSeqEvento>'
        '<verEvento>1.00</verEvento>'
        '<detEvento versao="1.00">'
        '<descEvento>Cancelamento</descEvento>'
        '<nProt>$protocolo</nProt>'
        '<xJust>$justificativa</xJust>'
        '</detEvento>'
        '</infEvento>'
        '</evento>'
        '</envEvento>';

    final soapBody = _buildSoapEnvelope('nfeRecepcaoEvento', eventoXml);
    return _sendRequest('RecepcaoEvento', soapBody);
  }

  /// Inutiliza faixa de numeração
  Future<SefazResponse> inutilizar({
    required String cnpj,
    required int serie,
    required int numeroInicial,
    required int numeroFinal,
    required String justificativa,
    required int ano,
  }) async {
    final uf = SefazEndpoints.getCodigoUf(_uf);
    final idInut =
        'ID$uf${cnpj}65${serie.toString().padLeft(3, '0')}'
        '${numeroInicial.toString().padLeft(9, '0')}${numeroFinal.toString().padLeft(9, '0')}';

    final inutXml = '<inutNFe xmlns="http://www.portalfiscal.inf.br/nfe" versao="4.00">'
        '<infInut Id="$idInut">'
        '<tpAmb>$_ambiente</tpAmb>'
        '<xServ>INUTILIZAR</xServ>'
        '<cUF>$uf</cUF>'
        '<ano>$ano</ano>'
        '<CNPJ>$cnpj</CNPJ>'
        '<mod>65</mod>'
        '<serie>$serie</serie>'
        '<nNFIni>$numeroInicial</nNFIni>'
        '<nNFFin>$numeroFinal</nNFFin>'
        '<xJust>$justificativa</xJust>'
        '</infInut>'
        '</inutNFe>';

    final soapBody = _buildSoapEnvelope('nfeInutilizacaoNF', inutXml);
    return _sendRequest('NFeInutilizacao', soapBody);
  }

  /// Monta o envelope SOAP com namespace correto para cada serviço
  String _buildSoapEnvelope(String servico, String body) {
    // Cada serviço SEFAZ tem seu próprio namespace WSDL
    final namespaceMap = {
      'nfeAutorizacaoLote': 'NFeAutorizacao4',
      'nfeRetAutorizacaoLote': 'NFeRetAutorizacao4', 
      'nfeConsultaNF': 'NFeConsultaProtocolo4',
      'nfeStatusServicoNF': 'NFeStatusServico4',
      'nfeRecepcaoEvento': 'NFeRecepcaoEvento4',
      'nfeInutilizacaoNF': 'NFeInutilizacao4',
    };
    
    final wsdlService = namespaceMap[servico] ?? 'NFeAutorizacao4';
    
    return '<?xml version="1.0" encoding="UTF-8"?>'
        '<soap12:Envelope xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" '
        'xmlns:xsd="http://www.w3.org/2001/XMLSchema" '
        'xmlns:soap12="http://www.w3.org/2003/05/soap-envelope">'
        '<soap12:Header/>'
        '<soap12:Body>'
        '<nfeDadosMsg xmlns="http://www.portalfiscal.inf.br/nfe/wsdl/$wsdlService">'
        '$body'
        '</nfeDadosMsg>'
        '</soap12:Body>'
        '</soap12:Envelope>';
  }

  /// Envia a requisição SOAP para a SEFAZ usando HttpClient nativo
  /// ou cURL como fallback em caso de NO_RENEGOTIATION
  Future<SefazResponse> _sendRequest(String servico, String soapBody) async {
    // Verificar se houve erro na inicialização do mTLS
    if (_initError != null) {
      return SefazResponse(
        success: false,
        statusCode: 0,
        message: _initError!,
      );
    }
    
    final url = SefazEndpoints.getUrl(_uf, _ambiente, servico);
    if (url == null) {
      return SefazResponse(
        success: false,
        statusCode: 0,
        message: 'URL do serviço $servico não encontrada para UF $_uf',
      );
    }

    // Se já sabemos que precisamos usar cURL, ir direto para ele
    if (_useCurlFallback) {
      return _sendRequestWithCurl(url, soapBody, servico);
    }

    // Retry loop para lidar com NO_RENEGOTIATION
    Exception? lastError;
    for (int attempt = 0; attempt < _maxRetries; attempt++) {
      // Criar novo HttpClient para cada tentativa (evita NO_RENEGOTIATION)
      final client = _createHttpClient();
      
      try {
        final uri = Uri.parse(url);
        final request = await client.postUrl(uri);
        
        // Headers SOAP
        request.headers.set('Content-Type', 'application/soap+xml; charset=utf-8');
        request.headers.set('SOAPAction', '');
        request.headers.set('Connection', 'close');
        
        // Enviar body
        final bodyBytes = utf8.encode(soapBody);
        request.contentLength = bodyBytes.length;
        request.add(bodyBytes);
        
        // Aguardar resposta
        final response = await request.close();
        final responseBody = await response.transform(utf8.decoder).join();
        
        // Parse da resposta
        return _parseResponse(responseBody);
      } on HandshakeException catch (e) {
        lastError = e;
        final errorStr = e.toString();
        
        if (errorStr.contains('NO_RENEGOTIATION') || errorStr.contains('RENEGOTIATION')) {
          // Tentar usar cURL como fallback
          print('[SefazClient] NO_RENEGOTIATION detectado, usando cURL como fallback');
          _useCurlFallback = true;
          return _sendRequestWithCurl(url, soapBody, servico);
        }
        
        return SefazResponse(
          success: false,
          statusCode: 0,
          message: 'Erro SSL/TLS: Certificado pode estar expirado ou inválido. $e',
        );
      } on SocketException catch (e) {
        return SefazResponse(
          success: false,
          statusCode: 0,
          message: 'Sem conexão com a internet: ${e.message}',
        );
      } on HttpException catch (e) {
        lastError = e;
        final errorStr = e.toString();
        
        if (errorStr.contains('NO_RENEGOTIATION')) {
          print('[SefazClient] NO_RENEGOTIATION detectado, usando cURL como fallback');
          _useCurlFallback = true;
          return _sendRequestWithCurl(url, soapBody, servico);
        }
        
        return SefazResponse(
          success: false,
          statusCode: 0,
          message: 'Erro HTTP: ${e.message}',
        );
      } catch (e) {
        lastError = e is Exception ? e : Exception(e.toString());
        final errorStr = e.toString();
        
        if (errorStr.contains('NO_RENEGOTIATION')) {
          print('[SefazClient] NO_RENEGOTIATION detectado, usando cURL como fallback');
          _useCurlFallback = true;
          return _sendRequestWithCurl(url, soapBody, servico);
        }
        
        return SefazResponse(
          success: false,
          statusCode: 0,
          message: 'Erro inesperado: $errorStr',
        );
      } finally {
        client.close(force: true);
      }
    }
    
    // Se chegou aqui, todas as tentativas falharam
    return SefazResponse(
      success: false,
      statusCode: 0,
      message: 'Falha após $_maxRetries tentativas: ${lastError?.toString() ?? "Erro desconhecido"}',
    );
  }

  /// Envia requisição usando cURL via Process.run (resolve NO_RENEGOTIATION)
  Future<SefazResponse> _sendRequestWithCurl(String url, String soapBody, String servico) async {
    try {
      // Verificar se cURL está disponível
      if (!await CurlHttpClient.isCurlAvailable()) {
        return SefazResponse(
          success: false,
          statusCode: 0,
          message: 'cURL não está disponível no sistema. '
              'Instale o cURL para resolver o problema de NO_RENEGOTIATION.',
        );
      }

      // Debug: mostrar XML sendo enviado
      print('[SefazClient] Serviço: $servico');
      print('[SefazClient] URL: $url');
      print('[SefazClient] SOAP Envelope (primeiros 500 chars):');
      print(soapBody.substring(0, soapBody.length > 500 ? 500 : soapBody.length));

      final curl = CurlHttpClient();
      final response = await curl.sendSoapRequest(
        url: url,
        soapEnvelope: soapBody,
        pfxBytes: _certificateBytes!,
        pfxPassword: _certificatePassword!,
        timeoutSeconds: 30,
      );

      // Debug: mostrar resposta completa
      print('[SefazClient] Resposta HTTP ${response.statusCode}:');
      print(response.body);

      if (!response.isSuccess) {
        return SefazResponse(
          success: false,
          statusCode: response.statusCode,
          message: 'Erro HTTP ${response.statusCode} do servidor SEFAZ',
          xmlRetorno: response.body,
        );
      }

      return _parseResponse(response.body);
    } on CurlException catch (e) {
      return SefazResponse(
        success: false,
        statusCode: 0,
        message: 'Erro cURL: ${e.message}',
      );
    } catch (e) {
      return SefazResponse(
        success: false,
        statusCode: 0,
        message: 'Erro ao usar cURL: $e',
      );
    }
  }

  /// Parse da resposta XML da SEFAZ
  SefazResponse _parseResponse(String responseBody) {
    final cStat = _extractTag(responseBody, 'cStat');
    final xMotivo = _extractTag(responseBody, 'xMotivo');
    final protocolo = _extractTag(responseBody, 'nProt');
    final chaveAcesso = _extractTag(responseBody, 'chNFe');

    final isSuccess = cStat == '100' || // Autorizado
        cStat == '135' || // Evento registrado (cancelamento)
        cStat == '102' || // Inutilizado
        cStat == '107'; // Serviço em operação

    return SefazResponse(
      success: isSuccess,
      statusCode: int.tryParse(cStat ?? '0') ?? 0,
      message: xMotivo ?? 'Sem resposta',
      protocolo: protocolo,
      chaveAcesso: chaveAcesso,
      xmlRetorno: responseBody,
    );
  }

  String? _extractTag(String xml, String tag) {
    // Suporta tags com ou sem namespace (ex: <cStat>, <ns:cStat>, <nfe:cStat>)
    final regex = RegExp('<(?:[\\w]+:)?$tag[^>]*>(.*?)</(?:[\\w]+:)?$tag>', dotAll: true);
    final match = regex.firstMatch(xml);
    return match?.group(1)?.trim();
  }

  String _formatDateTime(DateTime dt) {
    // Usa o offset real do timezone do sistema ao invés de hardcodar -03:00
    final offset = dt.timeZoneOffset;
    final sign = offset.isNegative ? '-' : '+';
    final hours = offset.inHours.abs().toString().padLeft(2, '0');
    final minutes = (offset.inMinutes.abs() % 60).toString().padLeft(2, '0');
    return '${dt.toIso8601String().split('.')[0]}$sign$hours:$minutes';
  }
}

/// Resposta da SEFAZ
class SefazResponse {
  final bool success;
  final int statusCode;
  final String message;
  final String? protocolo;
  final String? chaveAcesso;
  final String? xmlRetorno;

  SefazResponse({
    required this.success,
    required this.statusCode,
    required this.message,
    this.protocolo,
    this.chaveAcesso,
    this.xmlRetorno,
  });

  @override
  String toString() =>
      'SefazResponse(success: $success, status: $statusCode, '
      'message: $message, protocolo: $protocolo)';
}
