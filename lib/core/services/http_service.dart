import 'dart:convert';
import 'dart:io';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart' as dio;
import 'package:flutter/material.dart';
import 'package:campaign_manager/core/constants/app_preferences.dart';
import 'package:campaign_manager/core/constants/constants.dart';

import 'logs_service.dart';

enum HttpMethod { get, post, put, delete, patch, multipart }

class HttpService {
  final String _baseUrl;
  final LogsService _logger = LogsService();
  final Connectivity _connectivity = Connectivity();
  late final dio.Dio _dio;

  HttpService({String? baseUrl}) : _baseUrl = baseUrl ?? kCampaignManagerUrl {
    _dio = dio.Dio(
      dio.BaseOptions(
        baseUrl: _baseUrl,
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 30),
        sendTimeout: const Duration(seconds: 30),
        validateStatus: (status) => true, // Handle all status codes manually
      ),
    );

    // Add interceptors for logging
    _dio.interceptors.add(
      dio.InterceptorsWrapper(
        onRequest: (options, handler) {
          _logger.logRequest(
            options.uri.toString(),
            options.method,
            options.headers.map((k, v) => MapEntry(k, v.toString())),
            options.data,
          );
          return handler.next(options);
        },
        onResponse: (response, handler) {
          _logger.logResponse(response);
          return handler.next(response);
        },
        onError: (error, handler) {
          _logger.logError('Request Error', error);
          return handler.next(error);
        },
      ),
    );
  }

  Future<Map<String, String>> _getHeaders() async {
    final accessToken = await AppPreferences.getAccessToken();
    return {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      if (accessToken != null) 'Authorization': 'Bearer $accessToken',
    };
  }

  Future<bool> _checkInternetConnection() async {
    final connectivityResult = await _connectivity.checkConnectivity();
    return connectivityResult != ConnectivityResult.none;
  }

  Future<Response> request(
    String endpoint, {
    HttpMethod method = HttpMethod.get,
    dynamic payload,
    Map<String, String>? headers,
    BuildContext? context,
    String multipartMethod = 'POST',
    dio.ProgressCallback? onSendProgress,
    dio.ProgressCallback? onReceiveProgress,
  }) async {
    // Check for internet connectivity
    final hasInternet = await _checkInternetConnection();
    if (!hasInternet) {
      _logger.logError('No internet connection');
      throw HttpException(
        message:
            'No internet connection. Please check your network settings and try again.',
        statusCode: 0,
        response: 'No internet connection',
        success: false,
      );
    }

    final requestHeaders = headers ?? await _getHeaders();

    try {
      final response = await _performRequest(
        endpoint,
        method,
        headers: requestHeaders,
        body: payload,
        multipartMethod: multipartMethod,
        onSendProgress: onSendProgress,
        onReceiveProgress: onReceiveProgress,
      );

      if (response.statusCode! >= 200 && response.statusCode! < 300) {
        return Response(
          body: response.data is String
              ? response.data
              : json.encode(response.data),
          statusCode: response.statusCode!,
          headers: response.headers.map.map(
            (key, value) => MapEntry(key, value.join(', ')),
          ),
          success: true,
        );
      } else {
        final responseData = response.data;
        // Try multiple possible message fields from API response
        String errorMessage = 'Something went wrong';
        if (responseData is Map) {
          errorMessage =
              responseData['message'] ??
              responseData['error'] ??
              responseData['msg'] ??
              responseData['detail'] ??
              'Something went wrong';
        } else if (responseData is String) {
          errorMessage = responseData;
        }

        throw HttpException(
          message: errorMessage,
          statusCode: response.statusCode!,
          response: response.data,
          success: false,
        );
      }
    } on dio.DioException catch (e) {
      if (e.type == dio.DioExceptionType.connectionTimeout ||
          e.type == dio.DioExceptionType.receiveTimeout ||
          e.type == dio.DioExceptionType.sendTimeout) {
        _logger.logError('Timeout error', e);
        throw HttpException(
          message: 'Request timeout. Please try again.',
          statusCode: 408,
          response: e.message,
          success: false,
        );
      } else if (e.type == dio.DioExceptionType.connectionError) {
        _logger.logError('Connection error', e);
        throw HttpException(
          message:
              'Network error occurred. Please check your connection and try again.',
          statusCode: 0,
          response: e.message,
          success: false,
        );
      } else if (e.response != null) {
        final responseData = e.response?.data;
        // Try multiple possible message fields from API response
        String errorMessage = 'Something went wrong';
        if (responseData is Map) {
          errorMessage =
              responseData['message'] ??
              responseData['error'] ??
              responseData['msg'] ??
              responseData['detail'] ??
              'Something went wrong';
        } else if (responseData is String) {
          errorMessage = responseData;
        }

        throw HttpException(
          message: errorMessage,
          statusCode: e.response?.statusCode ?? 500,
          response: e.response?.data,
          success: false,
        );
      } else {
        _logger.logError('Request failed', e);
        // Extract error message from DioException
        // Check e.error first (contains underlying errors like HandshakeException, SocketException)
        // Then fall back to e.message
        String errorMessage = 'An unexpected error occurred';
        if (e.error != null) {
          errorMessage = e.error.toString();
        } else if (e.message != null && e.message!.isNotEmpty) {
          errorMessage = e.message!;
        }

        throw HttpException(
          message: errorMessage,
          statusCode: 500,
          response: e.error?.toString() ?? e.message,
          success: false,
        );
      }
    } on HttpException {
      // Re-throw HttpException as-is to preserve the error message
      rethrow;
    } catch (e) {
      _logger.logError('Unexpected error', e);
      throw HttpException(
        message: e.toString().replaceAll('Exception: ', ''),
        statusCode: 500,
        response: e.toString(),
        success: false,
      );
    }
  }

  Future<dio.Response> _performRequest(
    String endpoint,
    HttpMethod method, {
    Map<String, String>? headers,
    dynamic body,
    String multipartMethod = 'POST',
    dio.ProgressCallback? onSendProgress,
    dio.ProgressCallback? onReceiveProgress,
  }) async {
    final options = dio.Options(
      headers: headers,
      method: method == HttpMethod.multipart
          ? multipartMethod.toUpperCase()
          : method.toString().split('.').last.toUpperCase(),
    );

    switch (method) {
      case HttpMethod.get:
        return await _dio.get(
          endpoint,
          options: options,
          onReceiveProgress: onReceiveProgress,
        );
      case HttpMethod.post:
        return await _dio.post(
          endpoint,
          data: body,
          options: options,
          onSendProgress: onSendProgress,
          onReceiveProgress: onReceiveProgress,
        );
      case HttpMethod.put:
        return await _dio.put(
          endpoint,
          data: body,
          options: options,
          onSendProgress: onSendProgress,
          onReceiveProgress: onReceiveProgress,
        );
      case HttpMethod.delete:
        return await _dio.delete(endpoint, options: options);
      case HttpMethod.patch:
        return await _dio.patch(
          endpoint,
          data: body,
          options: options,
          onSendProgress: onSendProgress,
          onReceiveProgress: onReceiveProgress,
        );
      case HttpMethod.multipart:
        return await _multipartRequest(
          endpoint,
          headers ?? {},
          body ?? {},
          multipartMethod,
          onSendProgress: onSendProgress,
          onReceiveProgress: onReceiveProgress,
        );
    }
  }

  Future<dio.Response> _multipartRequest(
    String endpoint,
    Map<String, String> headers,
    Map<String, dynamic> fields,
    String method, {
    dio.ProgressCallback? onSendProgress,
    dio.ProgressCallback? onReceiveProgress,
  }) async {
    final formData = dio.FormData();

    // Process fields
    for (var entry in fields.entries) {
      final key = entry.key;
      final value = entry.value;

      if (value != null) {
        if (value is File) {
          // Handle single File
          formData.files.add(
            MapEntry(
              key,
              await dio.MultipartFile.fromFile(
                value.path,
                filename: value.path.split(Platform.pathSeparator).last,
              ),
            ),
          );
        } else if (value is List<File>) {
          // Handle List<File>
          for (var file in value) {
            formData.files.add(
              MapEntry(
                key,
                await dio.MultipartFile.fromFile(
                  file.path,
                  filename: file.path.split(Platform.pathSeparator).last,
                ),
              ),
            );
          }
        } else if (value is String && _isFilePath(value)) {
          // Handle file path as string
          formData.files.add(
            MapEntry(
              key,
              await dio.MultipartFile.fromFile(
                value,
                filename: value.split(Platform.pathSeparator).last,
              ),
            ),
          );
        } else {
          // Handle regular fields
          formData.fields.add(MapEntry(key, value.toString()));
        }
      }
    }

    final options = dio.Options(
      headers: headers..remove('Content-Type'),
      method: method.toUpperCase(),
    );

    return await _dio.request(
      endpoint,
      data: formData,
      options: options,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );
  }

  // Helper method to check if a string is likely a file path
  bool _isFilePath(String value) {
    return value.contains(Platform.pathSeparator) &&
        (value.endsWith('.jpg') ||
            value.endsWith('.jpeg') ||
            value.endsWith('.png') ||
            value.endsWith('.gif') ||
            value.endsWith('.pdf') ||
            value.endsWith('.doc') ||
            value.endsWith('.docx') ||
            File(value).existsSync());
  }
}

class Response {
  final String body;
  final int statusCode;
  final Map<String, String> headers;
  final bool success;

  Response({
    required this.body,
    required this.statusCode,
    required this.headers,
    this.success = false,
  });

  dynamic get data => json.decode(body);

  String get message {
    try {
      final decodedData = data;
      if (decodedData is Map) {
        return decodedData['message'] ??
            decodedData['error'] ??
            decodedData['msg'] ??
            decodedData['detail'] ??
            'Something went wrong';
      }
      return 'Something went wrong';
    } catch (e) {
      return 'Something went wrong';
    }
  }
}

class HttpException implements Exception {
  final String message;
  final int statusCode;
  final dynamic response;
  final bool? success;

  HttpException({
    required this.message,
    required this.statusCode,
    required this.response,
    this.success = false,
  });

  @override
  String toString() => message;
}
