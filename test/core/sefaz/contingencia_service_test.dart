import 'package:flutter_test/flutter_test.dart';
import 'package:nfce_app/core/sefaz/contingencia_service.dart';

void main() {
  group('ContingenciaResult', () {
    test('allSuccess deve ser true quando todas foram transmitidas sem erros', () {
      final result = ContingenciaResult(
        totalPendentes: 3,
        transmitidas: 3,
        erros: [],
      );
      expect(result.allSuccess, isTrue);
    });

    test('allSuccess deve ser false quando há erros', () {
      final result = ContingenciaResult(
        totalPendentes: 3,
        transmitidas: 2,
        erros: ['NFCe 3: Erro de conexão'],
      );
      expect(result.allSuccess, isFalse);
    });

    test('allSuccess deve ser false quando transmitidas != totalPendentes', () {
      final result = ContingenciaResult(
        totalPendentes: 3,
        transmitidas: 2,
        erros: [],
      );
      expect(result.allSuccess, isFalse);
    });

    test('allSuccess deve ser true quando totalPendentes é 0', () {
      final result = ContingenciaResult(
        totalPendentes: 0,
        transmitidas: 0,
        erros: [],
      );
      expect(result.allSuccess, isTrue);
    });

    test('deve armazenar erros corretamente', () {
      final erros = ['Erro 1', 'Erro 2'];
      final result = ContingenciaResult(
        totalPendentes: 3,
        transmitidas: 1,
        erros: erros,
      );
      expect(result.erros.length, 2);
      expect(result.erros, contains('Erro 1'));
      expect(result.erros, contains('Erro 2'));
    });
  });
}
