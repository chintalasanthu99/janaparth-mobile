import 'package:equatable/equatable.dart';

import '../../../home/data/models/course_query_params.dart';
import '../../../home/data/models/home_course_model.dart';

enum SearchStatus {
  initial,
  loading,
  loaded,
  loadingMore,
  error,
}

class SearchState extends Equatable {

  const SearchState({
    this.status = SearchStatus.initial,
    this.courses = const [],
    this.hasNext = false,
    this.currentPage = 0,
    this.queryParams =
        const CourseQueryParams(),
    this.errorMessage,
  });

  final SearchStatus status;

  final List<HomeCourseModel>
      courses;

  final bool hasNext;

  final int currentPage;

  final CourseQueryParams
      queryParams;

  final String? errorMessage;

  SearchState copyWith({
    SearchStatus? status,
    List<HomeCourseModel>? courses,
    bool? hasNext,
    int? currentPage,
    CourseQueryParams? queryParams,
    String? errorMessage,
  }) {

    return SearchState(
      status: status ?? this.status,

      courses:
          courses ?? this.courses,

      hasNext:
          hasNext ?? this.hasNext,

      currentPage:
          currentPage ??
              this.currentPage,

      queryParams:
          queryParams ??
              this.queryParams,

      errorMessage:
          errorMessage ??
              this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [
        status,
        courses,
        hasNext,
        currentPage,
        queryParams,
        errorMessage,
      ];
}