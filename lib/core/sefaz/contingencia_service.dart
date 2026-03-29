import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';

import '../../data/database/app_database.dart';
import '../../data/database/tables/nfces.dart';
import '../sefaz/sefaz_client.dart';
import 'package:drift/drift.dart';

/// Serviço de contingência offline para NFCe.
/// 
/// Quando não há conexão com a SEFAZ, as notas são armazenadas localmente
/// com status [NfceStatus.contingencia] e transmitidas quando a conexão
/// é restabelecida.
class ContingenciaService {
  final AppDatabase _db;
  final Connectivity _connectivity;
  StreamSubscription? _connectivitySubscription;
  bool _isProcessing = false;

  ContingenciaService(this._db, [Connectivity? connectivity])
      : _connectivity = connectivity ?? Connectivity();

  /// Inicia o monitoramento de conectividade.
  void iniciarMonitoramento() {
    _connectivitySubscription = _connectivity.onConnectivityChanged.listen(
      (results) {
        final hasConnection = results.any((r) => r != ConnectivityResult.none);
        if (hasConnection) {
          transmitirPendentes();
        }
      },
    );
  }

  /// Para o monitoramento de conectividade.
  void pararMonitoramento() {
    _connectivitySubscription?.cancel();
    _connectivitySubscription = null;
  }

  /// Verifica se há conexão com a internet.
  Future<bool> temConexao() async {
    final results = await _connectivity.checkConnectivity();
    return results.any((r) => r != ConnectivityResult.none);
  }

  /// Tenta transmitir todas as notas em contingência.
  Future<ContingenciaResult> transmitirPendentes() async {
    if (_isProcessing) {
      return ContingenciaResult(
        totalPendentes: 0,
        transmitidas: 0,
        erros: ['Já está processando'],
      );
    }

    _isProcessing = true;
    try {
      final pendentes = await _db.getNfcesPorStatus(NfceStatus.contingencia);
      if (pendentes.isEmpty) {
        return ContingenciaResult(totalPendentes: 0, transmitidas: 0, erros: []);
      }

      final empresa = await _db.getEmpresaAtiva();
      if (empresa == null) {
        return ContingenciaResult(
          totalPendentes: pendentes.length,
          transmitidas: 0,
          erros: ['Nenhuma empresa ativa configurada'],
        );
      }

      final client = SefazClient(
        uf: empresa.uf,
        ambiente: empresa.ambiente,
        certificateBytes: empresa.certificadoBytes,
        certificatePassword: empresa.certificadoSenha,
      );

      var transmitidas = 0;
      final erros = <String>[];

      for (final nfce in pendentes) {
        if (nfce.xmlEnvio == null) {
          erros.add('NFCe ${nfce.numero}: XML de envio não encontrado');
          continue;
        }

        try {
          final response = await client.autorizarNfce(nfce.xmlEnvio!);

          if (response.success) {
            await _db.updateNfce(NfcesCompanion(
              id: Value(nfce.id),
              empresaId: Value(nfce.empresaId),
              numero: Value(nfce.numero),
              serie: Value(nfce.serie),
              chaveAcesso: Value(nfce.chaveAcesso ?? ''),
              protocolo: Value(response.protocolo ?? ''),
              status: const Value(NfceStatus.autorizada),
              xmlEnvio: Value(nfce.xmlEnvio),
              xmlRetorno: Value(response.xmlRetorno),
              dataEmissao: Value(nfce.dataEmissao),
              valorTotal: Value(nfce.valorTotal),
              valorProdutos: Value(nfce.valorProdutos),
              valorDesconto: Value(nfce.valorDesconto),
              valorIcms: Value(nfce.valorIcms),
              valorPis: Value(nfce.valorPis),
              valorCofins: Value(nfce.valorCofins),
              tipoEmissao: Value(nfce.tipoEmissao),
              ambiente: Value(nfce.ambiente),
              atualizadoEm: Value(DateTime.now()),
            ));
            transmitidas++;
          } else {
            erros.add('NFCe ${nfce.numero}: ${response.message}');
          }
        } catch (e) {
          erros.add('NFCe ${nfce.numero}: $e');
        }
      }

      return ContingenciaResult(
        totalPendentes: pendentes.length,
        transmitidas: transmitidas,
        erros: erros,
      );
    } finally {
      _isProcessing = false;
    }
  }

  /// Retorna a quantidade de notas em contingência.
  Future<int> contarPendentes() async {
    final pendentes = await _db.getNfcesPorStatus(NfceStatus.contingencia);
    return pendentes.length;
  }
}

/// Resultado da tentativa de transmissão de contingência.
class ContingenciaResult {
  final int totalPendentes;
  final int transmitidas;
  final List<String> erros;

  ContingenciaResult({
    required this.totalPendentes,
    required this.transmitidas,
    required this.erros,
  });

  bool get allSuccess => transmitidas == totalPendentes && erros.isEmpty;
}
