import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:drift/drift.dart';
import 'package:path/path.dart' as p;

import '../../data/database/app_database.dart';
import '../../data/database/tables/nfces.dart';
import '../sefaz/sefaz_client.dart';
import '../xml/nfce_xml_builder.dart';
import '../xml/xml_signer_service.dart';

/// Resultado da emissão de NFCe
class EmissaoResult {
  final bool success;
  final String message;
  final String? protocolo;
  final String? chaveAcesso;

  EmissaoResult({
    required this.success,
    required this.message,
    this.protocolo,
    this.chaveAcesso,
  });
}

/// Serviço para emissão de NFCe
class NfceService {
  final AppDatabase _db;

  NfceService(this._db);

  /// Emite uma NFCe para a SEFAZ
  Future<EmissaoResult> emitirNfce({
    required int nfceId,
    required Empresa empresa,
  }) async {
    try {
      // 1. Buscar dados da NFCe
      final nfce = await _db.getNfce(nfceId);
      final itens = await _db.getItensNfce(nfceId);
      final pagamentos = await _db.getPagamentos(nfceId);

      if (itens.isEmpty) {
        return EmissaoResult(
          success: false,
          message: 'NFCe sem itens',
        );
      }

      if (pagamentos.isEmpty) {
        return EmissaoResult(
          success: false,
          message: 'NFCe sem pagamentos',
        );
      }

      // 2. Validar certificado
      if (empresa.certificadoBytes == null || empresa.certificadoSenha == null) {
        return EmissaoResult(
          success: false,
          message: 'Certificado digital não configurado',
        );
      }

      // 3. Gerar chave de acesso se não existir
      String chaveAcesso = nfce.chaveAcesso ?? _gerarChaveAcesso(
        uf: empresa.uf,
        dataEmissao: nfce.dataEmissao,
        cnpj: empresa.cnpj,
        mod: 65,
        serie: nfce.serie,
        numero: nfce.numero,
        tpEmis: 1,
        codigo: nfce.numero,
      );

      // 4. Montar XML usando método estático
      final xmlSemAssinatura = NfceXmlBuilder.buildXml(
        empresa: empresa,
        nfce: nfce,
        itens: itens,
        pagamentos: pagamentos,
        chaveAcesso: chaveAcesso,
      );

      // 5. Extrair chave privada e certificado do PFX
      final certInfo = await _extrairCertificado(
        empresa.certificadoBytes!,
        empresa.certificadoSenha!,
      );

      // 6. Assinar XML
      final xmlAssinado = XmlSignerService.signXml(
        xml: xmlSemAssinatura,
        privateKeyDer: certInfo.privateKeyDer,
        certificateBase64: certInfo.certificateBase64,
        referenceUri: '#NFe$chaveAcesso',
      );

      // 7. Enviar para SEFAZ
      final sefazClient = SefazClient(
        uf: empresa.uf,
        ambiente: empresa.ambiente,
        certificateBytes: empresa.certificadoBytes,
        certificatePassword: empresa.certificadoSenha,
      );

      final response = await sefazClient.autorizarNfce(xmlAssinado);

      // 8. Atualizar NFCe no banco
      if (response.success) {
        await (_db.update(_db.nfces)..where((n) => n.id.equals(nfceId))).write(
          NfcesCompanion(
            status: const Value(NfceStatus.autorizada),
            chaveAcesso: Value(response.chaveAcesso ?? chaveAcesso),
            protocolo: Value(response.protocolo),
            xmlRetorno: Value(response.xmlRetorno),
          ),
        );

        return EmissaoResult(
          success: true,
          message: response.message,
          protocolo: response.protocolo,
          chaveAcesso: response.chaveAcesso ?? chaveAcesso,
        );
      } else {
        // Atualizar status para rejeitada se houve rejeição
        final statusCode = response.statusCode;
        final novoStatus = (statusCode >= 200 && statusCode < 300) 
            ? NfceStatus.rejeitada 
            : NfceStatus.pendente;

        await (_db.update(_db.nfces)..where((n) => n.id.equals(nfceId))).write(
          NfcesCompanion(
            status: Value(novoStatus),
          ),
        );

        return EmissaoResult(
          success: false,
          message: response.message,
        );
      }
    } catch (e) {
      return EmissaoResult(
        success: false,
        message: 'Erro: $e',
      );
    }
  }

  /// Gera a chave de acesso da NFCe (44 dígitos)
  String _gerarChaveAcesso({
    required String uf,
    required DateTime dataEmissao,
    required String cnpj,
    required int mod,
    required int serie,
    required int numero,
    required int tpEmis,
    required int codigo,
  }) {
    final cUF = _getCodigoUF(uf).toString().padLeft(2, '0');
    final aamm = '${dataEmissao.year.toString().substring(2)}${dataEmissao.month.toString().padLeft(2, '0')}';
    final cnpjLimpo = cnpj.replaceAll(RegExp(r'[^\d]'), '').padLeft(14, '0');
    final sMod = mod.toString().padLeft(2, '0');
    final sSerie = serie.toString().padLeft(3, '0');
    final sNumero = numero.toString().padLeft(9, '0');
    final sTpEmis = tpEmis.toString();
    final sCodigo = codigo.toString().padLeft(8, '0');

    final semDv = '$cUF$aamm$cnpjLimpo$sMod$sSerie$sNumero$sTpEmis$sCodigo';
    final dv = _calcularDV(semDv);

    return '$semDv$dv';
  }

