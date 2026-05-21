import 'package:flutter/material.dart';

class AppTextField
    extends StatelessWidget {
  const AppTextField({
    required this.controller,
    this.hintText,
    this.keyboardType,
    this.validator,
    this.obscureText = false,
    super.key,
  });

  final TextEditingController
  controller;

  final String? hintText;

  final TextInputType?
  keyboardType;

  final String? Function(String?)?
  validator;

  final bool obscureText;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      validator: validator,
      obscureText: obscureText,
      decoration: InputDecoration(
        hintText: hintText,
      ),
    );
  }
}