import 'package:flutter/material.dart';

import 'package:go_router/go_router.dart';

import '../../../../app/router/app_routes.dart';

import '../../../../app/di/service_locator.dart';

import '../../../course_details/domain/repositories/course_details_repository.dart';

import '../../../course_details/data/models/content_model.dart';

class LearningLauncher {

  LearningLauncher._();

  static Future<void> openLearning({
    required BuildContext context,
    required String courseId,
    required String courseTitle,
  }) async {

    try {

      final repository =
          sl<CourseDetailsRepository>();

      final sections =
          await repository
              .getCourseContent(
        courseId,
      );

      ContentModel?
          firstContent;

      for (final section
          in sections) {

        for (final topic
            in section.topics) {

          for (final content
              in topic.contents) {

            final accessible =
                content.isDemo ||
                    !content.isLocked;

            if (accessible) {

              firstContent =
                  content;

              break;
            }
          }
        }
      }

      if (firstContent == null) {

        ScaffoldMessenger.of(
          context,
        ).showSnackBar(
          const SnackBar(
            content: Text(
              'No accessible lessons found',
            ),
          ),
        );

        return;
      }

      if (!context.mounted) {
        return;
      }

      context.push(
        '${AppRoutes.learning}/$courseId',

        extra: {
          'content':
              firstContent,

          'sections':
              sections,

          'courseTitle':
              courseTitle,
        },
      );

    } catch (e) {

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(
        SnackBar(
          content: Text(
            e.toString(),
          ),
        ),
      );
    }
  }
}