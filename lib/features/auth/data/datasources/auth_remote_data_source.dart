import '../../../../core/api/api_error_handler.dart';
import '../../../../core/network/dio_client.dart';

import '../models/auth_response_model.dart';

class AuthRemoteDataSource {

  AuthRemoteDataSource(
      this._dioClient,
      );

  final DioClient _dioClient;

  Future<void> sendOtp(
      String phoneNumber,
      ) async {

    try {

      await _dioClient.client.post(
        '/auth/send-otp',

        data: {
          'mobile': phoneNumber,
        },
      );

    } catch (e) {

      throw ApiErrorHandler.handle(e);
    }
  }

  Future<AuthResponseModel> verifyOtp({
    required String phoneNumber,
    required String otp,
  }) async {

    try {

      final response =
      await _dioClient.client.post(
        '/auth/verify-otp',

        data: {
          'mobile': phoneNumber,
          'otp': otp,
        },
      );

      return AuthResponseModel.fromJson(
        response.data,
      );

    } catch (e) {

      throw ApiErrorHandler.handle(e);
    }
  }

  Future<AuthResponseModel>
  refreshToken({
    required String refreshToken,
  }) async {

    try {

      final response =
      await _dioClient.client.post(
        '/auth/refresh-token',

        data: {
          'refreshToken':
          refreshToken,
        },
      );

      return AuthResponseModel.fromJson(
        response.data,
      );

    } catch (e) {

      throw ApiErrorHandler.handle(e);
    }
  }
}