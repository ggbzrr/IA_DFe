import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:nfce_app/core/certificate/certificate_service.dart';

void main() {
  group('CertificateService', () {
    late CertificateService service;

    setUp(() {
      service = CertificateService();
    });

    group('Estado inicial', () {
      test('isLoaded deve ser false inicialmente', () {
        expect(service.isLoaded, isFalse);
      });

      test('cnpj deve ser null inicialmente', () {
        expect(service.cnpj, isNull);
      });

      test('razaoSocial deve ser null inicialmente', () {
        expect(service.razaoSocial, isNull);
      });

      test('validade deve ser null inicialmente', () {
        expect(service.validade, isNull);
      });

      test('certificateBytes deve ser null inicialmente', () {
        expect(service.certificateBytes, isNull);
      });

      test('privateKeyBytes deve ser null inicialmente', () {
        expect(service.privateKeyBytes, isNull);
      });

      test('getCertificateBase64 deve ser null inicialmente', () {
        expect(service.getCertificateBase64(), isNull);
      });
    });

    group('loadPfx - erros', () {
      test('deve lançar CertificateException para bytes vazios', () async {
        expect(
          () => service.loadPfx(Uint8List(0), '1234'),
          throwsA(isA<CertificateException>()),
        );
      });

      test('deve lançar CertificateException para bytes inválidos', () async {
        final invalidBytes = Uint8List.fromList([0x00, 0x01, 0x02, 0x03]);
        expect(
          () => service.loadPfx(invalidBytes, '1234'),
          throwsA(isA<CertificateException>()),
        );
      });

      test('deve lançar CertificateException com versão PFX inválida', () async {
        // PFX com versão 1 em vez de 3
        // SEQUENCE { INTEGER(1), ... }
        final badVersion = Uint8List.fromList([
          0x30, 0x06, // SEQUENCE
          0x02, 0x01, 0x01, // INTEGER = 1 (versão inválida)
          0x30, 0x01, 0x00, // outra SEQUENCE
        ]);
        expect(
          () => service.loadPfx(badVersion, '1234'),
          throwsA(isA<CertificateException>()),
        );
      });
    });
  });

  group('CertificateInfo', () {
    test('isValid retorna true para data futura', () {
      final info = CertificateInfo(
        cnpj: '05952365000130',
        razaoSocial: 'Empresa Teste',
        validade: DateTime.now().add(const Duration(days: 365)),
        serialNumber: 'SN123',
      );
      expect(info.isValid, isTrue);
    });

    test('isValid retorna false para data passada', () {
      final info = CertificateInfo(
        cnpj: '05952365000130',
        razaoSocial: 'Empresa Teste',
        validade: DateTime.now().subtract(const Duration(days: 1)),
        serialNumber: 'SN123',
      );
      expect(info.isValid, isFalse);
    });

    test('toString deve conter informações', () {
      final info = CertificateInfo(
        cnpj: '05952365000130',
        razaoSocial: 'Empresa Teste',
        validade: DateTime(2025, 12, 31),
        serialNumber: 'SN123',
      );
      final str = info.toString();
      expect(str, contains('05952365000130'));
      expect(str, contains('Empresa Teste'));
      expect(str, contains('SN123'));
    });
  });

  group('CertificateException', () {
    test('deve carregar mensagem', () {
      final ex = CertificateException('certificado inválido');
      expect(ex.message, 'certificado inválido');
    });

    test('toString deve incluir mensagem', () {
      final ex = CertificateException('erro de leitura');
      expect(ex.toString(), contains('erro de leitura'));
      expect(ex.toString(), contains('CertificateException'));
    });
  });
}
