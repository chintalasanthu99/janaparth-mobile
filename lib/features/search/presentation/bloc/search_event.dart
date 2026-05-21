import '../../../home/data/models/course_query_params.dart';

abstract class SearchEvent {
  const SearchEvent();
}

class SearchCoursesEvent
    extends SearchEvent {

  const SearchCoursesEvent({
    required this.params,
  });

  final CourseQueryParams params;
}

class LoadMoreCoursesEvent
    extends SearchEvent {
  const LoadMoreCoursesEvent();
}

class ResetSearchEvent
    extends SearchEvent {
  const ResetSearchEvent();
}