import 'package:flutter/material.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';

class PrivacyPolicyPage
    extends StatelessWidget {

  const PrivacyPolicyPage({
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
          'Privacy Policy',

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
                'Janaparh Academy Privacy Policy',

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
                    'Information Collection',

                content:
                    'We collect basic account information including your name, mobile number, email address, and learning activity to provide educational services.',
              ),

              _section(
                title:
                    'Usage of Information',

                content:
                    'Your information is used for course access, payments, support, communication, and improving the learning experience.',
              ),

              _section(
                title:
                    'Payment Security',

                content:
                    'Payments are securely processed using trusted payment gateways. We do not store sensitive card or banking information.',
              ),

              _section(
                title:
                    'Content Access',

                content:
                    'Purchased courses are linked to your account and protected against unauthorized sharing or misuse.',
              ),

              _section(
                title:
                    'Data Protection',

                content:
                    'We implement industry-standard security practices to protect user data and prevent unauthorized access.',
              ),

              _section(
                title:
                    'Policy Updates',

                content:
                    'Privacy policies may be updated periodically. Continued use of the platform indicates acceptance of updated policies.',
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