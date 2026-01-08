import 'package:flutter/material.dart';

class MyTextField extends StatelessWidget {
  final String hintText;
  final bool isObscure;
  final TextEditingController controller;
  final bool isIconVisible;
  final IconButton? icon;
  const MyTextField({super.key,
    required this.hintText,
    required this.isObscure,
    required this.controller,
    required this.isIconVisible,
    this.icon
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      obscureText: isObscure,
      decoration: InputDecoration(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15)
        ),
        contentPadding: const EdgeInsets.all(10),
        hintText: hintText,
        // suffixIcon: controller.text.isNotEmpty ? icon : SizedBox()
        suffixIcon: icon
      ),
    );
  }
}