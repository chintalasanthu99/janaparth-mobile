import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../app/di/service_locator.dart';


import '../bloc/home_bloc.dart';
import '../bloc/home_event.dart';
import '../bloc/home_state.dart';

import '../widgets/category_section.dart';
import '../widgets/course_section.dart';
import '../widgets/home_banner_carousel.dart';
import '../widgets/home_error_view.dart';
import '../widgets/home_header.dart';
import '../widgets/home_loading_view.dart';
import '../widgets/home_search_bar.dart';

class HomePage extends StatelessWidget {

  const HomePage({
    super.key,
  });

  @override
  Widget build(BuildContext context) {

    return BlocProvider(
      create:
          (_) => sl<HomeBloc>()
        ..add(
          const LoadHomeEvent(),
        ),

      child: BlocBuilder<
          HomeBloc,
          HomeState>(
        builder: (context, state) {

          if (state.status ==
              HomeStatus.loading) {

            return const Scaffold(
              body: HomeLoadingView(),
            );
          }

          if (state.status ==
              HomeStatus.error) {

            return Scaffold(
              body: HomeErrorView(
                message:
                state.errorMessage ??
                    'Something went wrong',
              ),
            );
          }

          return Scaffold(
  body: SafeArea(
    child: RefreshIndicator(
      onRefresh: () async {

        context.read<HomeBloc>().add(
          const LoadHomeEvent(),
        );

        await Future.delayed(
          const Duration(milliseconds: 800),
        );
      },

      child: CustomScrollView(
        physics:
            const AlwaysScrollableScrollPhysics(),

        slivers: [

          /// HEADER AREA
          SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [

                const SizedBox(height: 16),

                const HomeHeader(),

                const SizedBox(height: 20),

                const HomeSearchBar(),

                /// BANNERS
                if (state.banners.isNotEmpty) ...[

                  const SizedBox(height: 20),

                  HomeBannerCarousel(
                    banners: state.banners,
                  ),
                ],

                /// CATEGORIES
                if (state.categories.isNotEmpty) ...[

                  const SizedBox(height: 24),

                  CategorySection(
                    categories: state.categories,
                  ),
                ],

                const SizedBox(height: 28),
              ],
            ),
          ),

          /// FEATURED COURSES
          if (state.featuredCourses.isNotEmpty) ...[

            SliverToBoxAdapter(
              child: CourseSection(
                title: 'Popular Courses',
                courses: state.featuredCourses,
              ),
            ),

            const SliverToBoxAdapter(
              child: SizedBox(height: 28),
            ),
          ],

          /// RECOMMENDED
          if (state.recommendedCourses.isNotEmpty) ...[

            SliverToBoxAdapter(
              child: CourseSection(
                title: 'Recommended for You',
                courses: state.recommendedCourses,
              ),
            ),

            const SliverToBoxAdapter(
              child: SizedBox(height: 28),
            ),
          ],

          /// FREE COURSES
          if (state.freeCourses.isNotEmpty) ...[

            SliverToBoxAdapter(
              child: CourseSection(
                title: 'Free Courses',
                courses: state.freeCourses,
              ),
            ),

            const SliverToBoxAdapter(
              child: SizedBox(height: 28),
            ),
          ],

          /// TEST SERIES
          if (state.testSeries.isNotEmpty) ...[

            SliverToBoxAdapter(
              child: CourseSection(
                title: 'Test Series',
                courses: state.testSeries,
              ),
            ),
          ],

          const SliverToBoxAdapter(
            child: SizedBox(height: 120),
          ),
        ],
      ),
    ),
  ),
);
        },
      ),
    );
  }
}