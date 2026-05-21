import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/repositories/home_repository.dart';

import 'home_event.dart';
import 'home_state.dart';

class HomeBloc
    extends Bloc<HomeEvent, HomeState> {

  HomeBloc(
      this._homeRepository,
      ) : super(
    const HomeState(),
  ) {

    on<LoadHomeEvent>(
      _onLoadHome,
    );
  }

  final HomeRepository
  _homeRepository;

  Future<void> _onLoadHome(
      LoadHomeEvent event,
      Emitter<HomeState> emit,
      ) async {

    try {

      emit(
        state.copyWith(
          status:
          HomeStatus.loading,
          errorMessage: null,
        ),
      );

      final response =
      await _homeRepository
          .getHomeData();

      emit(
        state.copyWith(
          status:
          HomeStatus.loaded,

          banners:
          response.banners,

          categories:
          response.categories,

          featuredCourses:
          response.featuredCourses,

          recommendedCourses:
          response.recommendedCourses,

          freeCourses:
          response.freeCourses,

          testSeries:
          response.testSeries,
        ),
      );

    } catch (e) {

      emit(
        state.copyWith(
          status:
          HomeStatus.error,

          errorMessage:
          e.toString().replaceFirst(
            'Exception: ',
            '',
          ),
        ),
      );
    }
  }
}