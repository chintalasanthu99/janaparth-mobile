import 'package:flutter/material.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_text_styles.dart';

class LearningTabBar
    extends StatelessWidget {

  const LearningTabBar({
    required this.controller,
    super.key,
  });

  final TabController controller;

  @override
  Widget build(BuildContext context) {

    return Container(
      color: AppColors.surface,

      child: TabBar(
        controller: controller,

        indicatorColor:
            AppColors.primary,

        indicatorWeight: 3,

        labelColor:
            AppColors.textPrimary,

        unselectedLabelColor:
            AppColors.textSecondary,

        labelStyle:
            AppTextStyles.bodyLarge
                .copyWith(
          fontWeight:
              FontWeight.w700,
        ),

        tabs: const [

          Tab(
            text: 'Curriculum',
          ),

          Tab(
            text: 'About',
          ),

          Tab(
            text: 'Resources',
          ),
        ],
      ),
    );
  }
}