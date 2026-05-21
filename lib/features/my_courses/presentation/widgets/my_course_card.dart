import 'package:flutter/material.dart';

import 'package:academy/features/my_courses/presentation/helpers/learning_launcher.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';

import '../../data/models/my_course_model.dart';

class MyCourseCard
    extends StatelessWidget {

  const MyCourseCard({
    required this.course,
    super.key,
  });

  final MyCourseModel course;

  @override
  Widget build(BuildContext context) {

    return InkWell(
      borderRadius:
          BorderRadius.circular(
        24,
      ),

      onTap: () {

        LearningLauncher
            .openLearning(
          context: context,

          courseId:
              course.courseId,

          courseTitle:
              course.courseTitle,
        );
      },

      child: Container(
        padding:
            const EdgeInsets.all(
          AppSpacing.md,
        ),

        decoration: BoxDecoration(
          color:
              AppColors.surface,

          borderRadius:
              BorderRadius.circular(
            24,
          ),
        ),

        child: Row(
          crossAxisAlignment:
              CrossAxisAlignment.start,

          children: [

            /// THUMBNAIL
            ClipRRect(
              borderRadius:
                  BorderRadius.circular(
                18,
              ),

              child: SizedBox(
                width: 120,
                height: 90,

                child: Image.network(
                  course.thumbnailUrl ??
                      '',

                  fit: BoxFit.cover,

                  errorBuilder:
                      (
                        context,
                        error,
                        stackTrace,
                      ) {

                    return Container(
                      color:
                          AppColors.divider,

                      child:
                          const Center(
                        child: Icon(
                          Icons
                              .school_outlined,

                          color:
                              AppColors
                                  .textLight,
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),

            const SizedBox(
              width: AppSpacing.md,
            ),

            /// CONTENT
            Expanded(
              child: SizedBox(
                height: 90,

                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment
                          .start,

                  children: [

                    /// BADGE
                    Container(
                      padding:
                          const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),

                      decoration:
                          BoxDecoration(
                        color:
                            AppColors
                                .secondary
                                .withOpacity(
                          0.10,
                        ),

                        borderRadius:
                            BorderRadius.circular(
                          100,
                        ),
                      ),

                      child: Text(
                        'ENROLLED',

                        style:
                            AppTextStyles
                                .caption
                                .copyWith(
                          color:
                              AppColors
                                  .secondary,

                          fontWeight:
                              FontWeight
                                  .w700,
                        ),
                      ),
                    ),

                    const SizedBox(
                      height: 10,
                    ),

                    /// TITLE
                    Expanded(
                      child: Text(
                        course.courseTitle,

                        maxLines: 2,

                        overflow:
                            TextOverflow
                                .ellipsis,

                        style:
                            AppTextStyles
                                .bodyLarge
                                .copyWith(
                          fontWeight:
                              FontWeight
                                  .w700,

                          height: 1.35,
                        ),
                      ),
                    ),

                    const SizedBox(
                      height: 10,
                    ),

                    /// FOOTER
                    Row(
                      children: [

                        Expanded(
                          child: ClipRRect(
                            borderRadius:
                                BorderRadius.circular(
                              100,
                            ),

                            child:
                                LinearProgressIndicator(
                              value: 0.25,

                              minHeight: 6,

                              backgroundColor:
                                  AppColors
                                      .divider,

                              valueColor:
                                  const AlwaysStoppedAnimation(
                                AppColors
                                    .primary,
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(
                          width: 10,
                        ),

                        Text(
                          '25%',

                          style:
                              AppTextStyles
                                  .caption
                                  .copyWith(
                            color:
                                AppColors
                                    .secondary,

                            fontWeight:
                                FontWeight
                                    .w700,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}