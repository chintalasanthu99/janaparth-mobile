import 'package:flutter/material.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';

import '../../../../core/widgets/primary_button.dart';

import '../../../home/data/models/home_course_model.dart';

class CourseActionBar
    extends StatelessWidget {

  const CourseActionBar({
    required this.course,
    required this.onPressed,
    this.isLoading = false,
    super.key,
  });

  final HomeCourseModel course;

  final VoidCallback onPressed;

  final bool isLoading;

  String get _buttonTitle {

    if (course.isPurchased) {
      return 'Continue Learning';
    }

    if (course.isFree) {
      return 'Start Learning';
    }

    return 'Buy Now';
  }

  @override
  Widget build(BuildContext context) {

    return Container(
      padding:
          const EdgeInsets.only(
        left: AppSpacing.lg,
        right: AppSpacing.lg,
        top: AppSpacing.md,
        bottom: AppSpacing.lg,
      ),

      decoration: BoxDecoration(
        color: AppColors.surface,

        border: Border(
          top: BorderSide(
            color:
                AppColors.divider,
          ),
        ),

        boxShadow: [
          BoxShadow(
            color: Colors.black
                .withValues(
              alpha: 0.04,
            ),

            blurRadius: 20,

            offset:
                const Offset(0, -4),
          ),
        ],
      ),

      child: SafeArea(
        top: false,

        child: Row(
          children: [

            /// PRICE INFO
            Expanded(
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment
                        .start,

                mainAxisSize:
                    MainAxisSize.min,

                children: [

                  Text(
                    course.isPurchased
                        ? 'Purchased'
                        : course.isFree
                            ? 'Free Course'
                            : 'Course Price',

                    style:
                        AppTextStyles
                            .caption,
                  ),

                  const SizedBox(
                    height: 4,
                  ),

                  Text(
                    course.isPurchased
                        ? 'Unlocked'
                        : course.isFree
                            ? 'Free'
                            : '₹${course.price.toStringAsFixed(0)}',

                    style:
                        AppTextStyles
                            .heading2
                            .copyWith(
                      color:
                          AppColors
                              .secondary,

                      fontSize: 18,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(
              width: AppSpacing.md,
            ),

            /// CTA BUTTON
            SizedBox(
              width: 190,

              child: PrimaryButton(
                title: _buttonTitle,

                isLoading:
                    isLoading,

                onPressed:
                    onPressed,
              ),
            ),
          ],
        ),
      ),
    );
  }
}