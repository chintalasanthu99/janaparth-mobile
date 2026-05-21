import 'package:flutter/material.dart';

import '../../../home/data/models/home_course_model.dart';
import '../../../home/presentation/widgets/course_card.dart';

class SearchCourseList
    extends StatelessWidget {
  const SearchCourseList({
    required this.courses,
    required this.scrollController,
    required this.isLoadingMore,
    super.key,
  });

  final List<HomeCourseModel>
  courses;

  final ScrollController
  scrollController;

  final bool isLoadingMore;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      controller: scrollController,
      padding:
      const EdgeInsets.all(16),
      itemCount:
      courses.length +
          (isLoadingMore ? 1 : 0),
      itemBuilder: (context, index) {

        if (index >= courses.length) {
          return const Padding(
            padding:
            EdgeInsets.all(16),
            child: Center(
              child:
              CircularProgressIndicator(),
            ),
          );
        }

        return Padding(
          padding:
          const EdgeInsets.only(
            bottom: 16,
          ),
          child: SizedBox(
            height: 100,
            child: CourseCard(
              course:
              courses[index],
            ),
          ),
        );
      },
    );
  }
}