import 'package:flutter/material.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';

import '../../../../core/widgets/primary_button.dart';

import '../../../home/data/models/home_course_model.dart';

class PurchaseSummarySheet
    extends StatelessWidget {

  const PurchaseSummarySheet({
    required this.course,
    required this.onContinue,
    super.key,
  });

  final HomeCourseModel course;

  final VoidCallback onContinue;

  @override
  Widget build(BuildContext context) {

    return Container(
      padding:
          const EdgeInsets.all(
        AppSpacing.lg,
      ),

      decoration: const BoxDecoration(
        color: AppColors.surface,

        borderRadius:
            BorderRadius.vertical(
          top: Radius.circular(28),
        ),
      ),

      child: SafeArea(
        top: false,

        child: Column(
          mainAxisSize:
              MainAxisSize.min,

          crossAxisAlignment:
              CrossAxisAlignment.start,

          children: [

            /// HANDLE
            Center(
              child: Container(
                width: 56,
                height: 5,

                decoration:
                    BoxDecoration(
                  color:
                      AppColors.divider,

                  borderRadius:
                      BorderRadius.circular(
                    100,
                  ),
                ),
              ),
            ),

            const SizedBox(
              height: AppSpacing.lg,
            ),

            /// TITLE
            Text(
              'Purchase Summary',

              style:
                  AppTextStyles
                      .heading2,
            ),

            const SizedBox(
              height: AppSpacing.lg,
            ),

            /// COURSE CARD
            Container(
              padding:
                  const EdgeInsets.all(
                AppSpacing.md,
              ),

              decoration:
                  BoxDecoration(
                color:
                    AppColors
                        .background,

                borderRadius:
                    BorderRadius.circular(
                  20,
                ),

                border: Border.all(
                  color:
                      AppColors
                          .divider,
                ),
              ),

              child: Row(
                crossAxisAlignment:
                    CrossAxisAlignment
                        .start,

                children: [

                  /// IMAGE
                  ClipRRect(
                    borderRadius:
                        BorderRadius.circular(
                      14,
                    ),

                    child: SizedBox(
                      width: 90,
                      height: 90,

                      child:
                          Image.network(
                        course
                            .thumbnailUrl,

                        fit: BoxFit.cover,

                        errorBuilder:
                            (
                              context,
                              error,
                              stackTrace,
                            ) {

                          return Container(
                            color:
                                AppColors
                                    .divider,

                            child:
                                const Icon(
                              Icons
                                  .school_outlined,
                            ),
                          );
                        },
                      ),
                    ),
                  ),

                  const SizedBox(
                    width:
                        AppSpacing.md,
                  ),

                  /// DETAILS
                  Expanded(
                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment
                              .start,

                      children: [

                        Text(
                          course.title,

                          maxLines: 2,

                          overflow:
                              TextOverflow
                                  .ellipsis,

                          style:
                              AppTextStyles
                                  .title,
                        ),

                        const SizedBox(
                          height: 8,
                        ),

                        Text(
                          course
                              .categoryName!,

                          style:
                              AppTextStyles
                                  .bodyMedium,
                        ),

                        const SizedBox(
                          height: 10,
                        ),

                        Container(
                          padding:
                              const EdgeInsets.symmetric(
                            horizontal:
                                10,

                            vertical: 6,
                          ),

                          decoration:
                              BoxDecoration(
                            color:
                                AppColors
                                    .primary
                                    .withValues(
                              alpha:
                                  0.10,
                            ),

                            borderRadius:
                                BorderRadius.circular(
                              50,
                            ),
                          ),

                          child: Text(
                            course.type!,

                            style:
                                AppTextStyles
                                    .caption
                                    .copyWith(
                              color:
                                  AppColors
                                      .primary,

                              fontWeight:
                                  FontWeight
                                      .w700,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(
              height: AppSpacing.xl,
            ),

            /// PRICE BREAKDOWN
            _priceRow(
              title: 'Course Price',
              value:
                  '₹${course.price.toStringAsFixed(0)}',
            ),

            const SizedBox(
              height: 14,
            ),

            _priceRow(
              title: 'Discount',
              value: '₹0',
            ),

            const Padding(
              padding:
                  EdgeInsets.symmetric(
                vertical:
                    AppSpacing.lg,
              ),

              child: Divider(
                height: 1,
              ),
            ),

            _priceRow(
              title: 'Total Amount',
              value:
                  '₹${course.price.toStringAsFixed(0)}',

              isTotal: true,
            ),

            const SizedBox(
              height: AppSpacing.xl,
            ),

            /// SECURITY
            Row(
              children: [

                const Icon(
                  Icons
                      .verified_user_outlined,

                  size: 18,

                  color:
                      AppColors
                          .secondary,
                ),

                const SizedBox(
                  width: 8,
                ),

                Expanded(
                  child: Text(
                    '100% secure payments powered by Razorpay',

                    style:
                        AppTextStyles
                            .caption,
                  ),
                ),
              ],
            ),

            const SizedBox(
              height: AppSpacing.xl,
            ),

            /// BUTTON
            PrimaryButton(
              title:
                  'Continue to Payment',

              onPressed:
                  onContinue,
            ),
          ],
        ),
      ),
    );
  }

  Widget _priceRow({
    required String title,
    required String value,
    bool isTotal = false,
  }) {

    return Row(
      children: [

        Expanded(
          child: Text(
            title,

            style:
                isTotal
                    ? AppTextStyles
                        .bodyLarge
                        .copyWith(
                        fontWeight:
                            FontWeight
                                .w700,
                      )
                    : AppTextStyles
                        .bodyMedium,
          ),
        ),

        Text(
          value,

          style:
              isTotal
                  ? AppTextStyles
                      .heading2
                  : AppTextStyles
                      .bodyLarge
                      .copyWith(
                    fontWeight:
                        FontWeight
                            .w600,
                  ),
        ),
      ],
    );
  }
}