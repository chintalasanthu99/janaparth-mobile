import 'package:flutter/material.dart';

class HomeErrorView
    extends StatelessWidget {
  const HomeErrorView({
    required this.message,
    super.key,
  });

  final String message;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        message,
      ),
    );
  }
}