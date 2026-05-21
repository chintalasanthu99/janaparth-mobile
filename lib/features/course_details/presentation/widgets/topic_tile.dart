import 'package:flutter/material.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';

import '../../data/models/topic_model.dart';

import 'content_tile.dart';

import '../../data/models/content_model.dart';

class TopicTile
    extends StatelessWidget {

  const TopicTile({
    required this.topic,
    required this.onContentTap,
    super.key,
  });

  final TopicModel topic;
  final ValueChanged<ContentModel>
    onContentTap;

  @override
  Widget build(BuildContext context) {

    return Padding(
      padding:
          const EdgeInsets.only(
        bottom: AppSpacing.lg,
      ),

      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment
                .start,

        children: [

          /// TOPIC TITLE
          Padding(
            padding:
                const EdgeInsets.only(
              bottom: 12,
            ),

            child: Row(
              children: [

                Container(
                  width: 8,
                  height: 8,

                  decoration:
                      const BoxDecoration(
                    color:
                        AppColors.primary,
                    shape:
                        BoxShape.circle,
                  ),
                ),

                const SizedBox(
                  width: 10,
                ),

                Expanded(
                  child: Text(
                    topic.topicTitle,

                    style:
                        AppTextStyles
                            .bodyLarge
                            .copyWith(
                      fontWeight:
                          FontWeight
                              .w700,
                    ),
                  ),
                ),
              ],
            ),
          ),

          /// CONTENTS
          Column(
            children:
                topic.contents.map(
              (content) {

                return Padding(
                  padding:
                      const EdgeInsets.only(
                    bottom: 10,
                  ),

                  child: ContentTile(
  content: content,

  onTap: () {

    onContentTap(content);
  },
),
                );
              },
            ).toList(),
          ),
        ],
      ),
    );
  }
}