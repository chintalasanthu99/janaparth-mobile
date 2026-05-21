import 'package:flutter/material.dart';

import '../../../../../app/theme/app_colors.dart';

class OnboardingIndicator
    extends StatelessWidget {
  const OnboardingIndicator({
    required this.currentIndex,
    required this.total,
    super.key,
  });

  final int currentIndex;

  final int total;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment:
      MainAxisAlignment.center,
      children: List.generate(
        total,
            (index) {
          final bool isActive =
              index == currentIndex;

          return AnimatedContainer(
            duration:
            const Duration(
              milliseconds: 300,
            ),
            margin:
            const EdgeInsets.symmetric(
              horizontal: 4,
            ),
            width: isActive ? 24 : 8,
            height: 8,
            decoration: BoxDecoration(
              color:
              isActive
                  ? AppColors
                  .secondary
                  : Colors.grey.shade300,
              borderRadius:
              BorderRadius.circular(
                100,
              ),
            ),
          );
        },
      ),
    );
  }
}