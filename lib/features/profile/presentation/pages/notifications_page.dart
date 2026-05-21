import 'package:flutter/material.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';

class NotificationsPage
    extends StatelessWidget {

  const NotificationsPage({
    super.key,
  });

  @override
  Widget build(BuildContext context) {

    final notifications = [

      (
        title:
            'Course Purchased Successfully',

        subtitle:
            'You enrolled in APPSC ASO Paper 1.',

        time:
            '2 hours ago',
      ),

      (
        title:
            'New Content Added',

        subtitle:
            'New videos added in Indian Polity.',

        time:
            'Yesterday',
      ),

      (
        title:
            'Payment Successful',

        subtitle:
            'Your payment of ₹999 was completed.',

        time:
            '2 days ago',
      ),
    ];

    return Scaffold(
      backgroundColor:
          AppColors.background,

      appBar: AppBar(
        elevation: 0,

        backgroundColor:
            AppColors.background,

        title: Text(
          'Notifications',

          style:
              AppTextStyles.title,
        ),
      ),

      body: ListView.separated(
        padding:
            const EdgeInsets.all(
          AppSpacing.lg,
        ),

        itemCount:
            notifications.length,

        separatorBuilder:
            (_, __) =>
                const SizedBox(
          height:
              AppSpacing.md,
        ),

        itemBuilder: (
          context,
          index,
        ) {

          final item =
              notifications[index];

          return Container(
            padding:
                const EdgeInsets.all(
              AppSpacing.lg,
            ),

            decoration:
                BoxDecoration(
              color:
                  AppColors.surface,

              borderRadius:
                  BorderRadius.circular(
                22,
              ),

              border: Border.all(
                color:
                    AppColors.border,
              ),
            ),

            child: Row(
              crossAxisAlignment:
                  CrossAxisAlignment
                      .start,

              children: [

                Container(
                  height: 44,
                  width: 44,

                  decoration:
                      BoxDecoration(
                    color:
                        AppColors
                            .primary
                            .withValues(
                      alpha: 0.10,
                    ),

                    borderRadius:
                        BorderRadius.circular(
                      14,
                    ),
                  ),

                  child: const Icon(
                    Icons
                        .notifications_none_rounded,

                    color:
                        AppColors
                            .primary,
                  ),
                ),

                const SizedBox(
                  width:
                      AppSpacing.md,
                ),

                Expanded(
                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment
                            .start,

                    children: [

                      Text(
                        item.title,

                        style:
                            AppTextStyles
                                .bodyLarge
                                .copyWith(
                          fontWeight:
                              FontWeight
                                  .w700,
                        ),
                      ),

                      const SizedBox(
                        height: 4,
                      ),

                      Text(
                        item.subtitle,

                        style:
                            AppTextStyles
                                .bodyMedium,
                      ),

                      const SizedBox(
                        height:
                            AppSpacing.sm,
                      ),

                      Text(
                        item.time,

                        style:
                            AppTextStyles
                                .caption,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}