import 'package:flutter/material.dart';

import '../../../../app/theme/app_text_styles.dart';

class ProfileSectionTitle
    extends StatelessWidget {

  const ProfileSectionTitle({
    required this.title,
    super.key,
  });

  final String title;

  @override
  Widget build(BuildContext context) {

    return Text(
      title.toUpperCase(),

      style:
          AppTextStyles.caption
              .copyWith(
        letterSpacing: 1.1,
        fontWeight:
            FontWeight.w700,
      ),
    );
  }
}