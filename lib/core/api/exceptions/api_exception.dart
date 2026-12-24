import 'package:dio/dio.dart';
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:nepstyles/app/routes/app_routes.dart';

class ApiException implements Exception {
  final String message;
  final int? statusCode;
  final dynamic data;

  const ApiException(this.message, {this.statusCode, this.data});

  factory ApiException.emptyResponse() {
    return const ApiException('Something went wrong. Please try again later!');
  }

  factory ApiException.fromDioError(DioException error, BuildContext context) {
    final statusCode = error.response?.statusCode;
    final responseData = error.response?.data;

    String message = 'Something went wrong. Please try again later!';

    switch (error.type) {
      case DioExceptionType.connectionError:
        message = 'Unable to connect to server!';
        break;

      case DioExceptionType.cancel:
        message = 'Request to server was cancelled.';
        break;

      case DioExceptionType.connectionTimeout:
        message = 'Timed out while trying to connect!';
        break;

      case DioExceptionType.receiveTimeout:
        message = 'Timed out while waiting for data!';
        break;

      case DioExceptionType.badResponse:
        message = _handleResponseError(error: error, context: context);
        break;

      case DioExceptionType.sendTimeout:
        message = 'Timed out while trying to send data!';
        break;

      case DioExceptionType.transformTimeout:
        message = 'Timed out while processing data!';
        break;

      case DioExceptionType.badCertificate:
        message = 'Unable to verify server certificate!';
        break;

      case DioExceptionType.unknown:
        message = 'Something went wrong. Please try again later!';
        break;
    }

    return ApiException(message, statusCode: statusCode, data: responseData);
  }

  static String _handleResponseError({
    required DioException error,
    required BuildContext context,
  }) {
    final status = error.response?.statusCode ?? 500;

    if (status == 401 && context.mounted) {
      context.pushReplacementNamed(AppRoutes.authLoginScreen);
    }

    return _getErrorMessage(
      error: error,
      defaultMessage: 'Something went wrong. Please try again later.',
    );
  }

  static String _getErrorMessage({
    required DioException error,
    required String defaultMessage,
  }) {
    final responseData = error.response?.data;

    if (responseData == null) {
      return defaultMessage;
    }

    // Example:
    // { "message": "Invalid credentials" }
    if (responseData is Map) {
      final backendMessage = responseData['message'];

      if (backendMessage is String && backendMessage.trim().isNotEmpty) {
        return backendMessage;
      }

      // Example:
      // { "error": "Something went wrong" }
      if (responseData.containsKey('error')) {
        final errorData = responseData['error'];

        if (errorData is String && errorData.isNotEmpty) {
          return errorData;
        }

        if (errorData is List && errorData.isNotEmpty) {
          return errorData.first.toString();
        }
      }

      // Example:
      // {
      //   "errors": {
      //     "email": ["The email field is required."]
      //   }
      // }
      if (responseData['errors'] is Map) {
        final errorsMap = Map<String, dynamic>.from(
          responseData['errors'] as Map,
        );

        if (errorsMap.isNotEmpty) {
          final firstKey = errorsMap.keys.first;
          final firstError = errorsMap[firstKey];

          if (firstError is List && firstError.isNotEmpty) {
            return firstError.first.toString();
          }

          if (firstError is String && firstError.isNotEmpty) {
            return firstError;
          }
        }
      }
    }

    return defaultMessage;
  }

  @override
  String toString() => message;
}
