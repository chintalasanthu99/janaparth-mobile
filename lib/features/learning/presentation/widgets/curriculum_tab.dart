


import 'package:flutter/material.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';

import '../../../course_details/data/models/content_model.dart';
import '../../../course_details/data/models/section_model.dart';

class CurriculumTab
    extends StatefulWidget {

  const CurriculumTab({
    required this.sections,
    required this.selectedContentId,
    required this.onSelectContent,
    super.key,
  });

  final List<SectionModel>
      sections;

  final String
      selectedContentId;

  final ValueChanged<
      ContentModel>
      onSelectContent;

  @override
  State<CurriculumTab>
  createState() =>
      _CurriculumTabState();
}

class _CurriculumTabState
    extends State<
        CurriculumTab> {

  String?
      _expandedSectionId;

  @override
  void initState() {
    super.initState();

    if (widget.sections
        .isNotEmpty) {

      _expandedSectionId =
          widget
              .sections[0]
              .sectionId;
    }
  }

  void _toggleSection(
    String sectionId,
  ) {

    setState(() {

      if (_expandedSectionId ==
          sectionId) {

        _expandedSectionId =
            null;

        return;
      }

      _expandedSectionId =
          sectionId;
    });
  }

  @override
  Widget build(
    BuildContext context,
  ) {

    return ListView.builder(
      padding:
          const EdgeInsets.fromLTRB(
        AppSpacing.lg,
        AppSpacing.md,
        AppSpacing.lg,
        AppSpacing.xl,
      ),

      itemCount:
          widget.sections.length,

      itemBuilder: (
        context,
        index,
      ) {

        final section =
            widget.sections[
                index];

        return _SectionBlock(
          section: section,

          expanded:
              _expandedSectionId ==
                  section.sectionId,

          onToggle:
              () =>
                  _toggleSection(
            section.sectionId,
          ),

          selectedContentId:
              widget
                  .selectedContentId,

          onSelectContent:
              widget
                  .onSelectContent,
        );
      },
    );
  }
}

