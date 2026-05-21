import 'package:dio/dio.dart';

import '../../../../core/api/api_error_handler.dart';
import '../../../../core/models/api_response_model.dart';
import '../../../../core/models/paginated_response_model.dart';
import '../../../../core/network/dio_client.dart';

import '../../../home/data/models/course_query_params.dart';
import '../../../home/data/models/home_course_model.dart';

class SearchRemoteDataSource {

  SearchRemoteDataSource(
      this._dioClient,
      );

  final DioClient _dioClient;

  Future<
      PaginatedResponseModel<
          HomeCourseModel>>
  searchCourses(
      CourseQueryParams params,
      ) async {

    try {

      final Response response =
      await _dioClient.client.get(
        '/courses',
        queryParameters:
        params.toQuery(),
      );

      final apiResponse =
      ApiResponseModel.fromJson(
        response.data,
            (json) =>
        PaginatedResponseModel<
            HomeCourseModel>.fromJson(
          json,
              (courseJson) =>
              HomeCourseModel.fromJson(
                courseJson,
              ),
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