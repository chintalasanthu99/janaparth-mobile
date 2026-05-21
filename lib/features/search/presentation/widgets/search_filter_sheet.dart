import 'package:flutter/material.dart';

import '../../../home/data/models/course_query_params.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';

class SearchFilterSheet
    extends StatefulWidget {

  const SearchFilterSheet({
    required this.initialParams,
    required this.onApply,
    super.key,
  });

  final CourseQueryParams
      initialParams;

  final ValueChanged<
      CourseQueryParams>
  onApply;

  @override
  State<SearchFilterSheet>
      createState() =>
          _SearchFilterSheetState();
}

class _SearchFilterSheetState
    extends State<SearchFilterSheet> {

  bool? _isFree;

  String? _selectedType;

  final List<String> _types = [
    'VIDEO_COURSE',
    'PDF_ONLY',
    'TEST_SERIES',
  ];

  @override
  void initState() {

    super.initState();

    _isFree =
        widget.initialParams.isFree;

    _selectedType =
        widget.initialParams.type;
  }

  void _applyFilters() {

    widget.onApply(
      CourseQueryParams(

        /// IMPORTANT
        /// RESET PAGINATION
        page: 0,

        size:
            widget
                .initialParams
                .size,

        search:
            widget
                .initialParams
                .search,

        categoryId:
            widget
                .initialParams
                .categoryId,

        isFree: _isFree,

        type: _selectedType,
      ),
    );

    Navigator.pop(context);
  }

  void _resetFilters() {

    setState(() {

      _isFree = null;

      _selectedType = null;
    });
  }

  @override
  Widget build(BuildContext context) {

    return SafeArea(
      child: Padding(
        padding:
            const EdgeInsets.all(24),

        child: Column(
          mainAxisSize:
              MainAxisSize.min,

          crossAxisAlignment:
              CrossAxisAlignment.start,

          children: [

            /// HEADER
           Row(
  children: [

    Text(
      'Filters',

      style:
          AppTextStyles.heading2
              .copyWith(
        fontSize: 24,
      ),
    ),

    const Spacer(),

    TextButton(
      onPressed: _resetFilters,

      child: Text(
        'Reset',

        style:
            AppTextStyles.bodyMedium
                .copyWith(
          color:
              AppColors.primary,
          fontWeight:
              FontWeight.w600,
        ),
      ),
    ),
  ],
),

            const SizedBox(height: 24),

            /// FREE COURSES
         Container(
  padding:
      const EdgeInsets.all(
    AppSpacing.md,
  ),

  decoration: BoxDecoration(
    color:
        AppColors.surface,

    borderRadius:
        BorderRadius.circular(
      16,
    ),

    border: Border.all(
      color:
          AppColors.divider,
    ),
  ),

  child: Row(
    children: [

      Expanded(
        child: Text(
          'Free Courses',

          style:
              AppTextStyles
                  .bodyLarge
                  .copyWith(
            fontWeight:
                FontWeight.w600,
          ),
        ),
      ),

      Switch(
        value:
            _isFree ?? false,

        activeColor:
            AppColors.primary,

        onChanged: (
          value,
        ) {

          setState(() {

            _isFree = value;
          });
        },
      ),
    ],
  ),
),
            const SizedBox(height: 28),

            /// COURSE TYPE
          Text(
  'Course Type',

  style:
      AppTextStyles.bodyLarge
          .copyWith(
    fontWeight:
        FontWeight.w700,
  ),
),
            const SizedBox(height: 14),

            Wrap(
              spacing: 10,
              runSpacing: 10,

              children:
                  _types.map(
                (type) {

                  final bool selected =
                      _selectedType ==
                          type;

                  return ChoiceChip(
  label: Text(
    _formatType(type),

    style:
        AppTextStyles.caption
            .copyWith(
      color:
          selected
              ? Colors.white
              : AppColors.textPrimary,
    ),
  ),

  selected: selected,

  selectedColor:
      AppColors.primary,

  backgroundColor:
      AppColors.surface,

  side: BorderSide(
    color:
        selected
            ? AppColors.primary
            : AppColors.divider,
  ),

  onSelected: (
    value,
  ) {

    setState(() {

      if (selected) {

        _selectedType =
            null;

      } else {

        _selectedType =
            type;
      }
    });
  },
);
                },
              ).toList(),
            ),

            const SizedBox(height: 36),

            /// APPLY BUTTON
            SizedBox(
  width: double.infinity,

  child: ElevatedButton(
    onPressed:
        _applyFilters,

    style:
        ElevatedButton.styleFrom(
      backgroundColor:
          AppColors.primary,

      foregroundColor:
          Colors.white,

      elevation: 0,

      minimumSize:
          const Size(
        double.infinity,
        54,
      ),

      shape:
          RoundedRectangleBorder(
        borderRadius:
            BorderRadius.circular(
          16,
        ),
      ),
    ),

    child: Text(
      'Apply Filters',

      style:
          AppTextStyles.bodyLarge
              .copyWith(
        color: Colors.white,
        fontWeight:
            FontWeight.w700,
      ),
    ),
  ),
),
          ],
        ),
      ),
    );
  }

  String _formatType(
    String type,
  ) {

    switch (type) {

      case 'VIDEO_COURSE':
        return 'Video Course';

      case 'PDF_ONLY':
        return 'PDF Course';

      case 'TEST_SERIES':
        return 'Test Series';

      default:
        return type;
    }
  }
}