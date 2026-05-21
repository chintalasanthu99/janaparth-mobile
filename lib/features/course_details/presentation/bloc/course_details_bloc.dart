import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/repositories/course_details_repository.dart';

import 'course_details_event.dart';
import 'course_details_state.dart';

class CourseDetailsBloc
    extends Bloc<
        CourseDetailsEvent,
        CourseDetailsState> {

  CourseDetailsBloc(
      this._repository,
      ) : super(
    const CourseDetailsState(),
  ) {

    on<LoadCourseDetailsEvent>(
      _onLoadCourseDetails,
    );
  }

  final CourseDetailsRepository
  _repository;

  Future<void> _onLoadCourseDetails(
      LoadCourseDetailsEvent event,
      Emitter<CourseDetailsState> emit,
      ) async {

    try {

      emit(
        state.copyWith(
          status:
          CourseDetailsStatus
              .loading,
        ),
      );

      final course =
      await _repository
          .getCourseDetails(
        event.courseId,
      );

      final contents =
      await _repository
          .getCourseContent(
        event.courseId,
      );

      emit(
        state.copyWith(
          status:
          CourseDetailsStatus
              .loaded,
          course: course,
          contents: contents,
        ),
      );

    } catch (e) {

      emit(
        state.copyWith(
          status:
          CourseDetailsStatus
              .error,
          errorMessage:
          e.toString(),
        ),
      );
    }
  }
}