import 'dart:convert';
import 'dart:typed_data';

import 'package:crypto/crypto.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nfce_app/core/xml/xml_signer_service.dart';

void main() {
  group('XmlSignerService', () {
    group('canonicalize', () {
      test('deve remover declaração XML', () {
        const xml = '<?xml version="1.0" encoding="UTF-8"?><root><child/></root>';
        final result = XmlSignerService.canonicalize(xml);
        expect(result, isNot(contains('<?xml')));
        expect(result, contains('<root>'));
      });

      test('deve remover espaços entre tags', () {
        const xml = '<root>  <child>   </child>  </root>';
        final result = XmlSignerService.canonicalize(xml);
        expect(result, '<root><child></child></root>');
      });

      test('deve preservar conteúdo de texto', () {
        const xml = '<root><name>Test Value</name></root>';
        final result = XmlSignerService.canonicalize(xml);
        expect(result, contains('Test Value'));
      });

      test('deve fazer trim do resultado', () {
        const xml = '  <root/>  ';
        final result = XmlSignerService.canonicalize(xml);
        expect(result, isNot(startsWith(' ')));
        expect(result, isNot(endsWith(' ')));
      });

      test('deve normalizar self-closing tags', () {
        const xml = '<root><empty   /></root>';
        final result = XmlSignerService.canonicalize(xml);
        expect(result, '<root><empty/></root>');
      });

      test('deve processar XML complexo com atributos', () {
        const xml = '<NFe xmlns="http://www.portalfiscal.inf.br/nfe"><infNFe Id="NFe123" versao="4.00"><ide><cUF>35</cUF></ide></infNFe></NFe>';
        final result = XmlSignerService.canonicalize(xml);
        expect(result, contains('infNFe'));
        expect(result, contains('Id="NFe123"'));
      });

      test('deve remover múltiplas declarações XML', () {
        const xml = '<?xml version="1.0"?><?xml-stylesheet type="text/xsl"?><root/>';
        final result = XmlSignerService.canonicalize(xml);
        expect(result, isNot(contains('<?xml')));
      });
    });

    group('signXml', () {
      test('deve lançar SignatureException quando infNFe não encontrado', () {
        const xmlSemInfNFe = '<NFe><outroElemento/></NFe>';
        expect(
          () => XmlSignerService.signXml(
            xml: xmlSemInfNFe,
            privateKeyDer: Uint8List(0),
            certificateBase64: 'cert==',
            referenceUri: '#NFe123',
          ),
          throwsA(isA<SignatureException>()),
        );
      });

      test('SignatureException deve conter mensagem descritiva', () {
        const xmlSemInfNFe = '<NFe><outroElemento/></NFe>';
        try {
          XmlSignerService.signXml(
            xml: xmlSemInfNFe,
            privateKeyDer: Uint8List(0),
            certificateBase64: 'cert==',
            referenceUri: '#NFe123',
          );
          fail('Deveria ter lançado SignatureException');
        } on SignatureException catch (e) {
          expect(e.message, contains('infNFe'));
        }
      });
    });

    group('Digest calculation', () {
      test('SHA-256 digest deve ser consistente para mesma entrada', () {
        const input = '<infNFe Id="NFe123"><ide><cUF>35</cUF></ide></infNFe>';
        final bytes1 = sha256.convert(utf8.encode(input)).bytes;
        final bytes2 = sha256.convert(utf8.encode(input)).bytes;
        expect(base64Encode(Uint8List.fromList(bytes1)),
            equals(base64Encode(Uint8List.fromList(bytes2))));
      });

      test('SHA-256 digest deve ser diferente para entradas distintas', () {
        const input1 = '<infNFe Id="NFe123"/>';
        const input2 = '<infNFe Id="NFe456"/>';
        final digest1 = sha256.convert(utf8.encode(input1)).toString();
        final digest2 = sha256.convert(utf8.encode(input2)).toString();
        expect(digest1, isNot(equals(digest2)));
      });
    });
  });

  group('SignatureException', () {
    test('deve carregar mensagem', () {
      final ex = SignatureException('teste');
      expect(ex.message, 'teste');
    });

    test('toString deve incluir mensagem', () {
      final ex = SignatureException('erro de assinatura');
      expect(ex.toString(), contains('erro de assinatura'));
    });
  });
}
