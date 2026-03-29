import 'package:flutter_test/flutter_test.dart';
import 'package:nfce_app/core/constants/fiscal_constants.dart';

void main() {
  group('FiscalConstants', () {
    group('Modelos', () {
      test('modelo NFCe deve ser 65', () {
        expect(FiscalConstants.modeloNFCe, 65);
      });

      test('modelo NFe deve ser 55', () {
        expect(FiscalConstants.modeloNFe, 55);
      });
    });

    group('Versão Layout', () {
      test('versão layout deve ser 4.00', () {
        expect(FiscalConstants.versaoLayout, '4.00');
      });
    });

    group('Tipos de Emissão', () {
      test('emissão normal deve ser 1', () {
        expect(FiscalConstants.tpEmisNormal, 1);
      });

      test('contingência SVC-AN deve ser 6', () {
        expect(FiscalConstants.tpEmisContingenciaSVCAN, 6);
      });

      test('contingência SVC-RS deve ser 7', () {
        expect(FiscalConstants.tpEmisContingenciaSVCRS, 7);
      });

      test('contingência offline deve ser 9', () {
        expect(FiscalConstants.tpEmisContingenciaOffline, 9);
      });
    });

    group('Ambientes', () {
      test('produção deve ser 1', () {
        expect(FiscalConstants.tpAmbProducao, 1);
      });

      test('homologação deve ser 2', () {
        expect(FiscalConstants.tpAmbHomologacao, 2);
      });
    });

    group('Finalidade NFe', () {
      test('normal deve ser 1', () {
        expect(FiscalConstants.finNFeNormal, 1);
      });

      test('complementar deve ser 2', () {
        expect(FiscalConstants.finNFeComplementar, 2);
      });

      test('ajuste deve ser 3', () {
        expect(FiscalConstants.finNFeAjuste, 3);
      });

      test('devolução deve ser 4', () {
        expect(FiscalConstants.finNFeDevolucao, 4);
      });
    });

    group('Indicador Presença', () {
      test('presencial deve ser 1', () {
        expect(FiscalConstants.indPresPresencial, 1);
      });

      test('internet deve ser 2', () {
        expect(FiscalConstants.indPresInternet, 2);
      });
    });

    group('Tipo Operação', () {
      test('entrada deve ser 0', () {
        expect(FiscalConstants.tpNFEntrada, 0);
      });

      test('saída deve ser 1', () {
        expect(FiscalConstants.tpNFSaida, 1);
      });
    });

    group('CRT', () {
      test('simples nacional deve ser 1', () {
        expect(FiscalConstants.crtSimplesNacional, 1);
      });

      test('simples nacional excesso deve ser 2', () {
        expect(FiscalConstants.crtSimplesNacExcesso, 2);
      });

      test('regime normal deve ser 3', () {
        expect(FiscalConstants.crtRegimeNormal, 3);
      });
    });

    group('Formas de Pagamento', () {
      test('deve conter dinheiro (01)', () {
        expect(FiscalConstants.formasPagamento['01'], 'Dinheiro');
      });

      test('deve conter PIX (17)', () {
        expect(FiscalConstants.formasPagamento['17'], 'PIX');
      });

      test('deve conter cartão crédito (03)', () {
        expect(FiscalConstants.formasPagamento['03'], 'Cartão de Crédito');
      });

      test('deve conter cartão débito (04)', () {
        expect(FiscalConstants.formasPagamento['04'], 'Cartão de Débito');
      });

      test('deve ter pelo menos 17 formas de pagamento', () {
        expect(FiscalConstants.formasPagamento.length, greaterThanOrEqualTo(17));
      });

      test('todas as chaves devem ser strings numéricas de 2 dígitos', () {
        for (final key in FiscalConstants.formasPagamento.keys) {
          expect(key.length, 2, reason: 'Chave "$key" não tem 2 dígitos');
          expect(int.tryParse(key), isNotNull, reason: 'Chave "$key" não é numérica');
        }
      });
    });

    group('Origens', () {
      test('deve ter 9 origens (0 a 8)', () {
        expect(FiscalConstants.origens.length, 9);
      });

      test('origem 0 deve ser Nacional', () {
        expect(FiscalConstants.origens[0], 'Nacional');
      });

      test('todas as chaves devem ser de 0 a 8', () {
        for (final key in FiscalConstants.origens.keys) {
          expect(key, inInclusiveRange(0, 8));
        }
      });
    });

    group('CST ICMS', () {
      test('deve conter CSTs padrão', () {
        expect(FiscalConstants.cstIcms.containsKey('00'), isTrue);
        expect(FiscalConstants.cstIcms.containsKey('40'), isTrue);
        expect(FiscalConstants.cstIcms.containsKey('60'), isTrue);
        expect(FiscalConstants.cstIcms.containsKey('90'), isTrue);
      });

      test('deve ter pelo menos 11 CSTs', () {
        expect(FiscalConstants.cstIcms.length, greaterThanOrEqualTo(11));
      });
    });

    group('CSOSN', () {
      test('deve conter CSOSNs padrão do Simples Nacional', () {
        expect(FiscalConstants.csosn.containsKey('102'), isTrue);
        expect(FiscalConstants.csosn.containsKey('500'), isTrue);
        expect(FiscalConstants.csosn.containsKey('900'), isTrue);
      });

      test('deve ter 10 CSOSNs', () {
        expect(FiscalConstants.csosn.length, 10);
      });
    });

    group('CST PIS/COFINS', () {
      test('deve conter CSTs padrão PIS/COFINS', () {
        expect(FiscalConstants.cstPisCofins.containsKey('01'), isTrue);
        expect(FiscalConstants.cstPisCofins.containsKey('04'), isTrue);
        expect(FiscalConstants.cstPisCofins.containsKey('07'), isTrue);
        expect(FiscalConstants.cstPisCofins.containsKey('99'), isTrue);
      });
    });

    group('Unidades de Medida', () {
      test('deve conter unidades básicas', () {
        expect(FiscalConstants.unidadesMedida, contains('UN'));
        expect(FiscalConstants.unidadesMedida, contains('KG'));
        expect(FiscalConstants.unidadesMedida, contains('LT'));
        expect(FiscalConstants.unidadesMedida, contains('MT'));
      });

      test('deve ter 16 unidades', () {
        expect(FiscalConstants.unidadesMedida.length, 16);
      });
    });
  });
}
