import 'dart:developer' as developer;
import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'package:intl/intl.dart';

class BillPayLogger {
  static const String _logTag = 'BILLPAY_DATA_PURCHASE';
  static File? _logFile;
  
  static Future<void> _initLogFile() async {
    if (_logFile == null) {
      try {
        final directory = await getApplicationDocumentsDirectory();
        final logDir = Directory('${directory.path}/logs');
        if (!await logDir.exists()) {
          await logDir.create(recursive: true);
        }
        
        final dateStr = DateFormat('yyyy-MM-dd').format(DateTime.now());
        _logFile = File('${logDir.path}/billpay_$dateStr.log');
      } catch (e) {
        developer.log('Failed to initialize log file: $e', name: _logTag);
      }
    }
  }

  static Future<void> _writeToFile(String message) async {
    try {
      await _initLogFile();
      if (_logFile != null) {
        final timestamp = DateFormat('yyyy-MM-dd HH:mm:ss.SSS').format(DateTime.now());
        await _logFile!.writeAsString('[$timestamp] $message\n', mode: FileMode.append);
      }
    } catch (e) {
      developer.log('Failed to write to log file: $e', name: _logTag);
    }
  }

  static void logInfo(String message, {Map<String, dynamic>? data}) {
    final logMessage = data != null ? '$message - Data: $data' : message;
    developer.log(logMessage, name: _logTag, level: 800);
    _writeToFile('INFO: $logMessage');
  }

  static void logError(String message, {dynamic error, StackTrace? stackTrace, Map<String, dynamic>? data}) {
    final errorInfo = error != null ? ' - Error: $error' : '';
    final dataInfo = data != null ? ' - Data: $data' : '';
    final logMessage = '$message$errorInfo$dataInfo';
    
    developer.log(logMessage, name: _logTag, level: 1000, error: error, stackTrace: stackTrace);
    _writeToFile('ERROR: $logMessage${stackTrace != null ? '\nStackTrace: $stackTrace' : ''}');
  }

  static void logWarning(String message, {Map<String, dynamic>? data}) {
    final logMessage = data != null ? '$message - Data: $data' : message;
    developer.log(logMessage, name: _logTag, level: 900);
    _writeToFile('WARNING: $logMessage');
  }

  static void logDebug(String message, {Map<String, dynamic>? data}) {
    final logMessage = data != null ? '$message - Data: $data' : message;
    developer.log(logMessage, name: _logTag, level: 700);
    _writeToFile('DEBUG: $logMessage');
  }

  // Specific logging methods for data purchase flow
  static void logNetworkRequest(String endpoint, Map<String, dynamic> requestData) {
    logInfo('API Request to $endpoint', data: {
      'endpoint': endpoint,
      'request_data': requestData,
      'timestamp': DateTime.now().toIso8601String(),
    });
  }

  static void logNetworkResponse(String endpoint, int statusCode, dynamic responseData) {
    logInfo('API Response from $endpoint', data: {
      'endpoint': endpoint,
      'status_code': statusCode,
      'response_data': responseData,
      'timestamp': DateTime.now().toIso8601String(),
    });
  }

  static void logUserAction(String action, {Map<String, dynamic>? context}) {
    logInfo('User Action: $action', data: {
      'action': action,
      'context': context,
      'timestamp': DateTime.now().toIso8601String(),
    });
  }

  static void logDataPurchaseStep(String step, {Map<String, dynamic>? stepData}) {
    logInfo('Data Purchase Step: $step', data: {
      'step': step,
      'step_data': stepData,
      'timestamp': DateTime.now().toIso8601String(),
    });
  }

  static void logValidationError(String field, String error, {dynamic value}) {
    logWarning('Validation Error in $field: $error', data: {
      'field': field,
      'error': error,
      'value': value,
      'timestamp': DateTime.now().toIso8601String(),
    });
  }

  static Future<String> getLogFilePath() async {
    await _initLogFile();
    return _logFile?.path ?? 'Log file not available';
  }

  static Future<String> getRecentLogs({int lines = 100}) async {
    try {
      await _initLogFile();
      if (_logFile != null && await _logFile!.exists()) {
        final content = await _logFile!.readAsString();
        final logLines = content.split('\n');
        final recentLines = logLines.length > lines 
            ? logLines.sublist(logLines.length - lines)
            : logLines;
        return recentLines.join('\n');
      }
    } catch (e) {
      logError('Failed to read recent logs', error: e);
    }
    return 'No logs available';
  }
}