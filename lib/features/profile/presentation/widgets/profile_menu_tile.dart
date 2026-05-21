import 'package:flutter/material.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';

class ProfileMenuTile
    extends StatelessWidget {

  const ProfileMenuTile({
    required this.icon,
    required this.title,
    required this.onTap,
    this.isDestructive = false,
    super.key,
  });

  final IconData icon;

  final String title;

  final VoidCallback onTap;

  final bool isDestructive;

  @override
  Widget build(BuildContext context) {

    final Color color =
        isDestructive
            ? AppColors.error
            : AppColors.textPrimary;

    return Material(
      color: Colors.transparent,

      child: InkWell(
        onTap: onTap,

        borderRadius:
            BorderRadius.circular(
          16,
        ),

        child: Padding(
          padding:
              const EdgeInsets.symmetric(
            horizontal:
                AppSpacing.lg,

            vertical:
                18,
          ),

          child: Row(
            children: [

              /// ICON
              Icon(
                icon,
                size: 22,
                color: color,
              ),

              const SizedBox(
                width:
                    AppSpacing.md,
              ),

              /// TITLE
              Expanded(
                child: Text(
                  title,

                  style:
                      AppTextStyles
                          .bodyLarge
                          .copyWith(
                    color: color,

                    fontWeight:
                        FontWeight
                            .w600,
                  ),
                ),
              ),

              /// ARROW
              Icon(
                Icons
                    .chevron_right_rounded,

                size: 22,

                color:
                    isDestructive
                        ? AppColors
                            .error
                        : AppColors
                            .textLight,
              ),
            ],
          ),
        ),
      ),
    );
  }
}