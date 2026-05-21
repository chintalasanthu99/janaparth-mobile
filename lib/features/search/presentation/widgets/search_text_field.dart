import 'package:flutter/material.dart';

class SearchTextField
    extends StatelessWidget {

  const SearchTextField({
    required this.controller,
    required this.onChanged,
    super.key,
  });

  final TextEditingController
      controller;

  final ValueChanged<String>
      onChanged;

  @override
  Widget build(BuildContext context) {

    return Padding(
      padding:
          const EdgeInsets.only(
        right: 12,
      ),

      child: TextField(
        controller: controller,

        onChanged: onChanged,

        decoration: InputDecoration(
          hintText:
              'Search courses...',

          prefixIcon:
              const Icon(
            Icons.search_rounded,
          ),

          filled: true,

          fillColor:
              Colors.grey.shade100,

          border:
              OutlineInputBorder(
            borderRadius:
                BorderRadius.circular(
              14,
            ),

            borderSide:
                BorderSide.none,
          ),

          contentPadding:
              EdgeInsets.zero,
        ),
      ),
    );
  }
}