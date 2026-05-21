import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../home/data/models/course_query_params.dart';

import '../../domain/repositories/search_repository.dart';

import '../bloc/search_event.dart';
import '../bloc/search_state.dart';

class SearchBloc
    extends Bloc<SearchEvent, SearchState> {

  SearchBloc(
      this._searchRepository,
      ) : super(
    const SearchState(),
  ) {

    on<SearchCoursesEvent>(
      _onSearchCourses,
    );

    on<LoadMoreCoursesEvent>(
      _onLoadMoreCourses,
    );

    on<ResetSearchEvent>(
      _onResetSearch,
    );
  }

  final SearchRepository
  _searchRepository;

  Future<void> _onSearchCourses(
      SearchCoursesEvent event,
      Emitter<SearchState> emit,
      ) async {

    try {

      emit(
        state.copyWith(
          status:
          SearchStatus.loading,

          queryParams:
          event.params,
        ),
      );

      final response =
      await _searchRepository
          .searchCourses(
        event.params,
      );

      emit(
        state.copyWith(
          status:
          SearchStatus.loaded,

          courses:
          response.items,

          hasNext:
          response.currentPage <
              response.totalPages - 1,

          currentPage:
          response.currentPage,
        ),
      );

    } catch (e) {

      emit(
        state.copyWith(
          status:
          SearchStatus.error,

          errorMessage:
          e.toString(),
        ),
      );
    }
  }

  Future<void> _onLoadMoreCourses(
      LoadMoreCoursesEvent event,
      Emitter<SearchState> emit,
      ) async {

    if (!state.hasNext) {
      return;
    }

    try {

      emit(
        state.copyWith(
          status:
          SearchStatus.loadingMore,
        ),
      );

      final nextParams =
      CourseQueryParams(
        page:
        state.currentPage + 1,

        size:
        state.queryParams.size,

        search:
        state.queryParams.search,

        categoryId:
        state.queryParams
            .categoryId,

        type:
        state.queryParams.type,

        isFree:
        state.queryParams.isFree,
      );

      final response =
      await _searchRepository
          .searchCourses(
        nextParams,
      );

      emit(
        state.copyWith(
          status:
          SearchStatus.loaded,

          courses: [
            ...state.courses,
            ...response.items,
          ],

          hasNext:
          response.currentPage <
              response.totalPages - 1,

          currentPage:
          response.currentPage,

          queryParams:
          nextParams,
        ),
      );

    } catch (e) {

      emit(
        state.copyWith(
          status:
          SearchStatus.error,

          errorMessage:
          e.toString(),
        ),
      );
    }
  }

  void _onResetSearch(
      ResetSearchEvent event,
      Emitter<SearchState> emit,
      ) {

    emit(
      const SearchState(),
    );
  }
}