  int _calcularDV(String chave) {
    final pesos = [2, 3, 4, 5, 6, 7, 8, 9];
    int soma = 0;
    int pesoIdx = 0;

    for (int i = chave.length - 1; i >= 0; i--) {
      soma += int.parse(chave[i]) * pesos[pesoIdx % pesos.length];
      pesoIdx++;
    }

    final resto = soma % 11;
    return resto < 2 ? 0 : 11 - resto;
  }

  int _getCodigoUF(String uf) {
    const codigos = {
      'AC': 12, 'AL': 27, 'AM': 13, 'AP': 16, 'BA': 29,
      'CE': 23, 'DF': 53, 'ES': 32, 'GO': 52, 'MA': 21,
      'MG': 31, 'MS': 50, 'MT': 51, 'PA': 15, 'PB': 25,
      'PE': 26, 'PI': 22, 'PR': 41, 'RJ': 33, 'RN': 24,
      'RO': 11, 'RR': 14, 'RS': 43, 'SC': 42, 'SE': 28,
      'SP': 35, 'TO': 17,
    };
    return codigos[uf.toUpperCase()] ?? 35;
  }

  Future<_CertificateInfo> _extrairCertificado(Uint8List pfxBytes, String senha) async {
    final tempDir = Directory.systemTemp.path;
    final timestamp = DateTime.now().millisecondsSinceEpoch;
    final pfxPath = p.join(tempDir, 'nfce_cert_$timestamp.pfx');
    
    try {
      // Salvar PFX temporário
      await File(pfxPath).writeAsBytes(pfxBytes);
      
      // Tentar diferentes localizações do OpenSSL
      final opensslPaths = [
        'openssl',
        'C:\\Program Files\\Git\\usr\\bin\\openssl.exe',
        'C:\\Program Files (x86)\\Git\\usr\\bin\\openssl.exe',
        'C:\\OpenSSL-Win64\\bin\\openssl.exe',
        'C:\\OpenSSL\\bin\\openssl.exe',
      ];
      
      String? opensslPath;
      for (final path in opensslPaths) {
        final result = await Process.run(path, ['version'], runInShell: true);
        if (result.exitCode == 0) {
          opensslPath = path;
          break;
        }
      }
      
      if (opensslPath == null) {
        throw Exception(
          'OpenSSL não encontrado. Instale Git for Windows ou OpenSSL.\n'
          'Download: https://git-scm.com/download/win'
        );
      }
      
      print('[NfceService] Usando OpenSSL: $opensslPath');
      
      // Extrair chave privada
      final keyResult = await Process.run(
        opensslPath,
        ['pkcs12', '-in', pfxPath, '-nocerts', '-nodes', '-passin', 'pass:$senha'],
        runInShell: true,
      );
      
      if (keyResult.exitCode != 0) {
        throw Exception('Erro ao extrair chave: ${keyResult.stderr}');
      }
      
      final keyPem = keyResult.stdout.toString();
      
      // Extrair certificado
      final certResult = await Process.run(
        opensslPath,
        ['pkcs12', '-in', pfxPath, '-clcerts', '-nokeys', '-passin', 'pass:$senha'],
        runInShell: true,
      );
      
      final certPem = certResult.stdout.toString();
      
      // Converter PEM para DER (chave)
      final keyDer = _pemToDer(keyPem, 'RSA PRIVATE KEY') ?? 
                     _pemToDer(keyPem, 'PRIVATE KEY');
      
      // Extrair base64 do certificado
      final certBase64 = _extractPemBase64(certPem, 'CERTIFICATE');
      
      if (keyDer == null) {
        throw Exception('Não foi possível extrair a chave privada do certificado');
      }
      
      print('[NfceService] Chave extraída: ${keyDer.length} bytes');
      print('[NfceService] Certificado: ${certBase64?.length ?? 0} chars');
      
      return _CertificateInfo(
        privateKeyDer: keyDer,
        certificateBase64: certBase64 ?? '',
      );
    } finally {
      // Limpar arquivos temporários
      try { await File(pfxPath).delete(); } catch (_) {}
    }
  }
  
  Uint8List? _pemToDer(String pem, String type) {
    final regex = RegExp('-----BEGIN $type-----([\\s\\S]*?)-----END $type-----');
    final match = regex.firstMatch(pem);
    if (match != null) {
      final base64Content = match.group(1)!.replaceAll(RegExp(r'\s'), '');
      return base64Decode(base64Content);
    }
    return null;
  }
  
  String? _extractPemBase64(String pem, String type) {
    final regex = RegExp('-----BEGIN $type-----([\\s\\S]*?)-----END $type-----');
    final match = regex.firstMatch(pem);
    if (match != null) {
      return match.group(1)!.replaceAll(RegExp(r'\s'), '');
    }
    return null;
  }
}

class _CertificateInfo {
  final Uint8List privateKeyDer;
  final String certificateBase64;

  _CertificateInfo({
    required this.privateKeyDer,
    required this.certificateBase64,
  });
}
