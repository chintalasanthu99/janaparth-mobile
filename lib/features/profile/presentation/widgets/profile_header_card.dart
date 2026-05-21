import 'package:flutter/material.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';

import '../../data/models/profile_model.dart';

class ProfileHeaderCard
    extends StatelessWidget {

  const ProfileHeaderCard({
    required this.profile,
    super.key,
  });

final ProfileModel? profile;

  @override
  Widget build(BuildContext context) {

    return Container(
      padding:
          const EdgeInsets.all(
        AppSpacing.lg,
      ),

      decoration: BoxDecoration(
        color: AppColors.surface,

        borderRadius:
            BorderRadius.circular(
          28,
        ),

        border: Border.all(
          color: AppColors.border,
        ),
      ),

      child: Row(
        children: [

          /// AVATAR
          Container(
            height: 72,
            width: 72,

            decoration: BoxDecoration(
              color:
                  AppColors.primary
                      .withValues(
                alpha: 0.12,
              ),

              shape: BoxShape.circle,
            ),

            clipBehavior:
                Clip.antiAlias,

            child:
                profile?.profileImageUrl != null &&
profile!.profileImageUrl!.isNotEmpty
                ? Image.network(
                    profile!
                        .profileImageUrl!,

                    fit: BoxFit.cover,

                    errorBuilder: (
                      context,
                      error,
                      stackTrace,
                    ) {

                      return _initialAvatar();
                    },
                  )
                : _initialAvatar(),
          ),

          const SizedBox(
            width: AppSpacing.lg,
          ),

          /// INFO
          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment
                      .start,

              children: [

                Text(
                profile?.name ?? 'User',

                  maxLines: 1,

                  overflow:
                      TextOverflow
                          .ellipsis,

                  style:
                      AppTextStyles
                          .heading2,
                ),

                const SizedBox(
                  height: 6,
                ),

                Text(
                 profile?.mobile ?? 'No mobile number',

                  style:
                      AppTextStyles
                          .bodyMedium,
                ),

                const SizedBox(
                  height: 2,
                ),

                Text(
                 (profile?.email ?? '').isEmpty
    ? 'No email added'
    : profile!.email,

                  maxLines: 1,

                  overflow:
                      TextOverflow
                          .ellipsis,

                  style:
                      AppTextStyles
                          .bodyMedium,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _initialAvatar() {

    return Center(
      child: Text(
        (profile?.name ?? '').isNotEmpty
            ? profile!.name[0]
                .toUpperCase()
            : 'U',

        style:
            AppTextStyles.heading2
                .copyWith(
          color:
              AppColors.primary,
        ),
      ),
    );
  }
}