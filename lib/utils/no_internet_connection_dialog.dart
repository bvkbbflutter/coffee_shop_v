import 'package:flutter/material.dart';

class NoInternetConnectionDialog extends StatelessWidget {
  const NoInternetConnectionDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Oops...!'),
          Text('No Internet Connection'),
        ],
      ),
      content: const Text('Please check Your internet connection before try again.'),
      actions: [
        TextButton(
          onPressed: ()=> Navigator.pop(context),
          child: Text('ok', style: TextStyle(color: Theme.of(context).colorScheme.inversePrimary),),
        )
      ],
    );
  }
}