import 'package:dio/dio.dart';

import 'api_exception.dart';

class ApiErrorHandler {

  static ApiException handle(
      Object error,
      ) {
    if (error is DioException) {

      final response = error.response;

      final dynamic data =
          response?.data;

      // Backend message
      if (data is Map<String, dynamic>) {

        final String? message =
        data['message'];

        if (message != null &&
            message.isNotEmpty) {
          return ApiException(message);
        }
      }

      switch (error.type) {

        case DioExceptionType.connectionTimeout:
          return ApiException(
            'Connection timeout',
          );

        case DioExceptionType.sendTimeout:
          return ApiException(
            'Request timeout',
          );

        case DioExceptionType.receiveTimeout:
          return ApiException(
            'Server took too long to respond',
          );

        case DioExceptionType.badCertificate:
          return ApiException(
            'Security certificate error',
          );

        case DioExceptionType.connectionError:
          return ApiException(
            'No internet connection',
          );

        case DioExceptionType.cancel:
          return ApiException(
            'Request cancelled',
          );

        case DioExceptionType.badResponse:
          return ApiException(
            'Something went wrong',
          );

        case DioExceptionType.unknown:
          return ApiException(
            'Unexpected error occurred',
          );
      }
    }

    return ApiException(
      'Something went wrong',
    );
  }
}