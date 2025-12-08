import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:logger/logger.dart';

class LogsService {
  static final LogsService _instance = LogsService._internal();
  factory LogsService() => _instance;
  LogsService._internal();

  final _logger = Logger(
    printer: PrettyPrinter(
      methodCount: 0,
      errorMethodCount: 3,
      lineLength: 120,
      colors: true,
      printEmojis: true,
    ),
    filter: DevelopmentFilter(),
    output: ConsoleOutput(),
  );

  void logRequest(
    String url,
    String method,
    Map<String, String> headers,
    dynamic body,
  ) {
    final requestLog = StringBuffer();
    requestLog.writeln('\n🚀 REQUEST DETAILS');
    requestLog.writeln('━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━');
    requestLog.writeln('🌐 URL: $url');
    requestLog.writeln('📤 METHOD: $method');
    requestLog.writeln(
      '📋 HEADERS:\n${const JsonEncoder.withIndent('  ').convert(headers)}',
    );

    if (body != null) {
      String bodyStr;
      if (body is String) {
        bodyStr = body;
      } else if (body is FormData) {
        final formDataInfo = StringBuffer();
        formDataInfo.writeln('FormData {');
        formDataInfo.writeln('  Fields:');
        for (var field in body.fields) {
          formDataInfo.writeln('    ${field.key}: ${field.value}');
        }
        formDataInfo.writeln('  Files:');
        for (var file in body.files) {
          formDataInfo.writeln(
            '    ${file.key}: ${file.value.filename} (${_formatBytes(file.value.length)})',
          );
        }
        formDataInfo.writeln('}');
        bodyStr = formDataInfo.toString();
      } else if (body is Map) {
        // Handle Maps that might contain File objects
        final Map<String, dynamic> safeBody = {};
        body.forEach((key, value) {
          if (value is File) {
            safeBody[key] =
                'File(${value.path}) - ${_formatBytes(value.lengthSync())}';
          } else if (value is List) {
            safeBody[key] = value
                .map(
                  (item) => item is File
                      ? 'File(${item.path}) - ${_formatBytes(item.lengthSync())}'
                      : item,
                )
                .toList();
          } else {
            safeBody[key] = value;
          }
        });
        bodyStr = const JsonEncoder.withIndent('  ').convert(safeBody);
      } else {
        bodyStr = body.toString();
      }
      requestLog.writeln('📦 BODY:\n$bodyStr');
    }

    requestLog.writeln('━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━');
    _logger.i(requestLog.toString());
  }

  void logResponse(Response response) {
    final responseLog = StringBuffer();
    responseLog.writeln('\n📨 RESPONSE DETAILS');
    responseLog.writeln('━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━');
    responseLog.writeln('📊 STATUS: ${response.statusCode}');
    responseLog.writeln('🌐 URL: ${response.requestOptions.uri}');
    responseLog.writeln('⏱️  METHOD: ${response.requestOptions.method}');

    if (response.headers.map.isNotEmpty) {
      final headersMap = response.headers.map.map(
        (key, value) => MapEntry(key, value.join(', ')),
      );
      responseLog.writeln(
        '📋 HEADERS:\n${const JsonEncoder.withIndent('  ').convert(headersMap)}',
      );
    }

    if (response.data != null) {
      try {
        String prettyData;
        if (response.data is String) {
          final dynamic decodedBody = json.decode(response.data);
          prettyData = const JsonEncoder.withIndent('  ').convert(decodedBody);
        } else {
          prettyData = const JsonEncoder.withIndent(
            '  ',
          ).convert(response.data);
        }
        responseLog.writeln('📦 BODY:\n$prettyData');
      } catch (e) {
        responseLog.writeln('📦 BODY: ${response.data}');
      }
    }

    final icon = response.statusCode! >= 200 && response.statusCode! < 300
        ? '✅'
        : '❌';
    responseLog.writeln('━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━');
    _logger.i('$icon ${responseLog.toString()}');
  }

  void logProgress(int sent, int total, bool isUpload) {
    final percentage = (sent / total * 100).toStringAsFixed(1);
    final progressBar = _createProgressBar(sent, total);
    final type = isUpload ? '📤 Upload' : '📥 Download';
    final sizeInfo = '${_formatBytes(sent)} / ${_formatBytes(total)}';

    _logger.i('$type Progress: $progressBar $percentage% ($sizeInfo)');
  }

  String _createProgressBar(int current, int total) {
    const barLength = 20;
    final progress = (current / total * barLength).round();
    final filled = '█' * progress;
    final empty = '░' * (barLength - progress);
    return '[$filled$empty]';
  }

  String _formatBytes(int bytes) {
    if (bytes < 1024) return '$bytes B';
    if (bytes < 1024 * 1024) {
      return '${(bytes / 1024).toStringAsFixed(2)} KB';
    }
    if (bytes < 1024 * 1024 * 1024) {
      return '${(bytes / (1024 * 1024)).toStringAsFixed(2)} MB';
    }
    return '${(bytes / (1024 * 1024 * 1024)).toStringAsFixed(2)} GB';
  }

  void logCache(String action, String endpoint) {
    switch (action.toLowerCase()) {
      case 'hit':
        _logger.i('📦 Cache Hit: $endpoint');
        break;
      case 'miss':
        _logger.i('🔍 Cache Miss: $endpoint');
        break;
      case 'store':
        _logger.i('💾 Cache Stored: $endpoint');
        break;
      case 'clear':
        _logger.i('🧹 Cache Cleared');
        break;
      default:
        _logger.i('🔄 Cache Operation ($action): $endpoint');
    }
  }

  void logWarning(String message) {
    _logger.w('⚠️ WARNING: $message');
  }

  void logError(String message, [dynamic error, StackTrace? stackTrace]) {
    final errorLog = StringBuffer();
    errorLog.writeln('\n❌ ERROR OCCURRED');
    errorLog.writeln('━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━');
    errorLog.writeln('💥 Message: $message');
    if (error != null) {
      if (error is DioException) {
        errorLog.writeln('🔥 Type: ${error.type}');
        errorLog.writeln('🌐 URL: ${error.requestOptions.uri}');
        errorLog.writeln('📤 Method: ${error.requestOptions.method}');
        if (error.response != null) {
          errorLog.writeln('📊 Status: ${error.response?.statusCode}');
          errorLog.writeln('📦 Response: ${error.response?.data}');
        }
        // Log the underlying error first (e.g., HandshakeException, SocketException)
        // This contains the actual error details for SSL/network issues
        errorLog.writeln('🔴 Underlying Error: ${error.error ?? 'none'}');
        errorLog.writeln('💬 Message: ${error.message ?? 'none'}');
      } else {
        errorLog.writeln('📝 Details: $error');
      }
    }
    errorLog.writeln('━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━');
    _logger.e(errorLog.toString(), error: error, stackTrace: stackTrace);
  }

  void logInfo(String message) {
    _logger.i('ℹ️  INFO: $message');
  }

  void logDebug(String message) {
    _logger.d('🔍 DEBUG: $message');
  }

  void logVerbose(String message) {
    _logger.t('📢 VERBOSE: $message');
  }

  void logSuccess(String message) {
    _logger.i('✅ SUCCESS: $message');
  }
}
