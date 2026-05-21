import 'package:flutter/material.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';

class TermsConditionsPage
    extends StatelessWidget {

  const TermsConditionsPage({
    super.key,
  });

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor:
          AppColors.background,

      appBar: AppBar(
        elevation: 0,

        backgroundColor:
            AppColors.background,

        title: Text(
          'Terms & Conditions',

          style:
              AppTextStyles.title,
        ),
      ),

      body: SingleChildScrollView(
        padding:
            const EdgeInsets.all(
          AppSpacing.lg,
        ),

        child: Container(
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
              24,
            ),

            border: Border.all(
              color:
                  AppColors.border,
            ),
          ),

          child: Column(
            crossAxisAlignment:
                CrossAxisAlignment
                    .start,

            children: [

              Text(
                'Janaparh Academy Terms & Conditions',

                style:
                    AppTextStyles
                        .heading2,
              ),

              const SizedBox(
                height:
                    AppSpacing.lg,
              ),

              _section(
                title:
                    'Platform Usage',

                content:
                    'Users must use the platform responsibly and only for personal educational purposes.',
              ),

              _section(
                title:
                    'Course Access',

                content:
                    'Access to purchased courses is granted only to the registered user account and may be time-limited based on course validity.',
              ),

              _section(
                title:
                    'Content Ownership',

                content:
                    'All videos, PDFs, notes, tests, and educational materials remain the intellectual property of Janaparh Academy.',
              ),

              _section(
                title:
                    'Account Responsibility',

                content:
                    'Users are responsible for maintaining the confidentiality of login credentials and account activity.',
              ),

              _section(
                title:
                    'Refund Policy',

                content:
                    'Refund eligibility depends on course type and platform policy. Certain digital products may not qualify for refunds after access is granted.',
              ),

              _section(
                title:
                    'Restricted Activities',

                content:
                    'Recording, redistributing, downloading unauthorized content, or sharing account access is strictly prohibited.',
              ),

              _section(
                title:
                    'Policy Modifications',

                content:
                    'Terms may be revised periodically. Continued usage of the platform indicates acceptance of updated terms.',
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _section({
    required String title,
    required String content,
  }) {

    return Padding(
      padding:
          const EdgeInsets.only(
        bottom: AppSpacing.xl,
      ),

      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment
                .start,

        children: [

          Text(
            title,

            style:
                AppTextStyles
                    .title
                    .copyWith(
              fontSize: 17,
            ),
          ),

          const SizedBox(
            height:
                AppSpacing.sm,
          ),

          Text(
            content,

            style:
                AppTextStyles
                    .bodyMedium
                    .copyWith(
              height: 1.7,
            ),
          ),
        ],
      ),
    );
  }
}