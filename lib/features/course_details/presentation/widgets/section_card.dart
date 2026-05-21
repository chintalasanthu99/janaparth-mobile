import 'package:academy/features/course_details/data/models/content_model.dart';
import 'package:flutter/material.dart';

import '../../../../app/theme/app_colors.dart';
// import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';

import '../../data/models/section_model.dart';

import 'topic_tile.dart';

class SectionCard
    extends StatefulWidget {

  const SectionCard({
    required this.section,
    required this.onContentTap,
    super.key,
  });

  final SectionModel section;
  final ValueChanged<ContentModel> onContentTap;

  @override
  State<SectionCard>
      createState() =>
          _SectionCardState();
}

class _SectionCardState
    extends State<SectionCard> {

  bool _expanded = false;

  int get _totalLessons {

    int total = 0;

    for (final topic
        in widget.section.topics) {

      total +=
          topic.contents.length;
    }

    return total;
  }

  @override
  Widget build(BuildContext context) {

    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,

        borderRadius:
            BorderRadius.circular(
          18,
        ),

        border: Border.all(
          color:
              AppColors.border,
        ),
      ),

      child: Column(
        children: [

          InkWell(
            borderRadius:
                BorderRadius.circular(
              18,
            ),

            onTap: () {

              setState(() {
                _expanded =
                    !_expanded;
              });
            },

            child: Padding(
              padding:
                  const EdgeInsets.all(
                18,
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
                          widget.section
                              .sectionTitle,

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
                          '${widget.section.topics.length} topics • '
                          '$_totalLessons lessons',

                          style:
                              AppTextStyles
                                  .caption,
                        ),
                      ],
                    ),
                  ),

                  Icon(
                    _expanded
                        ? Icons
                            .remove
                        : Icons.add,

                    color:
                        AppColors
                            .textSecondary,
                  ),
                ],
              ),
            ),
          ),

          if (_expanded)
            Padding(
              padding:
                  const EdgeInsets.only(
                left: 18,
                right: 18,
                bottom: 18,
              ),

              child: Column(
                children:
                    widget.section.topics
                        .map(
                  (topic) {

                    return TopicTile(
                      topic: topic,
                      onContentTap:
                          widget.onContentTap,
                    );
                  },
                ).toList(),
              ),
            ),
        ],
      ),
    );
  }
}