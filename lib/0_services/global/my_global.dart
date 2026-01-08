import 'package:coffee_shop_v/utils/no_internet_connection_dialog.dart';
import 'package:flutter/material.dart';

class MyGlobal{
  static showNoInternetDialog(BuildContext context){
    showDialog(context: context, builder: (context)=> const NoInternetConnectionDialog());
  }

  static showInfoDialog({required BuildContext context, required String message}){
    showDialog(context: context, builder: (context)=> AlertDialog(
      content: Text(message),
      actions: [
        TextButton(onPressed: ()=> Navigator.pop(context), child: const Text("ok"))
      ],
    ));
  }

  static showSuccessSnakBar({required BuildContext context, required String message}){
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
  }
  static showErrorSnakBar({required BuildContext context, required String message}){
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message, style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold),),
      )
    );
  }
}