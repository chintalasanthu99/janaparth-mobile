import 'package:flutter/material.dart';

import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';

import '../../data/models/content_model.dart';
import '../../data/models/section_model.dart';

import 'section_card.dart';

class CourseContentSection
    extends StatelessWidget {

  const CourseContentSection({
    required this.courseId,
    required this.courseTitle,
    required this.contents,
    required this.onContentTap,
    super.key,
  });

  final String courseId;

  final String courseTitle;

  final List<SectionModel>
      contents;

  final ValueChanged<
      ContentModel>
  onContentTap;

  int get _totalLessons {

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
            CrossAxisAlignment.start,

        children: [

          Row(
            children: [

              Expanded(
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment
                          .start,

                  children: [

                    Text(
                      'Syllabus',

                      style:
                          AppTextStyles
                              .heading2,
                    ),

                    const SizedBox(
                      height: 4,
                    ),

                    Text(
                      '${
                          contents.length
                      } sections • '
                      '$_totalLessons lessons',

                      style:
                          AppTextStyles
                              .bodyMedium,
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(
            height: 20,
          ),

          ListView.builder(
            shrinkWrap: true,

            physics:
                const NeverScrollableScrollPhysics(),

            itemCount:
                contents.length,

            itemBuilder:
                (context, index) {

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