import 'package:academy/features/course_details/data/models/section_model.dart';

import '../../../home/data/models/home_course_model.dart';


enum CourseDetailsStatus {
  initial,
  loading,
  loaded,
  error,
}

class CourseDetailsState {
  const CourseDetailsState({
    this.status =
        CourseDetailsStatus.initial,
    this.course,
    this.contents = const [],
    this.errorMessage,
  });

  final CourseDetailsStatus status;

  final HomeCourseModel? course;

  final List<SectionModel> contents;

  final String? errorMessage;

  CourseDetailsState copyWith({
    CourseDetailsStatus? status,
    HomeCourseModel? course,
    List<SectionModel>? contents,
    String? errorMessage,
  }) {
    return CourseDetailsState(
      status: status ?? this.status,
      course: course ?? this.course,
      contents:
      contents ?? this.contents,
      errorMessage:
      errorMessage ??
          this.errorMessage,
    );
  }
}