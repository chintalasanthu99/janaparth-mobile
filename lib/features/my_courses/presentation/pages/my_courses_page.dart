import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../app/di/service_locator.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';

import '../bloc/my_courses_bloc.dart';
import '../bloc/my_courses_event.dart';
import '../bloc/my_courses_state.dart';

import '../widgets/my_course_card.dart';

class MyCoursesPage
    extends StatelessWidget {

  const MyCoursesPage({
    super.key,
  });

  @override
  Widget build(BuildContext context) {

    return BlocProvider(
      create:
          (_) =>
      sl<MyCoursesBloc>()
        ..add(
          const LoadMyCoursesEvent(),
        ),

      child:
      BlocBuilder<
          MyCoursesBloc,
          MyCoursesState>(
        builder: (context, state) {

          if (state.status ==
              MyCoursesStatus.loading) {

            return const Scaffold(
              backgroundColor:
                  AppColors.background,

              body: Center(
                child:
                    CircularProgressIndicator(),
              ),
            );
          }

          if (state.status ==
              MyCoursesStatus.error) {

            return Scaffold(
              backgroundColor:
                  AppColors.background,

              body: Center(
                child: Padding(
                  padding:
                      const EdgeInsets.all(
                    AppSpacing.xl,
                  ),

                  child: Column(
                    mainAxisSize:
                        MainAxisSize.min,

                    children: [

                      Container(
                        width: 80,
                        height: 80,

                        decoration:
                            BoxDecoration(
                          color:
                              AppColors.error
                                  .withOpacity(
                            0.10,
                          ),

                          shape:
                              BoxShape.circle,
                        ),

                        child: const Icon(
                          Icons.error_outline,

                          size: 38,

                          color:
                              AppColors.error,
                        ),
                      ),

                      const SizedBox(
                        height: 24,
                      ),

                      Text(
                        'Unable to load courses',

                        style:
                            AppTextStyles
                                .heading2,
                      ),

                      const SizedBox(
                        height: 10,
                      ),

                      Text(
                        state.errorMessage ??
                            'Please try again later.',

                        textAlign:
                            TextAlign.center,

                        style:
                            AppTextStyles
                                .bodyMedium,
                      ),
                    ],
                  ),
                ),
              ),
            );
          }

          return Scaffold(
            backgroundColor:
                AppColors.background,

            body: SafeArea(
              child: RefreshIndicator(
                color:
                    AppColors.primary,

                onRefresh: () async {

                  context
                      .read<
                          MyCoursesBloc>()
                      .add(
                        const LoadMyCoursesEvent(),
                      );
                },

                child: CustomScrollView(
                  physics:
                      const AlwaysScrollableScrollPhysics(),

                  slivers: [

                    /// TOP HEADER
                    SliverToBoxAdapter(
                      child: Padding(
                        padding:
                            const EdgeInsets.fromLTRB(
                          AppSpacing.lg,
                          AppSpacing.lg,
                          AppSpacing.lg,
                          AppSpacing.xl,
                        ),

                        child: Column(
                          crossAxisAlignment:
                              CrossAxisAlignment
                                  .start,

                          children: [

                            /// TOP ROW
                            Row(
                              children: [

                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment
                                            .start,

                                    children: [

                                      Text(
                                        'My Courses',

                                        style:
                                            AppTextStyles
                                                .heading1
                                                .copyWith(
                                          fontSize:
                                              26,
                                              color: AppColors.textPrimary,
                                        ),
                                      ),

                                      const SizedBox(
                                        height: 8,
                                      ),

                                      Text(
                                        state.courses
                                                .isEmpty
                                            ? 'Your enrolled courses will appear here.'
                                            : '${state.courses.length} active courses',

                                        style:
                                            AppTextStyles
                                                .bodyMedium,
                                      ),
                                    ],
                                  ),
                                ),

                                Container(
                                  width: 52,
                                  height: 52,

                                  decoration:
                                      BoxDecoration(
                                    color:
                                        AppColors
                                            .surface,

                                    borderRadius:
                                        BorderRadius.circular(
                                      18,
                                    ),
                                  ),

                                  child: const Icon(
                                    Icons
                                        .school_outlined,

                                    color:
                                        AppColors
                                            .secondary,
                                  ),
                                ),
                              ],
                            ),

                            if (state
                                .courses
                                .isNotEmpty) ...[

                              const SizedBox(
                                height:
                                    AppSpacing
                                        .xl,
                              ),

                              /// LEARNING OVERVIEW
                              Container(
                                width:
                                    double.infinity,

                                padding:
                                    const EdgeInsets.all(
                                  AppSpacing
                                      .xl,
                                ),

                                decoration:
                                    BoxDecoration(
                                  color:
                                      AppColors
                                          .secondary,

                                  borderRadius:
                                      BorderRadius.circular(
                                    32,
                                  ),
                                ),

                                child: Row(
                                  children: [

                                    Expanded(
                                      child:
                                          _OverviewItem(
                                        title:
                                            '${state.courses.length}',

                                        subtitle:
                                            'Courses',
                                      ),
                                    ),

                                    Container(
                                      width: 1,
                                      height: 42,

                                      color:
                                          Colors
                                              .white
                                              .withOpacity(
                                        0.18,
                                      ),
                                    ),

                                    Expanded(
                                      child:
                                          const _OverviewItem(
                                        title:
                                            'Active',

                                        subtitle:
                                            'Learning',
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),

                    /// EMPTY VIEW
                    if (state.courses
                        .isEmpty)
                      SliverFillRemaining(
                        hasScrollBody: false,

                        child: _emptyView(),
                      )

                    else

                      /// COURSE LIST
                      SliverPadding(
                        padding:
                            const EdgeInsets.symmetric(
                          horizontal:
                              AppSpacing.lg,
                        ),

                        sliver:
                            SliverList.builder(
                          itemCount:
                              state.courses
                                  .length,

                          itemBuilder:
                              (
                                context,
                                index,
                              ) {

                            return Padding(
                              padding:
                                  const EdgeInsets.only(
                                bottom:
                                    AppSpacing
                                        .md,
                              ),

                              child: MyCourseCard(
                                course:
                                    state
                                        .courses[index],
                              ),
                            );
                          },
                        ),
                      ),

                    const SliverToBoxAdapter(
                      child: SizedBox(
                        height: 120,
                      ),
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

  Widget _emptyView() {

    return Padding(
      padding:
          const EdgeInsets.all(
        AppSpacing.xl,
      ),

      child: Column(
        mainAxisAlignment:
            MainAxisAlignment.center,

        children: [

          Container(
            width: 110,
            height: 110,

            decoration:
                BoxDecoration(
              color:
                  AppColors.primary
                      .withOpacity(
                0.10,
              ),

              shape:
                  BoxShape.circle,
            ),

            child: const Icon(
              Icons
                  .play_circle_outline_rounded,

              size: 52,

              color:
                  AppColors.primary,
            ),
          ),

          const SizedBox(
            height: 32,
          ),

          Text(
            'No courses yet',

            style:
                AppTextStyles
                    .heading2,
          ),

          const SizedBox(
            height: 12,
          ),

          Text(
            'Purchased courses will appear here.\nStart learning by enrolling in a course.',

            textAlign:
                TextAlign.center,

            style:
                AppTextStyles
                    .bodyMedium
                    .copyWith(
              height: 1.7,
            ),
          ),
        ],
      ),
    );
  }
}

class _OverviewItem
    extends StatelessWidget {

  const _OverviewItem({
    required this.title,
    required this.subtitle,
  });

  final String title;

  final String subtitle;

  @override
  Widget build(BuildContext context) {

    return Column(
      children: [

        Text(
          title,

          style:
              AppTextStyles
                  .heading1
                  .copyWith(
            color: Colors.white,
            fontSize: 20,
          ),
        ),

        const SizedBox(
          height: 6,
        ),

        Text(
          subtitle,

          style:
              AppTextStyles
                  .bodyMedium
                  .copyWith(
            color:
                Colors.white
                    .withOpacity(
              0.75,
            ),
          ),
        ),
      ],
    );
  }
}