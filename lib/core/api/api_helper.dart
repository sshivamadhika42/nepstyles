
import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/widgets.dart';
import 'package:nepstyles/core/api/api_constant.dart';
import 'package:nepstyles/core/api/exceptions/api_exception.dart';
import 'package:nepstyles/core/storage/token_storage.dart';

class ApiHelpers {
  ApiHelpers._();

  static final Dio dio = Dio(
    BaseOptions(
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
      sendTimeout: const Duration(seconds: 30),
      responseType: ResponseType.json,
      headers: {HttpHeaders.acceptHeader: 'application/json'},
    ),
  );

  // Sensitive keys that should never appear in logs.
  static const Set<String> _sensitiveKeys = {
    'password',
    'password_confirmation',
    'current_password',
    'token',
    'access_token',
    'refresh_token',
    'id_token',
    'authorization',
    'secret',
    'client_secret',
    'api_key',
  };

  // GET
  static Future<Response> get({
    required String path,
    required BuildContext context,
    String? acceptHeader,
    Map<String, dynamic> queryParms = const {},
  }) {
    return _request(
      method: 'GET',
      path: path,
      context: context,
      queryParms: queryParms,
      acceptHeader: acceptHeader,
    );
  }

  // POST
  static Future<Response> post({
    required String path,
    required BuildContext context,
    String? contentType,
    Map<String, dynamic> queryParms = const {},
    required dynamic body,
  }) {
    return _request(
      method: 'POST',
      path: path,
      context: context,
      queryParms: queryParms,
      body: body,
      contentType: contentType,
    );
  }

  // PATCH
  static Future<Response> patch({
    required String path,
    required BuildContext context,
    String? contentType,
    Map<String, dynamic> queryParms = const {},
    required dynamic body,
  }) {
    return _request(
      method: 'PATCH',
      path: path,
      context: context,
      queryParms: queryParms,
      body: body,
      contentType: contentType,
    );
  }

  // PUT
  static Future<Response> put({
    required String path,
    required BuildContext context,
    String? contentType,
    Map<String, dynamic> queryParms = const {},
    required dynamic body,
  }) {
    return _request(
      method: 'PUT',
      path: path,
      context: context,
      queryParms: queryParms,
      body: body,
      contentType: contentType,
    );
  }

  // DELETE
  static Future<Response> delete({
    required String path,
    required BuildContext context,
    String? contentType,
    Map<String, dynamic> queryParms = const {},
  }) {
    return _request(
      method: 'DELETE',
      path: path,
      context: context,
      queryParms: queryParms,
      contentType: contentType,
    );
  }

  // Centralized API request handler.
  static Future<Response> _request({
    required String method,
    required String path,
    required BuildContext context,
    Map<String, dynamic> queryParms = const {},
    dynamic body,
    String? contentType,
    String? acceptHeader,
  }) async {
    try {
      final accessToken = await TokenStorage.instance.getAccessToken();

      final url = '${ApiConstant.baseUrl}$path';

      final headers = <String, dynamic>{
        HttpHeaders.acceptHeader: acceptHeader ?? 'application/json',
      };

      if (body is! FormData) {
        headers[HttpHeaders.contentTypeHeader] =
            contentType ?? 'application/json';
      }

      if (accessToken != null && accessToken.isNotEmpty) {
        headers[HttpHeaders.authorizationHeader] = 'Bearer $accessToken';
      }

      log('API REQUEST: $method $url', name: 'ApiHelpers');

      log(
        'TOKEN EXISTS: ${accessToken?.isNotEmpty ?? false}',
        name: 'ApiHelpers',
      );

      log('LOGIN ACCESS TOKEN: $accessToken', name: 'ApiHelpers');

      if (queryParms.isNotEmpty) {
        log(
          'QUERY PARAMETERS: ${_formatJson(_sanitize(queryParms))}',
          name: 'ApiHelpers',
        );
      }

      if (body != null) {
        log(
          'REQUEST BODY: ${_formatJson(_sanitize(body))}',
          name: 'ApiHelpers',
        );
      }

      final response = await dio.request<dynamic>(
        url,
        data: body,
        queryParameters: queryParms.isEmpty ? null : queryParms,
        options: Options(method: method, headers: headers),
      );

      // Print complete successful API response.
      _logApiResponse(response);

      if (response.data == null) {
        throw ApiException.emptyResponse();
      }

      return response;
    } on DioException catch (error, stackTrace) {
      _logDioError(error, stackTrace);

      // ignore: use_build_context_synchronously
      throw ApiException.fromDioError(error, context);
    } on ApiException {
      rethrow;
    } catch (error, stackTrace) {
      log(
        'UNEXPECTED API ERROR: $error',
        name: 'ApiHelpers',
        error: error,
        stackTrace: stackTrace,
      );

      throw ApiException('Something went wrong. Please try again later.');
    }
  }

  // Format data into readable JSON.
  static String _formatJson(dynamic data) {
    try {
      return const JsonEncoder.withIndent('  ').convert(data);
    } catch (_) {
      return data.toString();
    }
  }

  // Log complete successful API response.
  static void _logApiResponse(Response response) {
    log('========== API RESPONSE ==========', name: 'ApiHelpers');

    log('STATUS CODE: ${response.statusCode}', name: 'ApiHelpers');

    log('METHOD: ${response.requestOptions.method}', name: 'ApiHelpers');

    log('URL: ${response.requestOptions.uri}', name: 'ApiHelpers');

    log(_formatJson(_sanitize(response.data)), name: 'ApiHelpers');

    log('==================================', name: 'ApiHelpers');
  }

  // Centralized Dio error logging.
  static void _logDioError(DioException error, StackTrace stackTrace) {
    log('========== API ERROR ==========', name: 'ApiHelpers');

    log('STATUS CODE: ${error.response?.statusCode}', name: 'ApiHelpers');

    log('METHOD: ${error.requestOptions.method}', name: 'ApiHelpers');

    log('URL: ${error.requestOptions.uri}', name: 'ApiHelpers');

    log(
      'RESPONSE: ${_formatJson(_sanitize(error.response?.data))}',
      name: 'ApiHelpers',
    );

    log('ERROR TYPE: ${error.type}', name: 'ApiHelpers');

    log('ERROR MESSAGE: ${error.message}', name: 'ApiHelpers');

    log('===============================', name: 'ApiHelpers');
  }

  // Redacts sensitive data recursively.
  static dynamic _sanitize(dynamic value) {
    if (value == null) return null;

    if (value is Map) {
      return value.map((key, item) {
        final normalizedKey = key.toString().toLowerCase();

        if (_sensitiveKeys.contains(normalizedKey)) {
          return MapEntry(key, '***REDACTED***');
        }

        return MapEntry(key, _sanitize(item));
      });
    }

    if (value is List) {
      return value.map(_sanitize).toList();
    }

    if (value is FormData) {
      return '<FormData omitted from logs>';
    }

    if (value is String) {
      try {
        final decoded = jsonDecode(value);

        if (decoded is Map || decoded is List) {
          return _sanitize(decoded);
        }
      } catch (_) {
        // Normal string; return unchanged.
      }

      return value;
    }

    return value;
  }
}
