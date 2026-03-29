import 'dart:convert';
import 'dart:typed_data';

import 'package:asn1lib/asn1lib.dart';
import 'package:crypto/crypto.dart';
import 'package:pointycastle/export.dart';

/// Serviço de assinatura digital XML usando RSA-SHA256.
class XmlSignerService {
  /// Assina digitalmente o XML da NFCe.
  ///
  /// [xml] - XML completo da NFCe (sem assinatura)
  /// [privateKeyPem] - Chave privada RSA em formato PEM
  /// [certificateBase64] - Certificado X.509 em base64
  /// [referenceUri] - URI da referência (#NFe + chaveAcesso)
  static String signXml({
    required String xml,
    required Uint8List privateKeyDer,
    required String certificateBase64,
    required String referenceUri,
  }) {
    // 1. Extrair o elemento infNFe para assinar
    final infNFeRegex = RegExp(r'<infNFe[^>]*>.*?</infNFe>', dotAll: true);
    final infNFeMatch = infNFeRegex.firstMatch(xml);
    if (infNFeMatch == null) {
      throw SignatureException('Elemento <infNFe> não encontrado no XML');
    }
    final infNFeXml = infNFeMatch.group(0)!;

    // 2. Canonicalizar o XML (C14N - remover espaços extras, normalizar)
    final canonicalized = canonicalize(infNFeXml);

    // 3. Calcular digest SHA-256
    final digestBytes = sha256.convert(utf8.encode(canonicalized)).bytes;
    final digestBase64 = base64Encode(Uint8List.fromList(digestBytes));

    // 4. Montar o SignedInfo
    final signedInfo = _buildSignedInfo(referenceUri, digestBase64);

    // 5. Canonicalizar o SignedInfo
    final signedInfoCanonicalized = canonicalize(signedInfo);

    // 6. Assinar o SignedInfo com RSA-SHA256
    final signatureValue = _rsaSign(
      Uint8List.fromList(utf8.encode(signedInfoCanonicalized)),
      privateKeyDer,
    );

    // 7. Montar o bloco <Signature>
    final signatureBlock = _buildSignatureBlock(
      signedInfo,
      signatureValue,
      certificateBase64,
    );

    // 8. Inserir a assinatura no XML (após </infNFe>)
    final signedXml = xml.replaceFirst(
      '</infNFe>',
      '</infNFe>$signatureBlock',
    );

    return signedXml;
  }

  /// Canonicalização simplificada C14N 1.0.
  static String canonicalize(String xml) {
    // Remover declaração XML
    var result = xml.replaceAll(RegExp(r'<\?xml[^?]*\?>'), '');
    // Remover espaços entre tags
    result = result.replaceAll(RegExp(r'>\s+<'), '><');
    // Normalizar self-closing tags
    result = result.replaceAll(RegExp(r'\s*/>'), '/>');
    // Remover espaços desnecessários
    result = result.trim();
    return result;
  }

  static String _buildSignedInfo(String referenceUri, String digestValue) {
    return '<SignedInfo xmlns="http://www.w3.org/2000/09/xmldsig#">'
        '<CanonicalizationMethod Algorithm="http://www.w3.org/TR/2001/REC-xml-c14n-20010315"/>'
        '<SignatureMethod Algorithm="http://www.w3.org/2001/04/xmldsig-more#rsa-sha256"/>'
        '<Reference URI="$referenceUri">'
        '<Transforms>'
        '<Transform Algorithm="http://www.w3.org/2000/09/xmldsig#enveloped-signature"/>'
        '<Transform Algorithm="http://www.w3.org/TR/2001/REC-xml-c14n-20010315"/>'
        '</Transforms>'
        '<DigestMethod Algorithm="http://www.w3.org/2001/04/xmlenc#sha256"/>'
        '<DigestValue>$digestValue</DigestValue>'
        '</Reference>'
        '</SignedInfo>';
  }

  static String _rsaSign(Uint8List data, Uint8List privateKeyDer) {
    // Parse da chave privada DER
    final privateKey = _parsePrivateKeyDer(privateKeyDer);

    // Criar assinatura RSA-SHA256
    final signer = RSASigner(SHA256Digest(), '0609608648016503040201');
    signer.init(true, PrivateKeyParameter<RSAPrivateKey>(privateKey));

    final RSASignature signature = signer.generateSignature(data) as dynamic;
    return base64Encode(signature.bytes);
  }

