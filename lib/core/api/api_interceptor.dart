import 'dart:convert';

import 'package:dio/dio.dart';

import '../constants/storage_keys.dart';
import '../storage/secure_storage_service.dart';
import 'package:flutter/foundation.dart';

class ApiInterceptor extends Interceptor {

  ApiInterceptor(
    this._secureStorageService,
  );

  final SecureStorageService
      _secureStorageService;

void _printFullJson(
  String title,
  dynamic object,
) {

  try {

    const encoder =
        JsonEncoder.withIndent(
      '  ',
    );

    final prettyJson =
        encoder.convert(object);

    debugPrint('');
    debugPrint(title);

    const chunkSize = 800;

    for (
      int i = 0;
      i < prettyJson.length;
      i += chunkSize
    ) {

      final end =
          (i + chunkSize <
                  prettyJson.length)
              ? i + chunkSize
              : prettyJson.length;

      debugPrint(
        prettyJson.substring(
          i,
          end,
        ),
      );
    }

  } catch (e) {

    debugPrint('');
    debugPrint(title);
    debugPrint(object.toString());
  }
}
  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {

    final token =
        await _secureStorageService.read(
      StorageKeys.accessToken,
    );

    if (token != null &&
        token.isNotEmpty) {

      options.headers[
          'Authorization'] =
          'Bearer $token';
    }

    debugPrint('');
    debugPrint(
      '🚀 REQUEST [${options.method}]',
    );

    debugPrint(
      '🌍 URL: '
      '${options.baseUrl}'
      '${options.path}',
    );

    _printFullJson(
      '🔎 QUERY:',
      options.queryParameters,
    );

    _printFullJson(
      '📨 HEADERS:',
      options.headers,
    );

    if (options.data != null) {

      _printFullJson(
        '📦 BODY:',
        options.data,
      );
    }

    super.onRequest(
      options,
      handler,
    );
  }

  @override
  Future<void> onResponse(
    Response response,
    ResponseInterceptorHandler handler,
  ) async {

    debugPrint('');
    debugPrint(
      '✅ RESPONSE '
      '[${response.statusCode}]',
    );

    debugPrint(
      '🌍 URL: '
      '${response.requestOptions.path}',
    );

    _printFullJson(
      '📥 RESPONSE DATA:',
      response.data,
    );

    super.onResponse(
      response,
      handler,
    );
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {

    print('');
    print(
      '❌ ERROR '
      '[${err.response?.statusCode}]',
    );

    print(
      '🌍 URL: '
      '${err.requestOptions.path}',
    );

    print(
      '🧨 MESSAGE: '
      '${err.message}',
    );

    if (err.response?.data != null) {

      _printFullJson(
        '📥 ERROR DATA:',
        err.response?.data,
      );
    }

    if (err.response?.statusCode ==
        401) {

      // TODO:
      // refresh token flow later
    }

    super.onError(
      err,
     handler,
    );
  }
}