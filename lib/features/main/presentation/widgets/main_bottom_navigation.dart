import 'package:flutter/material.dart';

import '../../../../app/theme/app_colors.dart';

class MainBottomNavigation
    extends StatelessWidget {

  const MainBottomNavigation({
    required this.currentIndex,
    required this.onTap,
    super.key,
  });

  final int currentIndex;

  final ValueChanged<int> onTap;

  @override
  Widget build(
    BuildContext context,
  ) {

    return Container(
      height: 74,

      decoration:
          const BoxDecoration(
        color: Colors.white,

        border: Border(
          top: BorderSide(
            color:
                AppColors.border,
          ),
        ),
      ),

      child: Row(
        children: [

          Expanded(
            child: _NavItem(
              label: 'Home',

              icon:
                  Icons.home_filled,

              selected:
                  currentIndex ==
                      0,

              onTap:
                  () => onTap(0),
            ),
          ),

          Expanded(
            child: _NavItem(
              label:
                  'My Courses',

              icon:
                  Icons
                      .play_circle_fill_rounded,

              selected:
                  currentIndex ==
                      1,

              onTap:
                  () => onTap(1),
            ),
          ),

          Expanded(
            child: _NavItem(
              label:
                  'Profile',

              icon:
                  Icons.person,

              selected:
                  currentIndex ==
                      2,

              onTap:
                  () => onTap(2),
            ),
          ),
        ],
      ),
    );
  }
}

class _NavItem
    extends StatelessWidget {

  const _NavItem({
    required this.label,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  final String label;

  final IconData icon;

  final bool selected;

  final VoidCallback onTap;

  @override
  Widget build(
    BuildContext context,
  ) {

    final Color color =
        selected
            ? AppColors
                .secondary
            : Colors.grey;

    return Material(
      color: Colors.transparent,

      child: InkWell(
        onTap: onTap,

        splashColor:
            Colors.transparent,

        highlightColor:
            Colors.transparent,

        child: SizedBox(
          height:
              double.infinity,

          child: Column(
            mainAxisAlignment:
                MainAxisAlignment
                    .center,

            children: [

              Icon(
                icon,
                color: color,
                size: 24,
              ),

              const SizedBox(
                height: 4,
              ),

              Text(
                label,

                style:
                    TextStyle(
                  fontSize: 12,

                  color: color,

                  fontWeight:
                      selected
                          ? FontWeight
                              .w700
                          : FontWeight
                              .w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}