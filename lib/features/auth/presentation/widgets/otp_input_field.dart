import 'package:flutter/material.dart';

class OtpInputField
    extends StatelessWidget {
  const OtpInputField({
    required this.controller,
    super.key,
  });

  final TextEditingController
  controller;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType:
      TextInputType.number,
      textAlign: TextAlign.center,
      maxLength: 6,
      style: const TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.w600,
      ),
      decoration:
      const InputDecoration(
        hintText: '------',
        counterText: '',
      ),
    );
  }
}