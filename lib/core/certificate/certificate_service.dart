import 'dart:typed_data';
import 'dart:convert';
import 'dart:io';
import 'dart:async';

/// Serviço para leitura e manipulação de certificados digitais A1 (PFX/PKCS#12).
/// Versão simplificada usando apenas APIs nativas do Dart.
class CertificateService {
  Uint8List? _pfxBytes;
  String? _pfxPassword;
  String? _cnpj;
  String? _razaoSocial;
  DateTime? _validade;
  DateTime? _validadeInicio;
  String? _serialNumber;

  bool get isLoaded => _pfxBytes != null && _pfxPassword != null;
  String? get cnpj => _cnpj;
  String? get razaoSocial => _razaoSocial;
  DateTime? get validade => _validade;
  DateTime? get validadeInicio => _validadeInicio;
  String? get serialNumber => _serialNumber;
  Uint8List? get certificateBytes => _pfxBytes;
  Uint8List? get privateKeyBytes => _pfxBytes;
  String? get pfxPassword => _pfxPassword;

  /// Carrega um certificado PFX a partir dos bytes e senha.
  Future<CertificateInfo> loadPfx(Uint8List pfxBytes, String password) async {
    print('[CertificateService] Iniciando loadPfx...');
    
    // 1. Validar que o PFX pode ser lido pelo SecurityContext
    try {
      print('[CertificateService] Validando PFX com SecurityContext...');
      final context = SecurityContext();
      context.useCertificateChainBytes(pfxBytes, password: password);
      context.usePrivateKeyBytes(pfxBytes, password: password);
      print('[CertificateService] PFX validado com sucesso!');
    } on TlsException catch (e) {
      print('[CertificateService] ERRO TLS: ${e.message}');
      throw CertificateException('Senha incorreta ou certificado inválido: ${e.message}');
    } catch (e) {
      print('[CertificateService] ERRO desconhecido na validação: $e');
      throw CertificateException('Erro ao validar certificado: $e');
    }

    // PFX é válido - armazenar
    _pfxBytes = pfxBytes;
    _pfxPassword = password;

    // 2. Extrair informações usando servidor HTTPS local temporário
    print('[CertificateService] Extraindo informações do certificado...');
    
    // NUNCA retornar dados falsos - se falhar, lança exceção
    final info = await _extractCertificateInfoViaTls(pfxBytes, password);
    print('[CertificateService] Informações extraídas: $info');
    return info;
  }

  /// Extrai informações do certificado criando uma conexão TLS local
  Future<CertificateInfo> _extractCertificateInfoViaTls(Uint8List pfxBytes, String password) async {
    String? cnpj;
    String? razaoSocial;
    DateTime? notBefore;
    DateTime? notAfter;

    print('[CertificateService] Criando SecurityContext...');
    final context = SecurityContext()
      ..useCertificateChainBytes(pfxBytes, password: password)
      ..usePrivateKeyBytes(pfxBytes, password: password);

    ServerSocket? serverSocket;
    
    try {
      print('[CertificateService] Criando servidor TCP local...');
      serverSocket = await ServerSocket.bind(InternetAddress.loopbackIPv4, 0);
      final port = serverSocket.port;
      print('[CertificateService] Servidor TCP na porta $port');

      // Aceitar conexão em background
      final serverFuture = serverSocket.first.then((socket) async {
        print('[CertificateService] Conexão recebida, fazendo upgrade para TLS...');
        try {
          final secureSocket = await SecureSocket.secureServer(
            socket,
            context,
          );
          print('[CertificateService] TLS upgrade concluído');
          await secureSocket.close();
        } catch (e) {
          print('[CertificateService] Erro no TLS server: $e');
        }
      });

      // Conectar como cliente
      print('[CertificateService] Conectando como cliente...');
      try {
        final clientSocket = await SecureSocket.connect(
          '127.0.0.1',
          port,
          onBadCertificate: (cert) {
            print('[CertificateService] Certificado recebido!');
            print('[CertificateService] Subject: ${cert.subject}');
            print('[CertificateService] Issuer: ${cert.issuer}');
            print('[CertificateService] startValidity: ${cert.startValidity}');
            print('[CertificateService] endValidity: ${cert.endValidity}');
            
            razaoSocial = _extractCnFromSubject(cert.subject);
            cnpj = _extractCnpjFromSubject(cert.subject);
            notBefore = cert.startValidity;
            notAfter = cert.endValidity;
            return true;
          },
        ).timeout(const Duration(seconds: 5));
        
        print('[CertificateService] Conexão TLS estabelecida');
        await clientSocket.close();
      } catch (e) {
        print('[CertificateService] Erro na conexão cliente: $e');
      }

      // Aguardar servidor processar
      await serverFuture.timeout(const Duration(seconds: 2)).catchError((_) {});
      
    } catch (e) {
      print('[CertificateService] Erro geral: $e');
      rethrow;
    } finally {
      print('[CertificateService] Fechando servidor...');
      await serverSocket?.close();
      print('[CertificateService] Cleanup concluído');
    }

    _cnpj = cnpj?.replaceAll(RegExp(r'[^\d]'), '');
    _razaoSocial = razaoSocial;
    _validadeInicio = notBefore;
    _validade = notAfter;

    if (_validade == null) {
      throw CertificateException('Não foi possível extrair a validade do certificado');
    }

    return CertificateInfo(
      cnpj: _cnpj ?? '',
      razaoSocial: _razaoSocial ?? '',
      validade: _validade!,
      validadeInicio: _validadeInicio,
      serialNumber: '',
    );
  }

  String? _extractCnFromSubject(String subject) {
    // Subject format: "CN=Name, O=Org, ..." ou "/CN=Name/O=Org/..."
    final match = RegExp(r'CN=([^,/]+)').firstMatch(subject);
    String? cn = match?.group(1)?.trim();
    
    // Remover CNPJ do final se existir (formato: "RAZAO SOCIAL:12345678901234")
    if (cn != null && cn.contains(':')) {
      cn = cn.split(':').first.trim();
    }
    
    return cn;
  }

  String? _extractCnpjFromSubject(String subject) {
    // CNPJ está no CN após ":" ou como sequência de 14 dígitos
    final match = RegExp(r':(\d{14})').firstMatch(subject);
    if (match != null) return match.group(1);
    
    final match2 = RegExp(r'(\d{14})').firstMatch(subject);
    return match2?.group(1);
  }

  /// Retorna o certificado em formato base64 (bytes do PFX para uso no mTLS)
  String? getCertificateBase64() {
    if (_pfxBytes != null) {
      return base64Encode(_pfxBytes!);
    }
    return null;
  }
}

/// Informações extraídas do certificado digital
class CertificateInfo {
  final String cnpj;
  final String razaoSocial;
  final String organizacao;
  final String municipio;
  final String uf;
  final DateTime validade;
  final DateTime? validadeInicio;
  final String serialNumber;

  CertificateInfo({
    required this.cnpj,
    required this.razaoSocial,
    this.organizacao = '',
    this.municipio = '',
    this.uf = '',
    required this.validade,
    this.validadeInicio,
    required this.serialNumber,
  });

  bool get isValid => validade.isAfter(DateTime.now());

  /// Dias restantes até expirar
  int get diasRestantes => validade.difference(DateTime.now()).inDays;

  @override
  String toString() =>
      'CertificateInfo(cnpj: $cnpj, razaoSocial: $razaoSocial, '
      'validade: $validade, validadeInicio: $validadeInicio)';
}

class CertificateException implements Exception {
  final String message;
  CertificateException(this.message);

  @override
  String toString() => 'CertificateException: $message';
}
