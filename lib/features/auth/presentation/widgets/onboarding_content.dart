import 'package:flutter/material.dart';

import '../models/onboarding_item_model.dart';
import '../../../../../app/theme/app_spacing.dart';
import '../../../../../app/theme/app_text_styles.dart';

class OnboardingContent
    extends StatelessWidget {
  const OnboardingContent({
    required this.item,
    super.key,
  });

  final OnboardingItemModel item;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:
      const EdgeInsets.symmetric(
        horizontal: 24,
      ),
      child: Column(
        mainAxisAlignment:
        MainAxisAlignment.center,
        children: [
          Expanded(
            child: Center(
              child: Image.asset(
                item.image,
                fit: BoxFit.contain,
              ),
            ),
          ),
          Text(
            item.title,
            textAlign: TextAlign.center,
            style:
            AppTextStyles.heading2,
          ),
          const SizedBox(
            height: AppSpacing.md,
          ),
          Text(
            item.description,
            textAlign: TextAlign.center,
            style:
            AppTextStyles.bodyMedium,
          ),
          const SizedBox(
            height: AppSpacing.xxl,
          ),
        ],
      ),
    );
  }
}