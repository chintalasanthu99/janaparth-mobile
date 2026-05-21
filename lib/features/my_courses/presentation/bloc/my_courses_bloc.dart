import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/repositories/my_courses_repository.dart';

import 'my_courses_event.dart';
import 'my_courses_state.dart';

class MyCoursesBloc
    extends Bloc<
        MyCoursesEvent,
        MyCoursesState> {

  MyCoursesBloc(
    this._repository,
  ) : super(
          const MyCoursesState(),
        ) {

    on<LoadMyCoursesEvent>(
      _onLoadCourses,
    );
  }

  final MyCoursesRepository
      _repository;

  Future<void> _onLoadCourses(
    LoadMyCoursesEvent event,
    Emitter<MyCoursesState> emit,
  ) async {

    try {

      emit(
        state.copyWith(
          status:
              MyCoursesStatus
                  .loading,
        ),
      );

      final courses =
          await _repository
              .getMyCourses();

      emit(
        state.copyWith(
          status:
              MyCoursesStatus
                  .loaded,

          courses: courses,
        ),
      );

    } catch (e) {

      emit(
        state.copyWith(
          status:
              MyCoursesStatus
                  .error,

          errorMessage:
              e.toString(),
        ),
      );
    }
  }
}