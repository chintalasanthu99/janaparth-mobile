import 'package:dio/dio.dart';

import '../../../../core/api/api_error_handler.dart';
import '../../../../core/models/api_response_model.dart';
import '../../../../core/network/dio_client.dart';

import '../models/home_response_model.dart';

class HomeRemoteDataSource {

  HomeRemoteDataSource(
      this._dioClient,
      );

  final DioClient _dioClient;

  Future<HomeResponseModel>
  getHomeData() async {

    try {

      final Response response =
      await _dioClient.client.get(
        '/home',
      );

      final apiResponse =
      ApiResponseModel.fromJson(
        response.data,
            (json) =>
            HomeResponseModel.fromJson(
              json,
            ),
      );

      return apiResponse.data;

    } on DioException catch (e) {

      throw ApiErrorHandler.handle(
        e,
      );
    }
  }
}