class _SectionBlock
    extends StatelessWidget {

  const _SectionBlock({
    required this.section,
    required this.expanded,
    required this.onToggle,
    required this.selectedContentId,
    required this.onSelectContent,
  });

  final SectionModel section;

  final bool expanded;

  final VoidCallback
      onToggle;

  final String
      selectedContentId;

  final ValueChanged<
      ContentModel>
      onSelectContent;

  int get _lessonCount {

    int total = 0;

    for (final topic
        in section.topics) {

      total +=
          topic.contents.length;
    }

    return total;
  }

  @override
  Widget build(
    BuildContext context,
  ) {

    return Column(
      crossAxisAlignment:
          CrossAxisAlignment
              .start,

      children: [

        /// SECTION HEADER
        InkWell(
          onTap: onToggle,

          borderRadius:
              BorderRadius.circular(
            16,
          ),

          child: Padding(
            padding:
                const EdgeInsets.only(
              bottom:
                  AppSpacing.xs,
            ),

            child: Row(
              children: [

                Expanded(
                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment
                            .start,

                    children: [

                      Text(
                        section
                            .sectionTitle,

                        style:
                            AppTextStyles
                                .title.copyWith(
                  color:
                      AppColors
                          .textPrimary,

                  fontSize: 16,
                  fontWeight: FontWeight.normal
                ),
                      ),

                      const SizedBox(
                        height: 4,
                      ),

                      Text(
                        '$_lessonCount lessons',

                        style:
                            AppTextStyles
                                .caption,
                      ),
                    ],
                  ),
                ),

                AnimatedRotation(
                  turns:
                      expanded
                          ? 0.5
                          : 0,

                  duration:
                      const Duration(
                    milliseconds:
                        250,
                  ),

                  child: Icon(
                    Icons
                        .keyboard_arrow_down_rounded,

                    color:
                        AppColors
                            .textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ),

        /// LESSONS
        if (expanded)
          Column(
            children: section
                .topics
                .expand(
              (topic) {

                return topic
                    .contents
                    .map(
                  (
                    content,
                  ) {

                    final selected =
                        content.id ==
                            selectedContentId;

                    return _LessonRow(
                      content:
                          content,

                      selected:
                          selected,

                      isPurchased:
                          !content
                              .isLocked,

                      onTap:
                          () {

                        onSelectContent(
                          content,
                        );
                      },

                      onLockedTap:
                          () {

                        ScaffoldMessenger.of(
                          context,
                        ).showSnackBar(
                          const SnackBar(
                            content:
                                Text(
                              'Purchase course to unlock this lesson',
                            ),
                          ),
                        );
                      },
                    );
                  },
                );
              },
            ).toList(),
          ),

        const Padding(
          padding:
              EdgeInsets.symmetric(
            vertical:
                AppSpacing.lg,
          ),

          child: Divider(
            height: 1,
            color:
                AppColors.divider,
          ),
        ),
      ],
    );
  }
}

class _LessonRow
    extends StatelessWidget {

  const _LessonRow({
    required this.content,
    required this.selected,
    required this.isPurchased,
    required this.onTap,
    required this.onLockedTap,
  });

  final ContentModel content;

  final bool selected;

  final bool isPurchased;

  final VoidCallback?
      onTap;

  final VoidCallback
      onLockedTap;

  bool get _isAccessible {

    if (content.isDemo) {
      return true;
    }

    if (isPurchased) {
      return true;
    }

    return !content.isLocked;
  }

  IconData get _icon {

    switch (content.type) {

      case 'VIDEO':
        return Icons
            .play_circle_outline_rounded;

      case 'PDF':
        return Icons
            .picture_as_pdf_outlined;

      case 'TEST':
        return Icons
            .quiz_outlined;

      default:
        return Icons
            .insert_drive_file_outlined;
    }
  }

  @override
  Widget build(
    BuildContext context,
  ) {

    return InkWell(
      onTap:
          _isAccessible
              ? onTap
              : onLockedTap,

      borderRadius:
          BorderRadius.circular(
        16,
      ),

      child: Container(
        padding:
            const EdgeInsets.symmetric(
          horizontal:
              AppSpacing.md,
          vertical: 14,
        ),

        margin:
            const EdgeInsets.only(
          bottom:
              AppSpacing.sm,
        ),

        decoration:
            BoxDecoration(
          color:
              selected
                  ? AppColors
                      .primary
                      .withOpacity(
                      0.08,
                    )
                  : Colors
                      .transparent,

          borderRadius:
              BorderRadius.circular(
            16,
          ),
        ),

        child: Row(
          crossAxisAlignment:
              CrossAxisAlignment
                  .start,

          children: [

            /// ACTIVE INDICATOR
            Container(
              width: 3,
              height: 42,

              decoration:
                  BoxDecoration(
                color:
                    selected
                        ? AppColors
                            .primary
                        : Colors
                            .transparent,

                borderRadius:
                    BorderRadius.circular(
                  100,
                ),
              ),
            ),

            const SizedBox(
              width: 14,
            ),

            /// ICON
            Icon(
              _isAccessible
                  ? _icon
                  : Icons
                      .lock_outline,

              size: 22,

              color:
                  !_isAccessible
                      ? AppColors
                          .textLight
                      : selected
                          ? AppColors
                              .primary
                          : AppColors
                              .textSecondary,
            ),

            const SizedBox(
              width: 14,
            ),

            /// CONTENT
            Expanded(
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment
                        .start,

                children: [

                  Text(
                    content.title,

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
                              .w600,

                      color:
                          _isAccessible
                              ? AppColors
                                  .textPrimary
                              : AppColors
                                  .textSecondary,
                    ),
                  ),

                  const SizedBox(
                    height: 4,
                  ),

                  Row(
                    children: [

                      Text(
                        _isAccessible
                            ? content
                                .type
                            : 'Locked lesson',

                        style:
                            AppTextStyles
                                .caption,
                      ),

                      if (content
                              .durationInMinutes !=
                          null) ...[

                        const Text(
                          ' • ',

                          style:
                              TextStyle(
                            color:
                                AppColors
                                    .textLight,
                          ),
                        ),

                        Text(
                          '${content.durationInMinutes} mins',

                          style:
                              AppTextStyles
                                  .caption,
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ),

            /// DEMO BADGE
            if (content.isDemo)
              Container(
                padding:
                    const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),

                decoration:
                    BoxDecoration(
                  color:
                      AppColors
                          .success
                          .withOpacity(
                        0.10,
                      ),

                  borderRadius:
                      BorderRadius.circular(
                    100,
                  ),
                ),

                child: Text(
                  'DEMO',

                  style:
                      AppTextStyles
                          .caption
                          .copyWith(
                    color:
                        AppColors
                            .success,

                    fontWeight:
                        FontWeight
                            .w700,
                  ),
                ),
              ),

            /// LOCKED BADGE
            if (!_isAccessible)
              Container(
                margin:
                    const EdgeInsets.only(
                  left: 8,
                ),

                padding:
                    const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),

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
                    100,
                  ),
                ),

                child: Text(
                  'UNLOCK',

                  style:
                      AppTextStyles
                          .caption
                          .copyWith(
                    color:
                        AppColors
                            .primary,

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