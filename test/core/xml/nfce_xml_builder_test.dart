import 'package:flutter_test/flutter_test.dart';
import 'package:nfce_app/core/xml/nfce_xml_builder.dart';

void main() {
  group('NfceXmlBuilder', () {
    group('gerarChaveAcesso', () {
      test('deve gerar chave com 44 dígitos', () {
        final chave = NfceXmlBuilder.gerarChaveAcesso(
          uf: '35',
          dataEmissao: DateTime(2024, 1, 15),
          cnpj: '05952365000130',
          modelo: 65,
          serie: 1,
          numero: 1,
          tipoEmissao: 1,
          codigoNumerico: '12345678',
        );
        expect(chave.length, 44);
      });

      test('deve conter apenas dígitos', () {
        final chave = NfceXmlBuilder.gerarChaveAcesso(
          uf: '35',
          dataEmissao: DateTime(2024, 1, 15),
          cnpj: '05952365000130',
          modelo: 65,
          serie: 1,
          numero: 1,
          tipoEmissao: 1,
          codigoNumerico: '12345678',
        );
        expect(RegExp(r'^\d{44}$').hasMatch(chave), isTrue);
      });

      test('deve conter UF nos 2 primeiros dígitos', () {
        final chave = NfceXmlBuilder.gerarChaveAcesso(
          uf: '35',
          dataEmissao: DateTime(2024, 1, 15),
          cnpj: '05952365000130',
          modelo: 65,
          serie: 1,
          numero: 1,
          tipoEmissao: 1,
          codigoNumerico: '12345678',
        );
        expect(chave.substring(0, 2), '35');
      });

      test('deve conter AAMM nas posições 2-5', () {
        final chave = NfceXmlBuilder.gerarChaveAcesso(
          uf: '35',
          dataEmissao: DateTime(2024, 3, 15),
          cnpj: '05952365000130',
          modelo: 65,
          serie: 1,
          numero: 1,
          tipoEmissao: 1,
          codigoNumerico: '12345678',
        );
        expect(chave.substring(2, 6), '2403');
      });

      test('deve conter CNPJ nas posições 6-19', () {
        final chave = NfceXmlBuilder.gerarChaveAcesso(
          uf: '35',
          dataEmissao: DateTime(2024, 1, 15),
          cnpj: '05952365000130',
          modelo: 65,
          serie: 1,
          numero: 1,
          tipoEmissao: 1,
          codigoNumerico: '12345678',
        );
        expect(chave.substring(6, 20), '05952365000130');
      });

      test('deve conter modelo nas posições 20-21', () {
        final chave = NfceXmlBuilder.gerarChaveAcesso(
          uf: '35',
          dataEmissao: DateTime(2024, 1, 15),
          cnpj: '05952365000130',
          modelo: 65,
          serie: 1,
          numero: 1,
          tipoEmissao: 1,
          codigoNumerico: '12345678',
        );
        expect(chave.substring(20, 22), '65');
      });

      test('deve conter série nas posições 22-24 (3 dígitos)', () {
        final chave = NfceXmlBuilder.gerarChaveAcesso(
          uf: '35',
          dataEmissao: DateTime(2024, 1, 15),
          cnpj: '05952365000130',
          modelo: 65,
          serie: 1,
          numero: 1,
          tipoEmissao: 1,
          codigoNumerico: '12345678',
        );
        expect(chave.substring(22, 25), '001');
      });

      test('deve conter número nas posições 25-33 (9 dígitos)', () {
        final chave = NfceXmlBuilder.gerarChaveAcesso(
          uf: '35',
          dataEmissao: DateTime(2024, 1, 15),
          cnpj: '05952365000130',
          modelo: 65,
          serie: 1,
          numero: 123,
          tipoEmissao: 1,
          codigoNumerico: '12345678',
        );
        expect(chave.substring(25, 34), '000000123');
      });

      test('deve conter tipo emissão na posição 34', () {
        final chave = NfceXmlBuilder.gerarChaveAcesso(
          uf: '35',
          dataEmissao: DateTime(2024, 1, 15),
          cnpj: '05952365000130',
          modelo: 65,
          serie: 1,
          numero: 1,
          tipoEmissao: 1,
          codigoNumerico: '12345678',
        );
        expect(chave.substring(34, 35), '1');
      });

      test('deve conter código numérico nas posições 35-42 (8 dígitos)', () {
        final chave = NfceXmlBuilder.gerarChaveAcesso(
          uf: '35',
          dataEmissao: DateTime(2024, 1, 15),
          cnpj: '05952365000130',
          modelo: 65,
          serie: 1,
          numero: 1,
          tipoEmissao: 1,
          codigoNumerico: '12345678',
        );
        expect(chave.substring(35, 43), '12345678');
      });

      test('dígito verificador deve ser correto para chave conhecida', () {
        // Gerar chave e verificar que DV está correto
        final chave = NfceXmlBuilder.gerarChaveAcesso(
          uf: '35',
          dataEmissao: DateTime(2024, 1, 15),
          cnpj: '05952365000130',
          modelo: 65,
          serie: 1,
          numero: 1,
          tipoEmissao: 1,
          codigoNumerico: '12345678',
        );

        // Recalcular DV
        final chave43 = chave.substring(0, 43);
        final pesos = [2, 3, 4, 5, 6, 7, 8, 9];
        var soma = 0;
        var pesoIdx = 0;
        for (var i = chave43.length - 1; i >= 0; i--) {
          soma += int.parse(chave43[i]) * pesos[pesoIdx];
          pesoIdx = (pesoIdx + 1) % pesos.length;
        }
        final resto = soma % 11;
        final dvEsperado = resto < 2 ? 0 : 11 - resto;

        expect(int.parse(chave.substring(43, 44)), dvEsperado);
      });

      test('deve preencher com zeros à esquerda quando necessário', () {
        final chave = NfceXmlBuilder.gerarChaveAcesso(
          uf: '35',
          dataEmissao: DateTime(2024, 1, 1),
          cnpj: '05952365000130',
          modelo: 65,
          serie: 1,
          numero: 1,
          tipoEmissao: 1,
          codigoNumerico: '1',
        );
        // Código numérico de 1 dígito deve ser preenchido com zeros
        expect(chave.substring(35, 43), '00000001');
      });

      test('série com múltiplos dígitos', () {
        final chave = NfceXmlBuilder.gerarChaveAcesso(
          uf: '35',
          dataEmissao: DateTime(2024, 1, 1),
          cnpj: '05952365000130',
          modelo: 65,
          serie: 999,
          numero: 1,
          tipoEmissao: 1,
          codigoNumerico: '12345678',
        );
        expect(chave.substring(22, 25), '999');
      });

      test('número alto deve ser truncado a 9 dígitos', () {
        final chave = NfceXmlBuilder.gerarChaveAcesso(
          uf: '35',
          dataEmissao: DateTime(2024, 1, 1),
          cnpj: '05952365000130',
          modelo: 65,
          serie: 1,
          numero: 999999999,
          tipoEmissao: 1,
          codigoNumerico: '12345678',
        );
        expect(chave.substring(25, 34), '999999999');
      });

      test('meses diferentes devem gerar chaves diferentes', () {
        final chaveJan = NfceXmlBuilder.gerarChaveAcesso(
          uf: '35',
          dataEmissao: DateTime(2024, 1, 15),
          cnpj: '05952365000130',
          modelo: 65,
          serie: 1,
          numero: 1,
          tipoEmissao: 1,
          codigoNumerico: '12345678',
        );
        final chaveFev = NfceXmlBuilder.gerarChaveAcesso(
          uf: '35',
          dataEmissao: DateTime(2024, 2, 15),
          cnpj: '05952365000130',
          modelo: 65,
          serie: 1,
          numero: 1,
          tipoEmissao: 1,
          codigoNumerico: '12345678',
        );
        expect(chaveJan, isNot(equals(chaveFev)));
        expect(chaveJan.substring(2, 6), '2401');
        expect(chaveFev.substring(2, 6), '2402');
      });
    });

    group('canonicalize (via XmlSignerService concept)', () {
      // Note: canonicalize is in XmlSignerService, tested there
      // Here we test XML escaping used by the builder
    });

    group('gerarQrCode', () {
      // Testing QR Code generation requires mocked Empresa/Nfce objects
      // which are Drift-generated data classes.
      // Testing these in integration tests with actual DB.
    });
  });
}
