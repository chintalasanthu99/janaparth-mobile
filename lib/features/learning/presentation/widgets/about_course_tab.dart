import 'package:flutter/material.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';

import '../../../course_details/data/models/content_model.dart';

class AboutCourseTab
    extends StatelessWidget {

  const AboutCourseTab({
    required this.courseTitle,
    required this.content,
    super.key,
  });

  final String courseTitle;

  final ContentModel content;

  @override
  Widget build(BuildContext context) {

    final bool accessible =
        content.isDemo ||
            !content.isLocked;

    return SingleChildScrollView(
      padding:
          const EdgeInsets.fromLTRB(
        AppSpacing.lg,
        AppSpacing.lg,
        AppSpacing.lg,
        120,
      ),

      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,

        children: [

          /// COURSE HEADER
          Container(
            width: double.infinity,

            padding:
                const EdgeInsets.all(
              AppSpacing.lg,
            ),

            decoration: BoxDecoration(
              color:
                  AppColors.surface,

              borderRadius:
                  BorderRadius.circular(
                28,
              ),

              border: Border.all(
                color:
                    AppColors.border,
              ),
            ),

            child: Row(
              crossAxisAlignment:
                  CrossAxisAlignment.start,

              children: [

                Container(
                  width: 58,
                  height: 58,

                  decoration:
                      BoxDecoration(
                    color:
                        AppColors
                            .primary
                            .withOpacity(
                      0.10,
                    ),

                    borderRadius:
                        BorderRadius.circular(
                      18,
                    ),
                  ),

                  child: const Icon(
                    Icons.school_rounded,

                    color:
                        AppColors.primary,

                    size: 28,
                  ),
                ),

                const SizedBox(
                  width: AppSpacing.md,
                ),

                Expanded(
                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment
                            .start,

                    children: [

                      Text(
                        'Course',

                        style:
                            AppTextStyles
                                .caption,
                      ),

                      const SizedBox(
                        height: 6,
                      ),

                      Text(
                        courseTitle,

                        style:
                            AppTextStyles
                                .heading2
                                .copyWith(
                          fontSize: 24,
                          height: 1.3,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(
            height: AppSpacing.xl,
          ),

          /// CURRENT LESSON
          Row(
            children: [

              Text(
                'Current Lesson',

                style:
                    AppTextStyles
                        .heading2
                        .copyWith(
                  fontSize: 20,
                ),
              ),

              const Spacer(),

              if (content.isDemo)
                _badge(
                  title: 'DEMO',
                  color:
                      AppColors.success,
                ),

              if (!accessible)
                Padding(
                  padding:
                      const EdgeInsets.only(
                    left: 8,
                  ),

                  child: _badge(
                    title: 'LOCKED',
                    color:
                        AppColors
                            .primary,
                  ),
                ),
            ],
          ),

          const SizedBox(
            height: AppSpacing.md,
          ),

          /// LESSON CARD
          Container(
            width: double.infinity,

            padding:
                const EdgeInsets.all(
              AppSpacing.lg,
            ),

            decoration: BoxDecoration(
              color:
                  AppColors.surface,

              borderRadius:
                  BorderRadius.circular(
                28,
              ),

              border: Border.all(
                color:
                    AppColors.border,
              ),
            ),

            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment
                      .start,

              children: [

                Row(
                  crossAxisAlignment:
                      CrossAxisAlignment
                          .start,

                  children: [

                    _typeIcon(),

                    const SizedBox(
                      width:
                          AppSpacing.md,
                    ),

                    Expanded(
                      child: Column(
                        crossAxisAlignment:
                            CrossAxisAlignment
                                .start,

                        children: [

                          Text(
                            content.title,

                            style:
                                AppTextStyles
                                    .title
                                    .copyWith(
                              height: 1.4,
                            ),
                          ),

                          const SizedBox(
                            height: 8,
                          ),

                          Row(
                            children: [

                              _metaText(
                                content.type,
                              ),

                              if (content
                                      .durationInMinutes !=
                                  null)
                                _metaText(
                                  '${content.durationInMinutes} mins',
                                ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                if (content
                    .description
                    .isNotEmpty) ...[

                  const SizedBox(
                    height:
                        AppSpacing.xl,
                  ),

                  Text(
                    'Description',

                    style:
                        AppTextStyles
                            .bodyLarge
                            .copyWith(
                      fontWeight:
                          FontWeight
                              .w700,
                    ),
                  ),

                  const SizedBox(
                    height: 10,
                  ),

                  Text(
                    content.description,

                    style:
                        AppTextStyles
                            .bodyMedium
                            .copyWith(
                      height: 1.7,
                    ),
                  ),
                ],
              ],
            ),
          ),

          const SizedBox(
            height: AppSpacing.xl,
          ),

          /// DETAILS
          Text(
            'Lesson Details',

            style:
                AppTextStyles
                    .heading2
                    .copyWith(
              fontSize: 20,
            ),
          ),

          const SizedBox(
            height: AppSpacing.md,
          ),

          _detailRow(
            icon:
                Icons.lock_open_rounded,

            title: 'Access',

            value:
                accessible
                    ? 'Unlocked'
                    : 'Locked',
          ),

          _divider(),

          _detailRow(
            icon:
                Icons.download_rounded,

            title: 'Download',

            value:
                content
                        .isDownloadable
                    ? 'Available'
                    : 'Unavailable',
          ),

          _divider(),

          _detailRow(
            icon:
                Icons.note_alt_outlined,

            title: 'Notes',

            value:
                content
                        .isNotesAvailable
                    ? 'Available'
                    : 'Unavailable',
          ),
        ],
      ),
    );
  }

  Widget _typeIcon() {

    IconData icon;

    switch (content.type) {

      case 'VIDEO':
        icon =
            Icons.play_circle_fill_rounded;
        break;

      case 'PDF':
        icon =
            Icons.picture_as_pdf_rounded;
        break;

      case 'TEST':
        icon =
            Icons.quiz_rounded;
        break;

      default:
        icon =
            Icons.insert_drive_file_rounded;
    }

    return Container(
      width: 54,
      height: 54,

      decoration: BoxDecoration(
        color:
            AppColors.primary
                .withOpacity(
          0.10,
        ),

        borderRadius:
            BorderRadius.circular(
          18,
        ),
      ),

      child: Icon(
        icon,
        color:
            AppColors.primary,
        size: 28,
      ),
    );
  }

  Widget _metaText(
    String text,
  ) {

    return Padding(
      padding:
          const EdgeInsets.only(
        right: 14,
      ),

      child: Text(
        text,

        style:
            AppTextStyles
                .caption
                .copyWith(
          fontWeight:
              FontWeight.w600,
        ),
      ),
    );
  }

  Widget _badge({
    required String title,
    required Color color,
  }) {

    return Container(
      padding:
          const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 6,
      ),

      decoration: BoxDecoration(
        color:
            color.withOpacity(
          0.10,
        ),

        borderRadius:
            BorderRadius.circular(
          100,
        ),
      ),

      child: Text(
        title,

        style:
            AppTextStyles
                .caption
                .copyWith(
          color: color,
          fontWeight:
              FontWeight.w700,
        ),
      ),
    );
  }

  Widget _detailRow({
    required IconData icon,
    required String title,
    required String value,
  }) {

    return Padding(
      padding:
          const EdgeInsets.symmetric(
        vertical: 18,
      ),

      child: Row(
        children: [

          Container(
            width: 42,
            height: 42,

            decoration:
                BoxDecoration(
              color:
                  AppColors
                      .primary
                      .withOpacity(
                0.08,
              ),

              borderRadius:
                  BorderRadius.circular(
                14,
              ),
            ),

            child: Icon(
              icon,

              size: 20,

              color:
                  AppColors.primary,
            ),
          ),

          const SizedBox(
            width: AppSpacing.md,
          ),

          Expanded(
            child: Text(
              title,

              style:
                  AppTextStyles
                      .bodyLarge
                      .copyWith(
                fontWeight:
                    FontWeight.w600,
              ),
            ),
          ),

          Text(
            value,

            style:
                AppTextStyles
                    .bodyMedium
                    .copyWith(
              fontWeight:
                  FontWeight.w600,

              color:
                  AppColors
                      .textPrimary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _divider() {

    return Container(
      height: 1,
      color: AppColors.divider,
    );
  }
}