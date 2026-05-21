import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/di/service_locator.dart';
import '../../../../app/router/app_routes.dart';
import '../../../../app/theme/app_spacing.dart';

import '../../../../core/storage/secure_storage_service.dart';
import '../../../../core/widgets/primary_button.dart';

import '../models/onboarding_item_model.dart';

import '../widgets/onboarding_content.dart';
import '../widgets/onboarding_indicator.dart';

class OnboardingPage
    extends StatefulWidget {

  const OnboardingPage({
    super.key,
  });

  @override
  State<OnboardingPage> createState() =>
      _OnboardingPageState();
}

class _OnboardingPageState
    extends State<OnboardingPage> {

  static const String
  onboardingCompletedKey =
      'onboarding_completed';

  final PageController
  _pageController =
  PageController();

  int _currentPage = 0;

  late final List<
      OnboardingItemModel>
  _items;

  @override
  void initState() {
    super.initState();

    _items = [

      OnboardingItemModel(
        title:
        'Prepare for Government Exams',

        description:
        'Access structured courses with PDFs and video lectures.',

        image:
        'assets/images/onboarding_1.png',
      ),

      OnboardingItemModel(
        title:
        'Track Your Learning Progress',

        description:
        'Monitor course completion and stay consistent.',

        image:
        'assets/images/onboarding_2.png',
      ),

      OnboardingItemModel(
        title:
        'Unlock Premium Courses',

        description:
        'Get access to complete premium preparation content.',

        image:
        'assets/images/onboarding_3.png',
      ),
    ];
  }

  bool get _isLastPage {

    return _currentPage ==
        _items.length - 1;
  }

  Future<void>
  _completeOnboarding() async {

    await sl<
        SecureStorageService>()
        .write(
      key:
      onboardingCompletedKey,
      value: 'true',
    );

    if (!mounted) return;

    context.go(
      AppRoutes.login,
    );
  }

  void _onNextPressed() {

    if (_isLastPage) {

      _completeOnboarding();

      return;
    }

    _pageController.nextPage(
      duration:
      const Duration(
        milliseconds: 300,
      ),

      curve: Curves.easeInOut,
    );
  }

  void _onSkipPressed() {

    _completeOnboarding();
  }

  @override
  void dispose() {

    _pageController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [

            Align(
              alignment:
              Alignment.centerRight,

              child: TextButton(
                onPressed:
                _onSkipPressed,

                child:
                const Text(
                  'Skip',
                ),
              ),
            ),

            Expanded(
              child:
              PageView.builder(
                controller:
                _pageController,

                itemCount:
                _items.length,

                onPageChanged:
                    (index) {

                  setState(() {
                    _currentPage =
                        index;
                  });
                },

                itemBuilder:
                    (context, index) {

                  return OnboardingContent(
                    item:
                    _items[index],
                  );
                },
              ),
            ),

            OnboardingIndicator(
              currentIndex:
              _currentPage,

              total:
              _items.length,
            ),

            const SizedBox(
              height:
              AppSpacing.xl,
            ),

            Padding(
              padding:
              const EdgeInsets.all(
                24,
              ),

              child: PrimaryButton(
                title:
                _isLastPage
                    ? 'Get Started'
                    : 'Next',

                onPressed:
                _onNextPressed,
              ),
            ),
          ],
        ),
      ),
    );
  }
}