import 'package:flutter/material.dart';

import '../../../../app/theme/app_colors.dart';
// import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';

import '../../data/models/content_model.dart';

class ContentTile
    extends StatelessWidget {

  const ContentTile({
    required this.content,
    required this.onTap,
    super.key,
  });

  final ContentModel content;

  final VoidCallback onTap;

  IconData _icon() {

    switch (content.type) {

      case 'VIDEO':
        return Icons.play_circle_outline;

      case 'PDF':
        return Icons.picture_as_pdf_outlined;

      case 'TEST':
        return Icons.quiz_outlined;

      default:
        return Icons.insert_drive_file_outlined;
    }
  }

  String _subtitle() {

    switch (content.type) {

      case 'VIDEO':
        return
            '${content.durationInMinutes ?? 0} mins';

      case 'PDF':
        return 'PDF Document';

      case 'TEST':
        return 'Practice Test';

      default:
        return content.type;
    }
  }

  @override
  Widget build(BuildContext context) {

    final bool locked =
        content.isLocked &&
            !content.isDemo;

    return InkWell(
  onTap:
      locked
          ? null
          : onTap,

  borderRadius:
      BorderRadius.circular(
    18,
  ),

  child: Container(
      padding:
          const EdgeInsets.symmetric(
        horizontal: 14,
        vertical: 14,
      ),

      decoration: BoxDecoration(
        color:
            AppColors.background,

        borderRadius:
            BorderRadius.circular(
          16,
        ),
      ),

      child: Row(
        children: [

          Icon(
            locked
                ? Icons.lock_outline
                : _icon(),

            size: 22,

            color:
                locked
                    ? AppColors.textLight
                    : AppColors.primary,
          ),

          const SizedBox(
            width: 14,
          ),

          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment
                      .start,

              children: [

                Text(
                  content.title,

                  maxLines: 2,

                  overflow:
                      TextOverflow
                          .ellipsis,

                  style:
                      AppTextStyles
                          .bodyLarge
                          .copyWith(
                    fontWeight:
                        FontWeight
                            .w600,
                  ),
                ),

                const SizedBox(
                  height: 4,
                ),

                Text(
                  locked
                      ? 'Locked Content'
                      : _subtitle(),

                  style:
                      AppTextStyles
                          .caption,
                ),
              ],
            ),
          ),

          if (content.isDemo)
            Container(
              padding:
                  const EdgeInsets.symmetric(
                horizontal: 8,
                vertical: 4,
              ),

              decoration:
                  BoxDecoration(
                color:
                    AppColors.success
                        .withValues(
                  alpha: 0.12,
                ),

                borderRadius:
                    BorderRadius.circular(
                  30,
                ),
              ),

              child: Text(
                'FREE',

                style:
                    AppTextStyles
                        .caption
                        .copyWith(
                  color:
                      AppColors.success,

                  fontWeight:
                      FontWeight.w700,
                ),
              ),
            ),
        ],
      ),
    ));
  }
}