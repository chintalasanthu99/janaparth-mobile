import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/app_routes.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_text_styles.dart';

import '../../data/models/home_course_model.dart';

class CourseCard extends StatelessWidget {
  const CourseCard({
    required this.course,
    super.key,
  });

  final HomeCourseModel course;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        context.push(
          '${AppRoutes.courseDetails}/${course.id}',
        );
      },

      child: Container(
        width: 170,
        margin: const EdgeInsets.only(
          right: 12,
        ),
        padding: const EdgeInsets.all(8),

        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius:
              BorderRadius.circular(16),
          border: Border.all(
            color: AppColors.divider,
          ),
        ),

        child: Row(
          crossAxisAlignment:
              CrossAxisAlignment.start,

          children: [

           /// IMAGE
ClipRRect(
  borderRadius:
      BorderRadius.circular(10),

  child: SizedBox(
    width: 58,
    height: 70,

    child:
        course.thumbnailUrl.isNotEmpty
            ? Image.network(
                course.thumbnailUrl,
                fit: BoxFit.cover,
              )
            : Container(
                decoration:
                    const BoxDecoration(
                  gradient:
                      LinearGradient(
                    colors: [
                      Color(0xFF0F5B3A),
                      Color(0xFF1B7A50),
                    ],
                  ),
                ),

                child: Center(
                  child: Padding(
                    padding:
                        const EdgeInsets
                            .all(6),

                    child: Text(
                      course.title,
                      maxLines: 2,
                      overflow:
                          TextOverflow
                              .ellipsis,

                      textAlign:
                          TextAlign.center,

                      style:
                          const TextStyle(
                        color:
                            Colors.white,
                        fontWeight:
                            FontWeight.w700,
                        fontSize: 11,
                      ),
                    ),
                  ),
                ),
              ),
  ),
),

            const SizedBox(width: 10),

            /// CONTENT
            Expanded(
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,

                children: [

                  Text(
                    course.title,
                    maxLines: 2,
                    overflow:
                        TextOverflow.ellipsis,
                    style:
                        AppTextStyles.bodyLarge
                            .copyWith(
                      fontSize: 13,
                      fontWeight:
                          FontWeight.w700,
                    ),
                  ),

                  const SizedBox(height: 4),

                 Text(
  course.shortDescription,
  maxLines: 1,
  overflow: TextOverflow.ellipsis,
  style: AppTextStyles.caption,
),

                  const SizedBox(height: 8),

                  Row(
                    children: [

                    Text(
  course.isFree
      ? 'Free'
      : '₹${course.price.toInt()}',

  style:
      AppTextStyles.bodyLarge
          .copyWith(
    fontSize: 14,
    color: AppColors.secondary,
    fontWeight: FontWeight.w700,
  ),
),

                      const Spacer(),

                      const Icon(
                        Icons.star_rounded,
                        color:
                            AppColors.primary,
                        size: 14,
                      ),

                      const SizedBox(width: 2),

                     Text(
  course.rating.toStringAsFixed(1),

  style:
      AppTextStyles.caption,
),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}