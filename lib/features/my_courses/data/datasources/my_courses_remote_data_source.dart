import 'package:dio/dio.dart';

import '../../../../core/api/api_error_handler.dart';
import '../../../../core/models/api_response_model.dart';
import '../../../../core/network/dio_client.dart';

import '../models/my_course_model.dart';

class MyCoursesRemoteDataSource {

  MyCoursesRemoteDataSource(
    this._dioClient,
  );

  final DioClient _dioClient;

  Future<List<MyCourseModel>>
  getMyCourses() async {

    try {

      final Response response =
          await _dioClient.client.get(
        '/purchase/my-courses',
      );

      final apiResponse =
          ApiResponseModel.fromJson(
        response.data,

        (json) {

          final List data =
              json as List;

          return data
              .map(
                (e) =>
                    MyCourseModel
                        .fromJson(e),
              )
              .toList();
        },
      );

      return apiResponse.data;

    } on DioException catch (e) {

      throw ApiErrorHandler.handle(
        e,
      );
    }
  }
}