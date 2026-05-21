import 'package:flutter/material.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';

class FaqPage
    extends StatelessWidget {

  const FaqPage({
    super.key,
  });

  @override
  Widget build(BuildContext context) {

    final List<_FaqItem> faqs = [

      _FaqItem(
        question:
            'How do I access purchased courses?',

        answer:
            'Purchased courses are automatically available in the My Courses section after successful payment verification.',
      ),

      _FaqItem(
        question:
            'Can I watch videos multiple times?',

        answer:
            'Yes. You can access course videos multiple times during the validity period of the course.',
      ),

      _FaqItem(
        question:
            'Are PDFs downloadable?',

        answer:
            'Download availability depends on the content settings configured for each course or material.',
      ),

      _FaqItem(
        question:
            'How can I reset my account access?',

        answer:
            'You can logout from all devices from the Profile section and login again using OTP authentication.',
      ),

      _FaqItem(
        question:
            'What payment methods are supported?',

        answer:
            'Payments are processed securely through supported gateways like Razorpay and other enabled providers.',
      ),

      _FaqItem(
        question:
            'Can I share my course account?',

        answer:
            'No. Account sharing is restricted and may result in suspension of course access.',
      ),

      _FaqItem(
        question:
            'How do I contact support?',

        answer:
            'You can reach support through the official academy contact channels provided in the application.',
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
          'FAQs',

          style:
              AppTextStyles.title,
        ),
      ),

      body: ListView.separated(
        padding:
            const EdgeInsets.all(
          AppSpacing.lg,
        ),

        itemCount: faqs.length,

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

          final faq =
              faqs[index];

          return Container(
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

            child: Theme(
              data: Theme.of(
                context,
              ).copyWith(
                dividerColor:
                    Colors.transparent,
              ),

              child: ExpansionTile(
                tilePadding:
                    const EdgeInsets.symmetric(
                  horizontal:
                      AppSpacing.lg,

                  vertical:
                      AppSpacing.sm,
                ),

                childrenPadding:
                    const EdgeInsets.fromLTRB(
                  AppSpacing.lg,
                  0,
                  AppSpacing.lg,
                  AppSpacing.lg,
                ),

                iconColor:
                    AppColors.primary,

                collapsedIconColor:
                    AppColors.textSecondary,

                title: Text(
                  faq.question,

                  style:
                      AppTextStyles
                          .bodyLarge
                          .copyWith(
                    fontWeight:
                        FontWeight
                            .w700,
                  ),
                ),

                children: [

                  Align(
                    alignment:
                        Alignment
                            .centerLeft,

                    child: Text(
                      faq.answer,

                      style:
                          AppTextStyles
                              .bodyMedium
                              .copyWith(
                        height:
                            1.7,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _FaqItem {

  final String question;

  final String answer;

  const _FaqItem({
    required this.question,
    required this.answer,
  });
}