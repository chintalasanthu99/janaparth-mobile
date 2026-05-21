import '../../../../core/models/paginated_response_model.dart';

import '../../../home/data/models/course_query_params.dart';
import '../../../home/data/models/home_course_model.dart';

import '../../domain/repositories/search_repository.dart';

import '../datasources/search_remote_data_source.dart';

class SearchRepositoryImpl
    implements SearchRepository {

  SearchRepositoryImpl(
      this._remoteDataSource,
      );

  final SearchRemoteDataSource
  _remoteDataSource;

  @override
  Future<
      PaginatedResponseModel<
          HomeCourseModel>>
  searchCourses(
      CourseQueryParams params,
      ) {

    return _remoteDataSource
        .searchCourses(
      params,
    );
  }
}