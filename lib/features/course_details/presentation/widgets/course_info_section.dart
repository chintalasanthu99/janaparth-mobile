import 'package:flutter/material.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';

import '../../../home/data/models/home_course_model.dart';

class CourseInfoSection
    extends StatelessWidget {

  const CourseInfoSection({
    required this.course,
    super.key,
  });

  final HomeCourseModel course;

  Widget _metaItem({
    required IconData icon,
    required String label,
  }) {

    return Row(
      mainAxisSize:
          MainAxisSize.min,

      children: [

        Icon(
          icon,
          size: 16,
          color:
              AppColors.textSecondary,
        ),

        const SizedBox(width: 6),

        Text(
          label,

          style:
              AppTextStyles.caption
                  .copyWith(
            color:
                AppColors
                    .textSecondary,
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {

    return Padding(
      padding:
          const EdgeInsets.symmetric(
        horizontal:
            AppSpacing.lg,
      ),

      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment
                .start,

        children: [

          /// TITLE
          Text(
            course.title,

            style:
                AppTextStyles
                    .heading2
                    .copyWith(
              fontSize: 20,
              height: 1.3,
            ),
          ),

          const SizedBox(
            height: 12,
          ),

          /// META ROW
          Wrap(
            spacing: 16,
            runSpacing: 10,

            children: [

              _metaItem(
                icon:
                    Icons.star_rounded,

                label:
                    '${course.rating}',
              ),

              _metaItem(
                icon:
                    Icons.people_alt_outlined,

                label:
                    '${course.totalStudents} Students',
              ),

              _metaItem(
                icon:
                    Icons.play_circle_outline,

                label:
                    '${course.totalVideos} Videos',
              ),

              _metaItem(
                icon:
                    Icons.quiz_outlined,

                label:
                    '${course.totalTests} Tests',
              ),
            ],
          ),

          const SizedBox(
            height: 24,
          ),

          /// PRICE + TYPE
          Row(
            children: [

              Container(
                padding:
                    const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),

                decoration:
                    BoxDecoration(
                  color:
                      course.isFree
                          ? AppColors
                              .success
                              .withValues(
                            alpha: 0.12,
                          )
                          : AppColors
                              .primary
                              .withValues(
                            alpha: 0.12,
                          ),

                  borderRadius:
                      BorderRadius.circular(
                    30,
                  ),
                ),

                child: Text(
                  course.isFree
                      ? 'FREE'
                      : 'PREMIUM',

                  style:
                      AppTextStyles
                          .caption
                          .copyWith(
                    fontWeight:
                        FontWeight.w700,

                    color:
                        course.isFree
                            ? AppColors
                                .success
                            : AppColors
                                .secondary,
                  ),
                ),
              ),

              const Spacer(),

              Text(
                course.isFree
                    ? 'Free'
                    : '₹${course.price.toStringAsFixed(0)}',

                style:
                    AppTextStyles
                        .heading2
                        .copyWith(
                  color:
                      AppColors
                          .secondary,

                  fontSize: 24,
                ),
              ),
            ],
          ),

          const SizedBox(
            height: 24,
          ),

          /// DESCRIPTION
          Text(
            course.description,

            style:
                AppTextStyles
                    .bodyMedium
                    .copyWith(
              height: 1.7,
            ),
          ),

          const SizedBox(
            height: 20,
          ),

          /// INSTRUCTOR
          Row(
            children: [

              CircleAvatar(
                radius: 18,
                backgroundColor:
                    AppColors.primary
                        .withValues(
                  alpha: 0.12,
                ),

                child: Text(
                  course
                          .instructorName
                          .isNotEmpty
                      ? course
                          .instructorName[0]
                          .toUpperCase()
                      : 'J',

                  style:
                      AppTextStyles
                          .bodyMedium
                          .copyWith(
                    fontWeight:
                        FontWeight.w700,

                    color:
                        AppColors
                            .secondary,
                  ),
                ),
              ),

              const SizedBox(
                width: 10,
              ),

              Expanded(
                child: Text(
                  course.instructorName
                          .isNotEmpty
                      ? course
                          .instructorName
                      : 'Janaparth Academy',

                  style:
                      AppTextStyles
                          .bodyLarge
                          .copyWith(
                    fontWeight:
                        FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}