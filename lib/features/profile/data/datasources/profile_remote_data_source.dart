import 'package:dio/dio.dart';

import '../../../../core/api/api_error_handler.dart';
import '../../../../core/models/api_response_model.dart';
import '../../../../core/network/dio_client.dart';

import '../models/profile_model.dart';

class ProfileRemoteDataSource {

  ProfileRemoteDataSource(
    this._dioClient,
  );

  final DioClient _dioClient;

  Future<ProfileModel>
  getProfile() async {

    try {

      final Response response =
          await _dioClient.client.get(
        '/user/profile',
      );

      final apiResponse =
          ApiResponseModel.fromJson(
        response.data,

        (json) =>
            ProfileModel.fromJson(
          json as Map<String, dynamic>,
        ),
      );

      return apiResponse.data;

    } on DioException catch (e) {

      throw ApiErrorHandler.handle(
        e,
      );
    }
  }

  Future<ProfileModel>
  updateProfile({
    required String name,
    required String email,
    String? profileImageUrl,
  }) async {

    try {

      final Response response =
          await _dioClient.client.put(
        '/user/profile',

        data: {
          'name': name,
          'email': email,
          'profileImageUrl':
              profileImageUrl,
        },
      );

      final apiResponse =
          ApiResponseModel.fromJson(
        response.data,

        (json) =>
            ProfileModel.fromJson(
          json as Map<String, dynamic>,
        ),
      );

      return apiResponse.data;

    } on DioException catch (e) {

      throw ApiErrorHandler.handle(
        e,
      );
    }
  }

  Future<void>
  logoutAllDevices() async {

    try {

      await _dioClient.client.post(
        '/user/logout-all',
      );

    } on DioException catch (e) {

      throw ApiErrorHandler.handle(
        e,
      );
    }
  }

  Future<void>
  deleteAccount() async {

    try {

      await _dioClient.client.delete(
        '/user/account',
      );

    } on DioException catch (e) {

      throw ApiErrorHandler.handle(
        e,
      );
    }
  }
}