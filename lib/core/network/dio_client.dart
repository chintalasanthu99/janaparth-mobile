import 'package:dio/dio.dart';

import '../../app/env/env.dart';
import '../api/api_interceptor.dart';

class DioClient {
  DioClient(
      this._apiInterceptor,
      ) {
    _dio = Dio(
      BaseOptions(
        baseUrl: Env.baseUrl,
        connectTimeout:
        const Duration(
          seconds: 30,
        ),
        receiveTimeout:
        const Duration(
          seconds: 30,
        ),
        headers: {
          'Content-Type':
          'application/json',
          'Accept':
          'application/json',
        },
      ),
    );

    _dio.interceptors.add(
      _apiInterceptor,
    );
  }

  late final Dio _dio;

  final ApiInterceptor
  _apiInterceptor;

  Dio get client => _dio;
}