import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:path/path.dart' as p;

/// Cliente HTTP usando cURL nativo via Process.run para requisições mTLS.
/// 
/// Esta implementação resolve o problema NO_RENEGOTIATION que ocorre quando
/// o Dart/Flutter (BoringSSL) tenta se conectar aos webservices da SEFAZ.
/// O BoringSSL não suporta renegociação TLS, que é solicitada pelos servidores SEFAZ.
/// 
/// Usar cURL resolve esse problema pois ele usa OpenSSL que suporta renegociação TLS.
class CurlHttpClient {
  final String _tempDir;
  
  CurlHttpClient() : _tempDir = Directory.systemTemp.path;

  /// Envia uma requisição SOAP para a SEFAZ com certificado digital mTLS.
  /// 
  /// [url] URL do webservice SEFAZ
  /// [soapEnvelope] Envelope SOAP completo
  /// [pfxBytes] Bytes do certificado PFX/PKCS#12
  /// [pfxPassword] Senha do certificado
  /// [soapAction] Ação SOAP (opcional)
  /// [timeoutSeconds] Timeout em segundos (padrão: 30s)
  Future<CurlResponse> sendSoapRequest({
    required String url,
    required String soapEnvelope,
    required Uint8List pfxBytes,
    required String pfxPassword,
    String? soapAction,
    int timeoutSeconds = 30,
  }) async {
    // Criar arquivos temporários
    final timestamp = DateTime.now().millisecondsSinceEpoch;
    final pfxPath = p.join(_tempDir, 'nfce_cert_$timestamp.pfx');
    final requestPath = p.join(_tempDir, 'nfce_request_$timestamp.xml');
    final responsePath = p.join(_tempDir, 'nfce_response_$timestamp.xml');
    final headerPath = p.join(_tempDir, 'nfce_headers_$timestamp.txt');
    
    try {
      // Salvar certificado PFX temporário
      final pfxFile = File(pfxPath);
      await pfxFile.writeAsBytes(pfxBytes);
      
      // Salvar requisição XML temporária
      final requestFile = File(requestPath);
      await requestFile.writeAsString(soapEnvelope, encoding: utf8);
      
      // Construir comando cURL
      final curlArgs = [
        '-s', // Silent mode
        '-S', // Show errors
        '-X', 'POST',
        '--connect-timeout', timeoutSeconds.toString(),
        '--max-time', (timeoutSeconds + 10).toString(),
        
        // Certificado cliente (mTLS)
        '--cert-type', 'P12',
        '--cert', '$pfxPath:$pfxPassword',
        
        // TLS settings
        '--tlsv1.2',
        '--tls-max', '1.2', // SEFAZ geralmente usa TLS 1.2
        
        // Headers
        '-H', 'Content-Type: application/soap+xml; charset=utf-8',
        if (soapAction != null) ...[ '-H', 'SOAPAction: "$soapAction"'],
        
        // Data
        '-d', '@$requestPath',
        
        // Output
        '-o', responsePath,
        '-D', headerPath,
        
        // Write http code to stdout
        '-w', '%{http_code}',
        
        // URL
        url,
      ];
      
      // Executar cURL (no Windows usar curl.exe para evitar alias PowerShell)
      final curlCommand = Platform.isWindows ? 'curl.exe' : 'curl';
      print('[CurlHttpClient] Executando cURL para: $url');
      final result = await Process.run(
        curlCommand,
        curlArgs,
        runInShell: true,
      );
      
      if (result.exitCode != 0) {
        final stderr = result.stderr.toString();
        print('[CurlHttpClient] cURL erro (exit code ${result.exitCode}): $stderr');
        
        // Verificar erros comuns
        if (stderr.contains('SSL certificate problem') || 
            stderr.contains('certificate')) {
          throw CurlException(
            'Erro de certificado SSL: $stderr',
            exitCode: result.exitCode,
          );
        }
        if (stderr.contains('Connection refused') ||
            stderr.contains('Could not connect')) {
          throw CurlException(
            'Não foi possível conectar ao servidor SEFAZ: $stderr',
            exitCode: result.exitCode,
          );
        }
        if (stderr.contains('Operation timed out') ||
            stderr.contains('Timeout')) {
          throw CurlException(
            'Timeout na conexão com SEFAZ: $stderr',
            exitCode: result.exitCode,
          );
        }
        
        throw CurlException(
          'Erro na requisição cURL: $stderr',
          exitCode: result.exitCode,
        );
      }
      
      // Ler código HTTP
      final httpCode = int.tryParse(result.stdout.toString().trim()) ?? 0;
      print('[CurlHttpClient] HTTP Status: $httpCode');
      
      // Ler resposta
      String responseBody = '';
      final responseFile = File(responsePath);
      if (await responseFile.exists()) {
        responseBody = await responseFile.readAsString(encoding: utf8);
      }
      
      // Ler headers
      Map<String, String> headers = {};
      final headerFile = File(headerPath);
      if (await headerFile.exists()) {
        final headerContent = await headerFile.readAsString();
        headers = _parseHeaders(headerContent);
      }
      
      print('[CurlHttpClient] Resposta recebida (${responseBody.length} bytes)');
      
      return CurlResponse(
        statusCode: httpCode,
        body: responseBody,
        headers: headers,
      );
      
    } finally {
      // Limpar arquivos temporários
      await _deleteIfExists(pfxPath);
      await _deleteIfExists(requestPath);
      await _deleteIfExists(responsePath);
      await _deleteIfExists(headerPath);
    }
  }
  
  /// Verifica se o cURL está disponível no sistema
  static Future<bool> isCurlAvailable() async {
    try {
      final curlCommand = Platform.isWindows ? 'curl.exe' : 'curl';
      final result = await Process.run(curlCommand, ['--version']);
      return result.exitCode == 0;
    } catch (e) {
      return false;
    }
  }
  
  /// Obtém a versão do cURL instalado
  static Future<String?> getCurlVersion() async {
    try {
      final curlCommand = Platform.isWindows ? 'curl.exe' : 'curl';
      final result = await Process.run(curlCommand, ['--version']);
      if (result.exitCode == 0) {
        // Primeira linha contém a versão
        final firstLine = result.stdout.toString().split('\n').first;
        return firstLine;
      }
    } catch (e) {
      // Ignorar
    }
    return null;
  }
  
  Map<String, String> _parseHeaders(String headerContent) {
    final headers = <String, String>{};
    final lines = headerContent.split('\n');
    
    for (final line in lines) {
      final colonIndex = line.indexOf(':');
      if (colonIndex > 0) {
        final key = line.substring(0, colonIndex).trim().toLowerCase();
        final value = line.substring(colonIndex + 1).trim();
        headers[key] = value;
      }
    }
    
    return headers;
  }
  
  Future<void> _deleteIfExists(String path) async {
    try {
      final file = File(path);
      if (await file.exists()) {
        await file.delete();
      }
    } catch (e) {
      // Ignorar erros de cleanup
    }
  }
}

/// Resposta de uma requisição cURL
class CurlResponse {
  final int statusCode;
  final String body;
  final Map<String, String> headers;
  
  CurlResponse({
    required this.statusCode,
    required this.body,
    required this.headers,
  });
  
  bool get isSuccess => statusCode >= 200 && statusCode < 300;
  
  @override
  String toString() {
    return 'CurlResponse(statusCode: $statusCode, bodyLength: ${body.length})';
  }
}

/// Exceção para erros do cURL
class CurlException implements Exception {
  final String message;
  final int? exitCode;
  
  CurlException(this.message, {this.exitCode});
  
  @override
  String toString() => 'CurlException: $message (exitCode: $exitCode)';
}
