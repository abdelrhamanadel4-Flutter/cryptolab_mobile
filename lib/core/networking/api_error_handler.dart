import 'dart:io';

import 'package:dio/dio.dart';

import 'api_error_model.dart';

/// Converts transport and FastAPI errors into a single UI-facing model.
class ApiErrorHandler {
  ApiErrorHandler._();

  static ApiErrorModel handle(dynamic error) {
    if (error is ApiErrorModel) return error;
    if (error is DioException) return _fromDio(error);
    if (error is SocketException) {
      return const ApiErrorModel(
        code: 'no_internet',
        message: 'No internet connection',
      );
    }
    return ApiErrorModel(
      code: 'unknown',
      message: error?.toString() ?? 'Unexpected error',
    );
  }

  static ApiErrorModel _fromDio(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.transformTimeout:
        return const ApiErrorModel(
          code: 'timeout',
          message: 'The request timed out',
        );
      case DioExceptionType.connectionError:
        return ApiErrorModel(
          code: 'connection',
          message: _connectionMessage(error),
        );
      case DioExceptionType.badCertificate:
        return const ApiErrorModel(
          code: 'connection',
          message: 'The server certificate could not be verified',
        );
      case DioExceptionType.cancel:
        return const ApiErrorModel(
          code: 'cancelled',
          message: 'The request was cancelled',
        );
      case DioExceptionType.badResponse:
        return _fromResponse(error.response);
      case DioExceptionType.unknown:
        return ApiErrorModel(
          code: 'unknown',
          message: error.message ?? 'Unexpected network error',
        );
    }
  }

  static String _connectionMessage(DioException error) {
    final raw = error.message?.toLowerCase() ?? '';
    if (raw.contains('network is unreachable') ||
        raw.contains('failed host lookup') ||
        raw.contains('no address associated')) {
      return 'No internet connection';
    }
    return 'Could not reach the server';
  }

  static ApiErrorModel _fromResponse(Response<dynamic>? response) {
    final status = response?.statusCode;
    final data = response?.data;
    var code = _codeForStatus(status);
    var message = _defaultMessageForStatus(status);
    var details = <String>[];

    if (data is Map) {
      final detail = data['detail'];
      if (detail is String && detail.trim().isNotEmpty) {
        message = detail.trim();
        code = status == 422 ? 'validation' : 'api';
      } else if (detail is List) {
        details = detail
            .map((item) {
              if (item is Map) {
                final msg = item['msg'];
                final loc = item['loc'];
                final field = loc is List && loc.isNotEmpty
                    ? loc.last.toString()
                    : null;
                if (msg == null) return '';
                return field == null ? msg.toString() : '$field: $msg';
              }
              return item.toString();
            })
            .where((item) => item.isNotEmpty)
            .toList();
        if (details.isNotEmpty) {
          message = details.first;
          code = 'validation';
        }
      } else {
        final fallback = data['message'] ?? data['error'];
        if (fallback is String && fallback.trim().isNotEmpty) {
          message = fallback.trim();
          code = 'api';
        } else if (fallback is Map && fallback['message'] is String) {
          message = fallback['message'] as String;
          code = 'api';
        }
      }
    } else if (data is String && data.trim().isNotEmpty && data.length < 300) {
      message = data.trim();
    }

    return ApiErrorModel(
      code: code,
      message: message,
      statusCode: status,
      details: details,
    );
  }

  static String _codeForStatus(int? status) {
    if (status == null) return 'unknown';
    if (status == 400 || status == 422) return 'validation';
    if (status == 401) return 'unauthorized';
    if (status == 403) return 'forbidden';
    if (status == 404) return 'not_found';
    if (status == 408) return 'timeout';
    if (status == 429) return 'too_many_requests';
    if (status >= 500) return 'server';
    return 'api';
  }

  static String _defaultMessageForStatus(int? status) {
    if (status == null) return 'Unexpected error';
    if (status == 400) return 'The request was rejected';
    if (status == 401) return 'You are not authorized';
    if (status == 403) return 'You do not have permission';
    if (status == 404) return 'The requested item was not found';
    if (status == 422) return 'Please check the values you entered';
    if (status == 429) return 'Too many requests';
    if (status >= 500) return 'The server could not complete the request';
    return 'The request failed';
  }
}
