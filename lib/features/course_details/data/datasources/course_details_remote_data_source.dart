import 'package:academy/features/course_details/data/models/section_model.dart';
import 'package:dio/dio.dart';

import '../../../../core/api/api_error_handler.dart';
import '../../../../core/models/api_response_model.dart';
import '../../../../core/network/dio_client.dart';

import '../../../home/data/models/home_course_model.dart';


class CourseDetailsRemoteDataSource {

  CourseDetailsRemoteDataSource(
      this._dioClient,
      );

  final DioClient _dioClient;

  Future<HomeCourseModel>
  getCourseDetails(
      String courseId,
      ) async {

    try {

      final Response response =
      await _dioClient.client.get(
        '/courses/$courseId',
      );

      final apiResponse =
      ApiResponseModel.fromJson(
        response.data,
            (json) =>
            HomeCourseModel.fromJson(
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

  Future<List<SectionModel>>
  getCourseContent(
      String courseId,
      ) async {

    try {

      final Response response =
      await _dioClient.client.get(
        '/content/course/$courseId',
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
                SectionModel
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