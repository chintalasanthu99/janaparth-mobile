import 'package:academy/app/theme/app_colors.dart';
import 'package:flutter/material.dart';

import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';

import '../../data/models/home_course_model.dart';

import 'course_card.dart';

class CourseSection
    extends StatelessWidget {

  const CourseSection({
    required this.title,
    required this.courses,
    super.key,
  });

  final String title;

  final List<HomeCourseModel>
  courses;

  @override
  Widget build(BuildContext context) {

    if (courses.isEmpty) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment:
      CrossAxisAlignment.start,

      children: [

        Padding(
          padding:
          const EdgeInsets.symmetric(
            horizontal:
            AppSpacing.md,
          ),

          child: Text(
            title,

            style:
            AppTextStyles.heading2
                .copyWith(
              fontSize: 18,
              color: AppColors.textSecondary,
              fontWeight: FontWeight.normal
              
            ),
          ),
        ),

        const SizedBox(height: 14),

        SizedBox(
          height: 110,

          child: ListView.builder(

            scrollDirection:
            Axis.horizontal,

            padding:
            const EdgeInsets.symmetric(
              horizontal:
              AppSpacing.md,
            ),

            itemCount:
            courses.length,

            itemBuilder:
                (context, index) {

              return CourseCard(
                course:
                courses[index],
              );
            },
          ),
        ),
      ],
    );
  }
}