import '../../../../core/models/paginated_response_model.dart';

import '../../../home/data/models/course_query_params.dart';
import '../../../home/data/models/home_course_model.dart';

abstract class SearchRepository {

  Future<
      PaginatedResponseModel<
          HomeCourseModel>>
  searchCourses(
      CourseQueryParams params,
      );
}