// import 'package:flutter/material.dart';
import 'package:academy/features/home/data/models/course_query_params.dart';
import 'package:go_router/go_router.dart';

import 'app_routes.dart';

import '../../features/auth/presentation/pages/splash_page.dart';

import '../../features/auth/presentation/pages/onboarding_page.dart';
import '../../features/auth/presentation/pages/phone_login_page.dart';
import '../../features/auth/presentation/pages/otp_verification_page.dart';
import '../../features/main/presentation/pages/main_shell_page.dart';
import '../../features/search/presentation/pages/search_page.dart';
import '../../features/course_details/presentation/pages/course_details_page.dart';
import '../../features/learning/presentation/pages/learning_page.dart';

import '../../features/course_details/data/models/content_model.dart';

import '../../features/course_details/data/models/section_model.dart';

class AppRouter {
  AppRouter._();

  static final GoRouter router = GoRouter(
    initialLocation: AppRoutes.splash,
    routes: [
      GoRoute(
        path: AppRoutes.splash,
        builder: (context, state) {
          return const SplashPage();
        },
      ),

      GoRoute(
        path: AppRoutes.onboarding,
        builder: (context, state) {
          return const OnboardingPage();
        },
      ),

      GoRoute(
        path: AppRoutes.login,
        builder: (context, state) {
          return const PhoneLoginPage();
        },
      ),

      GoRoute(
        path: AppRoutes.otp,
        builder: (context, state) {
          return const OtpVerificationPage();
        },
      ),
      GoRoute(
        path: AppRoutes.home,
        builder: (context, state) {
          return const MainShellPage();
        },
      ),

      GoRoute(
        path: AppRoutes.search,
        builder: (context, state) {
         final extra =
    state.extra
        as CourseQueryParams?;

return SearchPage(
  initialParams:
      extra ??
      const CourseQueryParams(),
);
        },
      ),

      GoRoute(
        path:
        '${AppRoutes.courseDetails}/:courseId',
        builder: (context, state) {

          final String courseId =
          state.pathParameters[
          'courseId']!;

          return CourseDetailsPage(
            courseId: courseId,
          );
        },
      ),

      GoRoute(
  path:
      '${AppRoutes.learning}/:courseId',

  builder: (context, state) {

    final String courseId =
        state.pathParameters[
            'courseId']!;

    final extra =
        state.extra
            as Map<String, dynamic>;

    return LearningPage(
      courseId: courseId,

      initialContent:
          extra['content']
              as ContentModel,

      sections:
          extra['sections']
              as List<SectionModel>,

      courseTitle:
          extra['courseTitle']
              as String,
    );
  },
),
    ],
  );
}