  static RSAPrivateKey _parsePrivateKeyDer(Uint8List bytes) {
    // Parse ASN.1 DER para extrair componentes RSA
    // Suporta PKCS#1, PKCS#8 e tenta encontrar RSAPrivateKey em estruturas aninhadas
    try {
      final asn1Parser = ASN1Parser(bytes);
      final topSequence = asn1Parser.nextObject() as ASN1Sequence;
      final elements = topSequence.elements;

      // Tentar extrair direto como PKCS#1
      if (_looksLikeRsaKey(elements)) {
        return _extractRsaKey(elements);
      }

      // Tentar PKCS#8: buscar OctetString que contém a chave
      for (final element in elements) {
        if (element is ASN1OctetString) {
          try {
            final innerParser = ASN1Parser(element.valueBytes());
            final innerSeq = innerParser.nextObject() as ASN1Sequence;
            if (_looksLikeRsaKey(innerSeq.elements)) {
              return _extractRsaKey(innerSeq.elements);
            }
          } catch (_) {
            continue;
          }
        }
        // Buscar recursivamente em sequences
        if (element is ASN1Sequence) {
          try {
            if (_looksLikeRsaKey(element.elements)) {
              return _extractRsaKey(element.elements);
            }
            // Tentar mais um nível
            for (final inner in element.elements) {
              if (inner is ASN1OctetString) {
                try {
                  final p = ASN1Parser(inner.valueBytes());
                  final s = p.nextObject() as ASN1Sequence;
                  if (_looksLikeRsaKey(s.elements)) {
                    return _extractRsaKey(s.elements);
                  }
                } catch (_) {}
              }
            }
          } catch (_) {
            continue;
          }
        }
      }

      throw SignatureException('Não foi possível encontrar chave RSA no DER');
    } catch (e) {
      throw SignatureException('Erro ao parsear chave privada: $e');
    }
  }

  static bool _looksLikeRsaKey(List<ASN1Object> elements) {
    // RSAPrivateKey tem 9 elementos, todos INTEGER (exceto possivelmente versão)
    if (elements.length < 6) return false;
    // Verificar se elementos 1-5 são integers (modulus, exp, etc)
    for (var i = 1; i <= 5 && i < elements.length; i++) {
      if (elements[i] is! ASN1Integer) return false;
    }
    return true;
  }

  static RSAPrivateKey _extractRsaKey(List<ASN1Object> elements) {
    // RSAPrivateKey ::= SEQUENCE {
    //   version INTEGER,           -- 0
    //   modulus INTEGER,           -- 1
    //   publicExponent INTEGER,    -- 2
    //   privateExponent INTEGER,   -- 3
    //   prime1 INTEGER,            -- 4
    //   prime2 INTEGER,            -- 5
    //   exponent1 INTEGER,         -- 6
    //   exponent2 INTEGER,         -- 7
    //   coefficient INTEGER        -- 8
    // }
    if (elements.length < 6) {
      throw SignatureException(
        'Estrutura RSA inválida: esperado 9 elementos, encontrado ${elements.length}',
      );
    }

    // Validar que os elementos necessários são integers
    for (var i = 1; i <= 5; i++) {
      if (elements[i] is! ASN1Integer) {
        throw SignatureException(
          'Elemento $i deveria ser ASN1Integer, mas é ${elements[i].runtimeType}',
        );
      }
    }

    final modulus = (elements[1] as ASN1Integer).valueAsBigInteger;
    final privateExponent = (elements[3] as ASN1Integer).valueAsBigInteger;
    final prime1 = (elements[4] as ASN1Integer).valueAsBigInteger;
    final prime2 = (elements[5] as ASN1Integer).valueAsBigInteger;

    return RSAPrivateKey(modulus, privateExponent, prime1, prime2);
  }

  static String _buildSignatureBlock(
    String signedInfo,
    String signatureValue,
    String certificateBase64,
  ) {
    return '<Signature xmlns="http://www.w3.org/2000/09/xmldsig#">'
        '$signedInfo'
        '<SignatureValue>$signatureValue</SignatureValue>'
        '<KeyInfo>'
        '<X509Data>'
        '<X509Certificate>$certificateBase64</X509Certificate>'
        '</X509Data>'
        '</KeyInfo>'
        '</Signature>';
  }
}

class SignatureException implements Exception {
  final String message;
  SignatureException(this.message);

  @override
  String toString() => 'SignatureException: $message';
}
