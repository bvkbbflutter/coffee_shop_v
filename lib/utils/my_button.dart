import 'package:flutter/material.dart';

class MyButton extends StatelessWidget {
  final String label;
  final Function()? onTap;
  const MyButton({super.key, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: ElevatedButton(
            onPressed: onTap, child: Text(label, style: TextStyle(color: Theme.of(context).colorScheme.inversePrimary),)
          ),
        ),
      ],
    );
    // return GestureDetector(
    //   onTap:onTap,
    //   child: Container(
    //     alignment: Alignment.center,
    //     padding: EdgeInsets.symmetric(vertical: 10),
    //     decoration: BoxDecoration(
    //       color: Theme.of(context).colorScheme.inversePrimary,
    //       borderRadius: BorderRadius.circular(12)
    //     ),
    //     child: Text('$label',
    //       style: TextStyle(
    //         fontWeight: FontWeight.bold,
    //         fontSize: 20
    //       ),
    //     ),
    //   ),
    // );
  }
}