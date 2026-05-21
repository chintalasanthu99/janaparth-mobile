import 'package:academy/features/course_details/data/models/content_model.dart';
import 'package:flutter/material.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';

import '../../data/models/section_model.dart';

import 'section_card.dart';

class CourseContentSection
    extends StatelessWidget {

  const CourseContentSection({
    required this.contents,
     required this.onContentTap,
    super.key,
  });

  final List<SectionModel>
      contents;
 final ValueChanged<ContentModel> onContentTap;

  int get _totalTopics {

    int total = 0;

    for (final section
        in contents) {

      total +=
          section.topics.length;
    }

    return total;
  }

  int get _totalContents {

    int total = 0;

    for (final section
        in contents) {

      for (final topic
          in section.topics) {

        total +=
            topic.contents.length;
      }
    }

    return total;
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

          /// HEADER
          Row(
            children: [

              Expanded(
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment
                          .start,

                  children: [

                    Text(
                      'Course Curriculum',

                      style:
                          AppTextStyles
                              .heading2
                              .copyWith(
                        fontSize: 24,
                      ),
                    ),

                    const SizedBox(
                      height: 6,
                    ),

                    Text(
                      '${
                          contents.length
                      } sections • '
                      '$_totalTopics topics • '
                      '$_totalContents lessons',

                      style:
                          AppTextStyles
                              .bodyMedium,
                    ),
                  ],
                ),
              ),

              Container(
                padding:
                    const EdgeInsets.all(
                  12,
                ),

                decoration:
                    BoxDecoration(
                  color:
                      AppColors.primary
                          .withValues(
                    alpha: 0.12,
                  ),

                  borderRadius:
                      BorderRadius.circular(
                    16,
                  ),
                ),

                child: Icon(
                  Icons.menu_book_rounded,
                  color:
                      AppColors.primary,
                ),
              ),
            ],
          ),

          const SizedBox(
            height: AppSpacing.xl,
          ),

          /// SECTION LIST
          ListView.builder(
            shrinkWrap: true,

            physics:
                const NeverScrollableScrollPhysics(),

            itemCount:
                contents.length,

            itemBuilder:
                (
                  context,
                  index,
                ) {

              return SectionCard(
                section:
                    contents[index],

                onContentTap:
                    onContentTap,
              );
            },
          ),
        ],
      ),
    );
  }
}