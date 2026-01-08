// ignore_for_file: prefer_const_constructors, avoid_print

import 'package:coffee_shop_v/utils/my_button.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../utils/my_textfield.dart';

class ForgotPasswordPage extends StatefulWidget {
  const ForgotPasswordPage({super.key});

  @override
  State<ForgotPasswordPage> createState() => _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends State<ForgotPasswordPage> {

  final _emailController = TextEditingController();

  Future onReset()async {
    await FirebaseAuth.instance.sendPasswordResetEmail(email: _emailController.text.trim())
    .then((value) => showDialog(context: context, builder: (context)=> AlertDialog(
      content: Text("Password Reset link sent to ${_emailController.text} successfully, Please check email"),
    )))
    .catchError((error)=> showDialog(context: context, builder: (context)=> AlertDialog(
      content: Text(error.message.toString()),
    )));
  }

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.background,
        title: Text("Password Reset"),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(height: 15,),
            Text("You will get password reset link to this email",),
            SizedBox(height: 15,),
      
            MyTextField(
              isObscure: false,
              hintText: "Email",
              controller: _emailController,
              isIconVisible: true,
            ),
      
            // Container(
            //   decoration: BoxDecoration(
            //     color: Colors.grey.shade100,
            //     border: Border.all(color: Colors.white),
            //     borderRadius: BorderRadius.circular(15)
            //   ),
            //   child: Padding(
            //     padding: const EdgeInsets.only(left:20),
            //     child: TextFormField(
            //       validator: (value){
            //         return _emailController.text.contains("@") ? "" : "Enter Valid Email";
            //       },
            //       controller: _emailController,
            //       decoration: const InputDecoration(
            //         border: InputBorder.none,
            //         // label: Text("Email"),
            //         hintText:
            //       ),
            //     ),
            //   ),
            // ),
      
            SizedBox(height: 15,),
            MyButton(label: "Submit", onTap: onReset)
          ],
        ),
      ),
    );
  }
}