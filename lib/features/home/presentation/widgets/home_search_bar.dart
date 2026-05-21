import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/app_routes.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';

class HomeSearchBar
    extends StatelessWidget {

  const HomeSearchBar({
    super.key,
  });

  @override
  Widget build(BuildContext context) {

    return Padding(
      padding:
          const EdgeInsets.symmetric(
        horizontal: AppSpacing.lg,
      ),

      child: GestureDetector(
        onTap: () {

          context.push(
            AppRoutes.search,
          );
        },

        child: Container(
          height: 50,

          padding:
              const EdgeInsets.symmetric(
            horizontal: 16,
          ),

          decoration: BoxDecoration(
            color:
                Colors.grey.shade100,

            borderRadius:
                BorderRadius.circular(
              14,
            ),

            border: Border.all(
              color:
                  Colors.grey.shade200,
            ),
          ),

          child: Row(
            children: [

              Icon(
                Icons.search_rounded,
                color:
                    Colors.grey.shade500,
                size: 22,
              ),

              const SizedBox(width: 10),

              Text(
                'Search courses',

                style:
                    AppTextStyles
                        .bodyMedium
                        .copyWith(
                  color:
                      Colors.grey
                          .shade500,

                  fontSize: 14,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}