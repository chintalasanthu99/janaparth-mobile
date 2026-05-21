import '../../data/models/my_course_model.dart';

enum MyCoursesStatus {
  initial,
  loading,
  loaded,
  error,
}

class MyCoursesState {

  const MyCoursesState({
    this.status =
        MyCoursesStatus.initial,

    this.courses = const [],

    this.errorMessage,
  });

  final MyCoursesStatus status;

  final List<MyCourseModel>
      courses;

  final String? errorMessage;

  MyCoursesState copyWith({
    MyCoursesStatus? status,
    List<MyCourseModel>? courses,
    String? errorMessage,
  }) {

    return MyCoursesState(
      status:
          status ?? this.status,

      courses:
          courses ?? this.courses,

      errorMessage:
          errorMessage ??
              this.errorMessage,
    );
  }
}