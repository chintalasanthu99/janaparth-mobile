import 'package:flutter/material.dart';

class SearchEmptyView
    extends StatelessWidget {
  const SearchEmptyView({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        'No courses found',
      ),
    );
  }
}