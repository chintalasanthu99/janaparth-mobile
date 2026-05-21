import 'package:flutter/material.dart';

import '../../../home/presentation/pages/home_page.dart';
import '../../../my_courses/presentation/pages/my_courses_page.dart';
import '../../../profile/presentation/pages/profile_page.dart';

import '../widgets/main_bottom_navigation.dart';

class MainShellPage
    extends StatefulWidget {

  const MainShellPage({
    super.key,
  });

  @override
  State<MainShellPage>
  createState() =>
      _MainShellPageState();
}

class _MainShellPageState
    extends State<MainShellPage> {

  int _currentIndex = 0;

  Widget _buildPage(
    int index,
  ) {

    switch (index) {

      case 0:
        return const HomePage();

      case 1:
        return const MyCoursesPage();

      case 2:
        return ProfilePage(
          onNavigateToCourses:
              () {
            _onTabChanged(1);
          },
        );

      default:
        return const SizedBox();
    }
  }

  void _onTabChanged(
    int index,
  ) {

    if (_currentIndex ==
        index) {

      return;
    }

    setState(() {
      _currentIndex =
          index;
    });
  }

  @override
  Widget build(
    BuildContext context,
  ) {

    return Scaffold(
      body: IndexedStack(
        index:
            _currentIndex,

        children: [
          _buildPage(0),
          _buildPage(1),
          _buildPage(2),
        ],
      ),

      bottomNavigationBar:
          MainBottomNavigation(
        currentIndex:
            _currentIndex,

        onTap:
            _onTabChanged,
      ),
    );
  }
}