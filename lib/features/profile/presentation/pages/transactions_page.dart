import 'package:flutter/material.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';

class TransactionsPage
    extends StatelessWidget {

  const TransactionsPage({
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
          'Transactions',

          style:
              AppTextStyles.title,
        ),
      ),

      body: ListView.separated(
        padding:
            const EdgeInsets.all(
          AppSpacing.lg,
        ),

        itemCount: 8,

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
              children: [

                /// ICON
                Container(
                  height: 52,
                  width: 52,

                  decoration:
                      BoxDecoration(
                    color:
                        AppColors
                            .primary
                            .withValues(
                      alpha: 0.12,
                    ),

                    borderRadius:
                        BorderRadius.circular(
                      16,
                    ),
                  ),

                  child: const Icon(
                    Icons
                        .payments_outlined,

                    color:
                        AppColors
                            .primary,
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
                        'APPSC ASO Paper 1',

                        maxLines: 1,

                        overflow:
                            TextOverflow
                                .ellipsis,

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
                        '17 May 2026 • Razorpay',

                        style:
                            AppTextStyles
                                .bodyMedium,
                      ),
                    ],
                  ),
                ),

                const SizedBox(
                  width:
                      AppSpacing.md,
                ),

                /// PRICE
                Column(
                  crossAxisAlignment:
                      CrossAxisAlignment
                          .end,

                  children: [

                    Text(
                      '₹999',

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

                    Container(
                      padding:
                          const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),

                      decoration:
                          BoxDecoration(
                        color:
                            AppColors
                                .success
                                .withValues(
                          alpha: 0.10,
                        ),

                        borderRadius:
                            BorderRadius.circular(
                          100,
                        ),
                      ),

                      child: Text(
                        'SUCCESS',

                        style:
                            AppTextStyles
                                .caption
                                .copyWith(
                          color:
                              AppColors
                                  .success,

                          fontWeight:
                              FontWeight
                                  .w700,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}