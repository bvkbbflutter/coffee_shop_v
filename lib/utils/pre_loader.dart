import 'package:flutter/material.dart';

class MyPreLoader extends StatelessWidget {
  const MyPreLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: CircularProgressIndicator()
    );
  }
}