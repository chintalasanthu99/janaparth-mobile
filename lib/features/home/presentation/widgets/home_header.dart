import 'package:flutter/material.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';

class HomeHeader
    extends StatelessWidget {

  const HomeHeader({
    super.key,
  });

  @override
  Widget build(BuildContext context) {

    return Padding(
      padding:
          const EdgeInsets.symmetric(
        horizontal: AppSpacing.lg,
      ),

      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,

        children: [

          Text(
            'Hello, Raghu 👋',

            style:
                AppTextStyles.bodyMedium
                    .copyWith(
              fontSize: 13,
              color:
                  Colors.grey.shade600,
              fontWeight:
                  FontWeight.w500,
            ),
          ),

          const SizedBox(height: 4),

          Text(
            'Start your preparation\nfor success',

            style:
                AppTextStyles.heading1
                    .copyWith(
              fontSize: 20,
              height: 1.25,
              color:
                  AppColors.primary,
              fontWeight:
                  FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}