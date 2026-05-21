import 'package:flutter/material.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';

import '../../../course_details/data/models/content_model.dart';

class ResourcesTab
    extends StatelessWidget {

  const ResourcesTab({
    required this.content,
    super.key,
  });

  final ContentModel content;

  @override
  Widget build(BuildContext context) {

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

          /// HEADER
          Text(
            'Resources',

            style:
                AppTextStyles
                    .heading2
                    .copyWith(
              fontSize: 22,
            ),
          ),

          const SizedBox(
            height: 6,
          ),

          Text(
            'Everything related to this lesson in one place.',

            style:
                AppTextStyles
                    .bodyMedium,
          ),

          const SizedBox(
            height: AppSpacing.xl,
          ),

          /// DOWNLOAD
          _ResourceTile(
            icon:
                Icons.download_rounded,

            title:
                'Offline Download',

            subtitle:
                content.isDownloadable
                    ? 'Save lesson for offline learning'
                    : 'Offline download unavailable',

            enabled:
                content.isDownloadable,

            badge:
                content.isDownloadable
                    ? 'AVAILABLE'
                    : 'DISABLED',

            onTap:
                content.isDownloadable
                    ? () {

                        ScaffoldMessenger.of(
                          context,
                        ).showSnackBar(
                          const SnackBar(
                            content: Text(
                              'Download feature coming soon',
                            ),
                          ),
                        );
                      }
                    : null,
          ),

          const SizedBox(
            height: AppSpacing.md,
          ),

          /// NOTES
          _ResourceTile(
            icon:
                Icons.note_alt_outlined,

            title:
                'Class Notes',

            subtitle:
                content.isNotesAvailable
                    ? 'Quick revision notes available'
                    : 'Notes unavailable for this lesson',

            enabled:
                content.isNotesAvailable,

            badge:
                content.isNotesAvailable
                    ? 'AVAILABLE'
                    : 'DISABLED',

            onTap:
                content.isNotesAvailable
                    ? () {

                        ScaffoldMessenger.of(
                          context,
                        ).showSnackBar(
                          const SnackBar(
                            content: Text(
                              'Notes feature coming soon',
                            ),
                          ),
                        );
                      }
                    : null,
          ),

          const SizedBox(
            height: AppSpacing.md,
          ),

          /// BOOKMARKS
          _ResourceTile(
            icon:
                Icons.bookmark_border_rounded,

            title:
                'Bookmarks',

            subtitle:
                'Save important lessons and continue later',

            enabled: true,

            badge:
                'COMING SOON',

            onTap: () {

              ScaffoldMessenger.of(
                context,
              ).showSnackBar(
                const SnackBar(
                  content: Text(
                    'Bookmarks feature coming soon',
                  ),
                ),
              );
            },
          ),

          const SizedBox(
            height: AppSpacing.xl,
          ),

          /// UPCOMING FEATURES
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
                  children: [

                    Container(
                      width: 50,
                      height: 50,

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
                          16,
                        ),
                      ),

                      child: const Icon(
                        Icons.auto_awesome_rounded,

                        color:
                            AppColors.primary,
                      ),
                    ),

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
                            'More tools coming soon',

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
                            height: 4,
                          ),

                          Text(
                            'We are building a better learning experience.',

                            style:
                                AppTextStyles
                                    .caption,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                const SizedBox(
                  height: AppSpacing.lg,
                ),

                Wrap(
                  spacing: 10,
                  runSpacing: 10,

                  children: const [

                    _FeatureChip(
                      label:
                          'Revision Mode',
                    ),

                    _FeatureChip(
                      label:
                          'Bookmarks Sync',
                    ),

                    _FeatureChip(
                      label:
                          'Smart Notes',
                    ),

                    _FeatureChip(
                      label:
                          'Offline Access',
                    ),

                    _FeatureChip(
                      label:
                          'Reminders',
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ResourceTile
    extends StatelessWidget {

  const _ResourceTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.enabled,
    required this.badge,
    required this.onTap,
  });

  final IconData icon;

  final String title;

  final String subtitle;

  final bool enabled;

  final String badge;

  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {

    return InkWell(
      onTap: onTap,

      borderRadius:
          BorderRadius.circular(
        24,
      ),

      child: Container(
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
            24,
          ),

          border: Border.all(
            color:
                AppColors.border,
          ),
        ),

        child: Row(
          children: [

            /// ICON
            Container(
              width: 52,
              height: 52,

              decoration:
                  BoxDecoration(
                color:
                    enabled
                        ? AppColors
                            .primary
                            .withOpacity(
                      0.10,
                    )
                        : AppColors
                            .divider
                            .withOpacity(
                      0.5,
                    ),

                borderRadius:
                    BorderRadius.circular(
                  18,
                ),
              ),

              child: Icon(
                icon,

                color:
                    enabled
                        ? AppColors
                            .primary
                        : AppColors
                            .textLight,
              ),
            ),

            const SizedBox(
              width: AppSpacing.md,
            ),

            /// CONTENT
            Expanded(
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment
                        .start,

                children: [

                  Text(
                    title,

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
                    height: 6,
                  ),

                  Text(
                    subtitle,

                    style:
                        AppTextStyles
                            .bodyMedium
                            .copyWith(
                      height: 1.5,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(
              width: AppSpacing.sm,
            ),

            /// BADGE
            Container(
              padding:
                  const EdgeInsets.symmetric(
                horizontal: 10,
                vertical: 6,
              ),

              decoration:
                  BoxDecoration(
                color:
                    enabled
                        ? AppColors
                            .primary
                            .withOpacity(
                      0.10,
                    )
                        : AppColors
                            .divider
                            .withOpacity(
                      0.5,
                    ),

                borderRadius:
                    BorderRadius.circular(
                  100,
                ),
              ),

              child: Text(
                badge,

                style:
                    AppTextStyles
                        .caption
                        .copyWith(
                  color:
                      enabled
                          ? AppColors
                              .primary
                          : AppColors
                              .textLight,

                  fontWeight:
                      FontWeight
                          .w700,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FeatureChip
    extends StatelessWidget {

  const _FeatureChip({
    required this.label,
  });

  final String label;

  @override
  Widget build(BuildContext context) {

    return Container(
      padding:
          const EdgeInsets.symmetric(
        horizontal: 14,
        vertical: 10,
      ),

      decoration: BoxDecoration(
        color:
            AppColors.background,

        borderRadius:
            BorderRadius.circular(
          100,
        ),

        border: Border.all(
          color:
              AppColors.border,
        ),
      ),

      child: Text(
        label,

        style:
            AppTextStyles
                .caption
                .copyWith(
          color:
              AppColors
                  .textSecondary,

          fontWeight:
              FontWeight.w600,
        ),
      ),
    );
  }
}