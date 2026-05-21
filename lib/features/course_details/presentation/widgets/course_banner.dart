import 'package:flutter/material.dart';

import '../../../../app/theme/app_colors.dart';

class CourseBanner
    extends StatelessWidget {

  const CourseBanner({
    required this.imageUrl,
    super.key,
  });

  final String imageUrl;

  @override
  Widget build(BuildContext context) {

    return AspectRatio(
      aspectRatio: 16 / 9,

      child: imageUrl.isNotEmpty
          ? Image.network(
              imageUrl,

              fit: BoxFit.fill,

              loadingBuilder: (
                context,
                child,
                progress,
              ) {

                if (progress == null) {
                  return child;
                }

                return Container(
                  color:
                      AppColors.surface,

                  child: const Center(
                    child:
                        CircularProgressIndicator(),
                  ),
                );
              },

              errorBuilder: (
                context,
                error,
                stackTrace,
              ) {

                return _fallbackBanner();
              },
            )
          : _fallbackBanner(),
    );
  }

  Widget _fallbackBanner() {

    return Container(
      decoration:
          const BoxDecoration(
        gradient:
            LinearGradient(
          begin:
              Alignment.topLeft,

          end:
              Alignment.bottomRight,

          colors: [
            AppColors.secondary,
            AppColors.primary,
          ],
        ),
      ),

      child: const Center(
        child: Icon(
          Icons.school_outlined,
          size: 56,
          color: Colors.white,
        ),
      ),
    );
  }
}