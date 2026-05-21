import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../app/di/service_locator.dart';

import '../../../home/data/models/course_query_params.dart';

import '../bloc/search_bloc.dart';
import '../bloc/search_event.dart';
import '../bloc/search_state.dart';

import '../widgets/search_course_list.dart';
import '../widgets/search_empty_view.dart';
import '../widgets/search_filter_sheet.dart';
import '../widgets/search_loading_view.dart';
import '../widgets/search_text_field.dart';

class SearchPage
    extends StatefulWidget {

  const SearchPage({
    this.initialParams =
        const CourseQueryParams(),
    super.key,
  });

  final CourseQueryParams
      initialParams;

  @override
  State<SearchPage> createState() =>
      _SearchPageState();
}

class _SearchPageState
    extends State<SearchPage> {

  late final SearchBloc
      _searchBloc;

  final TextEditingController
      _searchController =
      TextEditingController();

  final ScrollController
      _scrollController =
      ScrollController();

  Timer? _debounce;

  @override
  void initState() {

    super.initState();

    _searchBloc = sl<SearchBloc>();

    _searchBloc.add(
      SearchCoursesEvent(
  params:
      widget.initialParams,
),
    );

    _scrollController.addListener(
      _onScroll,
    );
  }

  void _onScroll() {

    if (_scrollController
            .position.pixels >=
        _scrollController
                .position
                .maxScrollExtent -
            200) {

      final state =
          _searchBloc.state;

      if (state.status !=
          SearchStatus.loadingMore) {

        _searchBloc.add(
          const LoadMoreCoursesEvent(),
        );
      }
    }
  }

  void _onSearchChanged(
    String value,
  ) {

    _debounce?.cancel();

    _debounce = Timer(
      const Duration(
        milliseconds: 500,
      ),
      () {

        _searchBloc.add(
          SearchCoursesEvent(
            params:
                CourseQueryParams(
              search:
                  value.trim(),
            ),
          ),
        );
      },
    );
  }

  void _openFilters(
    SearchState state,
  ) {

    showModalBottomSheet(
      context: context,

      isScrollControlled: true,

      backgroundColor:
          Colors.white,

      builder: (_) {

        return SearchFilterSheet(
          initialParams:
              state.queryParams,

          onApply: (params) {

            _searchBloc.add(
              SearchCoursesEvent(
                params: params,
              ),
            );
          },
        );
      },
    );
  }

  Future<void> _onRefresh() async {

    _searchBloc.add(
      SearchCoursesEvent(
        params:
            _searchBloc
                .state
                .queryParams,
      ),
    );
  }

  @override
  void dispose() {

    _debounce?.cancel();

    _searchController.dispose();

    _scrollController.dispose();

    _searchBloc.close();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    return BlocProvider.value(
      value: _searchBloc,

      child: BlocBuilder<
          SearchBloc,
          SearchState>(
        builder: (context, state) {

          final bool isLoading =
              state.status ==
                  SearchStatus.loading;

          final bool isLoadingMore =
              state.status ==
                  SearchStatus
                      .loadingMore;

          return Scaffold(

            appBar: AppBar(
              elevation: 0,

              titleSpacing: 0,

              title:
                  SearchTextField(
                controller:
                    _searchController,

                onChanged:
                    _onSearchChanged,
              ),

              actions: [

                IconButton(
                  onPressed: () {
                    _openFilters(
                      state,
                    );
                  },

                  icon: const Icon(
                    Icons
                        .tune_rounded,
                  ),
                ),
              ],
            ),

            body: RefreshIndicator(
              onRefresh:
                  _onRefresh,

              child: Builder(
                builder: (_) {

                  if (isLoading &&
                      state.courses
                          .isEmpty) {

                    return const SearchLoadingView();
                  }

                  if (state.courses
                      .isEmpty) {

                    return const SearchEmptyView();
                  }

                  return SearchCourseList(
                    courses:
                        state.courses,

                    scrollController:
                        _scrollController,

                    isLoadingMore:
                        isLoadingMore,
                  );
                },
              ),
            ),
          );
        },
      ),
    );
  }
}