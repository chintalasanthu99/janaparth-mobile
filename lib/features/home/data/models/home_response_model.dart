import 'home_category_model.dart';
import 'home_course_model.dart';

class HomeResponseModel {

  const HomeResponseModel({
    required this.banners,
    required this.categories,
    required this.featuredCourses,
    required this.recommendedCourses,
    required this.freeCourses,
    required this.testSeries,
  });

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

  factory HomeResponseModel.fromJson(
      Map<String, dynamic> json,
      ) {

    return HomeResponseModel(

      banners:
      (json['banners']
      as List<dynamic>? ??
          [])
          .map(
            (e) =>
            HomeCourseModel.fromJson(
              e,
            ),
      )
          .toList(),

      categories:
      (json['categories']
      as List<dynamic>? ??
          [])
          .map(
            (e) =>
            HomeCategoryModel.fromJson(
              e,
            ),
      )
          .toList(),

      featuredCourses:
      (json['featuredCourses']
      as List<dynamic>? ??
          [])
          .map(
            (e) =>
            HomeCourseModel.fromJson(
              e,
            ),
      )
          .toList(),

      recommendedCourses:
      (json['recommendedCourses']
      as List<dynamic>? ??
          [])
          .map(
            (e) =>
            HomeCourseModel.fromJson(
              e,
            ),
      )
          .toList(),

      freeCourses:
      (json['freeCourses']
      as List<dynamic>? ??
          [])
          .map(
            (e) =>
            HomeCourseModel.fromJson(
              e,
            ),
      )
          .toList(),

      testSeries:
      (json['testSeries']
      as List<dynamic>? ??
          [])
          .map(
            (e) =>
            HomeCourseModel.fromJson(
              e,
            ),
      )
          .toList(),
    );
  }
}