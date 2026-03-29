import 'dart:io';
import 'package:path_provider/path_provider.dart';

/// Serviço de log simples para debug
class LogService {
  static File? _logFile;
  static bool _initialized = false;

  static Future<void> init() async {
    if (_initialized) return;
    
    try {
      final dir = await getApplicationDocumentsDirectory();
      _logFile = File('${dir.path}/nfce_app_debug.log');
      
      // Limpar log anterior
      if (await _logFile!.exists()) {
        await _logFile!.writeAsString('');
      }
      
      _initialized = true;
      await log('LogService', 'Inicializado em ${DateTime.now()}');
    } catch (e) {
      print('Erro ao inicializar LogService: $e');
    }
  }

  static Future<void> log(String tag, String message) async {
    final timestamp = DateTime.now().toIso8601String();
    final logLine = '[$timestamp] [$tag] $message\n';
    
    // Print no console (debug)
    print(logLine.trim());
    
    // Salvar em arquivo
    try {
      if (_logFile != null) {
        await _logFile!.writeAsString(logLine, mode: FileMode.append);
      }
    } catch (_) {}
  }

  static Future<void> error(String tag, String message, [Object? error]) async {
    await log(tag, 'ERROR: $message${error != null ? ' | $error' : ''}');
  }

  static String? get logFilePath => _logFile?.path;
}
