import 'package:flutter_test/flutter_test.dart';
import 'package:nfce_app/core/constants/sefaz_endpoints.dart';

void main() {
  group('SefazEndpoints', () {
    group('Constantes de ambiente', () {
      test('produção deve ser 1', () {
        expect(SefazEndpoints.ambienteProducao, 1);
      });

      test('homologação deve ser 2', () {
        expect(SefazEndpoints.ambienteHomologacao, 2);
      });
    });

    group('getUrl', () {
      test('deve retornar URL para SP produção NFeAutorizacao', () {
        final url = SefazEndpoints.getUrl('SP', 1, 'NFeAutorizacao');
        expect(url, isNotNull);
        expect(url, contains('nfe.fazenda.sp.gov.br'));
        expect(url, contains('nfeautorizacao'));
      });

      test('deve retornar URL para SP homologação NFeAutorizacao', () {
        final url = SefazEndpoints.getUrl('SP', 2, 'NFeAutorizacao');
        expect(url, isNotNull);
        expect(url, contains('homologacao'));
      });

      test('deve retornar URL para SVRS contingência produção', () {
        final url = SefazEndpoints.getUrl('SVRS', 1, 'NFeAutorizacao');
        expect(url, isNotNull);
        expect(url, contains('svrs.rs.gov.br'));
      });

      test('deve retornar URL para SVRS contingência homologação', () {
        final url = SefazEndpoints.getUrl('SVRS', 2, 'NFeAutorizacao');
        expect(url, isNotNull);
        expect(url, contains('homologacao'));
      });

      test('deve retornar null para UF não suportada', () {
        final url = SefazEndpoints.getUrl('XX', 1, 'NFeAutorizacao');
        expect(url, isNull);
      });

      test('deve retornar null para ambiente inválido', () {
        final url = SefazEndpoints.getUrl('SP', 99, 'NFeAutorizacao');
        expect(url, isNull);
      });

      test('deve retornar null para serviço inexistente', () {
        final url = SefazEndpoints.getUrl('SP', 1, 'ServicoInexistente');
        expect(url, isNull);
      });

      test('todos os serviços SP prod devem ter URLs HTTPS', () {
        final servicos = [
          'NFeAutorizacao', 'NFeRetAutorizacao', 'NFeConsultaProtocolo',
          'NFeInutilizacao', 'RecepcaoEvento', 'NFeStatusServico',
          'CadConsultaCadastro',
        ];
        for (final servico in servicos) {
          final url = SefazEndpoints.getUrl('SP', 1, servico);
          expect(url, isNotNull, reason: 'Serviço $servico sem URL');
          expect(url!.startsWith('https://'), isTrue,
              reason: 'Serviço $servico não é HTTPS');
        }
      });

      test('todos os serviços SP homolog devem ter URLs HTTPS', () {
        final servicos = [
          'NFeAutorizacao', 'NFeRetAutorizacao', 'NFeConsultaProtocolo',
          'NFeInutilizacao', 'RecepcaoEvento', 'NFeStatusServico',
          'CadConsultaCadastro',
        ];
        for (final servico in servicos) {
          final url = SefazEndpoints.getUrl('SP', 2, servico);
          expect(url, isNotNull, reason: 'Serviço $servico sem URL homolog');
          expect(url!.startsWith('https://'), isTrue);
        }
      });
    });

    group('getCodigoUf', () {
      test('SP deve retornar 35', () {
        expect(SefazEndpoints.getCodigoUf('SP'), 35);
      });

      test('RJ deve retornar 33', () {
        expect(SefazEndpoints.getCodigoUf('RJ'), 33);
      });

      test('MG deve retornar 31', () {
        expect(SefazEndpoints.getCodigoUf('MG'), 31);
      });

      test('deve ser case-insensitive', () {
        expect(SefazEndpoints.getCodigoUf('sp'), 35);
        expect(SefazEndpoints.getCodigoUf('Sp'), 35);
      });

      test('UF inválida deve retornar null', () {
        expect(SefazEndpoints.getCodigoUf('XX'), isNull);
        expect(SefazEndpoints.getCodigoUf(''), isNull);
      });

      test('deve ter 27 UFs', () {
        expect(SefazEndpoints.ufCodigos.length, 27);
      });

      test('todos os códigos devem estar entre 11 e 53', () {
        for (final entry in SefazEndpoints.ufCodigos.entries) {
          expect(entry.value, inInclusiveRange(11, 53),
              reason: '${entry.key} com código ${entry.value} fora do range');
        }
      });

      test('não deve ter códigos duplicados', () {
        final codigos = SefazEndpoints.ufCodigos.values.toList();
        expect(codigos.toSet().length, codigos.length,
            reason: 'Existem códigos UF duplicados');
      });

      test('deve conter todas as UFs brasileiras', () {
        final ufs = [
          'AC', 'AL', 'AM', 'AP', 'BA', 'CE', 'DF', 'ES', 'GO',
          'MA', 'MG', 'MS', 'MT', 'PA', 'PB', 'PE', 'PI', 'PR',
          'RJ', 'RN', 'RO', 'RR', 'RS', 'SC', 'SE', 'SP', 'TO',
        ];
        for (final uf in ufs) {
          expect(SefazEndpoints.ufCodigos.containsKey(uf), isTrue,
              reason: 'UF $uf não encontrada');
        }
      });

      test('códigos IBGE devem estar corretos para UFs conhecidas', () {
        // Verificar alguns códigos IBGE conhecidos
        expect(SefazEndpoints.getCodigoUf('AC'), 12);
        expect(SefazEndpoints.getCodigoUf('AL'), 27);
        expect(SefazEndpoints.getCodigoUf('AM'), 13);
        expect(SefazEndpoints.getCodigoUf('BA'), 29);
        expect(SefazEndpoints.getCodigoUf('CE'), 23);
        expect(SefazEndpoints.getCodigoUf('DF'), 53);
        expect(SefazEndpoints.getCodigoUf('ES'), 32);
        expect(SefazEndpoints.getCodigoUf('GO'), 52);
        expect(SefazEndpoints.getCodigoUf('PA'), 15);
        expect(SefazEndpoints.getCodigoUf('PR'), 41);
        expect(SefazEndpoints.getCodigoUf('RS'), 43);
        expect(SefazEndpoints.getCodigoUf('SC'), 42);
      });
    });

    group('Endpoints map structure', () {
      test('SP deve ter endpoints para produção e homologação', () {
        expect(SefazEndpoints.endpoints.containsKey('SP'), isTrue);
        expect(SefazEndpoints.endpoints['SP']!.containsKey(1), isTrue);
        expect(SefazEndpoints.endpoints['SP']!.containsKey(2), isTrue);
      });

      test('SVRS deve ter endpoints para produção e homologação', () {
        expect(SefazEndpoints.endpoints.containsKey('SVRS'), isTrue);
        expect(SefazEndpoints.endpoints['SVRS']!.containsKey(1), isTrue);
        expect(SefazEndpoints.endpoints['SVRS']!.containsKey(2), isTrue);
      });
    });
  });
}
