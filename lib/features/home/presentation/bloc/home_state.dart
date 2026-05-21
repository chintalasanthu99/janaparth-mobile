import 'package:equatable/equatable.dart';

import '../../data/models/home_category_model.dart';
import '../../data/models/home_course_model.dart';

enum HomeStatus {
  initial,
  loading,
  loaded,
  error,
}

class HomeState extends Equatable {

  const HomeState({
    this.status = HomeStatus.initial,
    this.banners = const [],
    this.categories = const [],
    this.featuredCourses = const [],
    this.recommendedCourses = const [],
    this.freeCourses = const [],
    this.testSeries = const [],
    this.errorMessage,
  });

  final HomeStatus status;

  final List<HomeCourseModel>
  banners;

  final List<HomeCategoryModel>
  categories;

  final List<HomeCourseModel>
  featuredCourses;

  final List<HomeCourseModel>
  recommendedCourses;

  final List<HomeCourseModel>
  freeCourses;

  final List<HomeCourseModel>
  testSeries;

  final String? errorMessage;

  HomeState copyWith({
    HomeStatus? status,
    List<HomeCourseModel>? banners,
    List<HomeCategoryModel>? categories,
    List<HomeCourseModel>?
    featuredCourses,
    List<HomeCourseModel>?
    recommendedCourses,
    List<HomeCourseModel>?
    freeCourses,
    List<HomeCourseModel>?
    testSeries,
    String? errorMessage,
    bool clearError = false,
  }) {

    return HomeState(
      status:
      status ?? this.status,

      banners:
      banners ?? this.banners,

      categories:
      categories ?? this.categories,

      featuredCourses:
      featuredCourses ??
          this.featuredCourses,

      recommendedCourses:
      recommendedCourses ??
          this.recommendedCourses,

      freeCourses:
      freeCourses ??
          this.freeCourses,

      testSeries:
      testSeries ??
          this.testSeries,

      errorMessage:
      clearError
          ? null
          : errorMessage ??
          this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [
    status,
    banners,
    categories,
    featuredCourses,
    recommendedCourses,
    freeCourses,
    testSeries,
    errorMessage,
  ];
}