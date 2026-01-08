// ignore_for_file: use_build_context_synchronously

import 'package:coffee_shop_v/pages/forgot_password_page.dart';
import 'package:coffee_shop_v/utils/pre_loader.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../0_services/auth_service/firebase_auth_service.dart';
import '../0_services/connectivity_service/connectivity_service.dart';
import '../0_services/global/my_global.dart';
import '../utils/my_button.dart';
import '../utils/my_textfield.dart';

class LoginPage extends StatefulWidget {
  final Function()? onTap;
  const LoginPage({super.key, required this.onTap});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {

  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _isPasswordVisible = false;

    final FirebaseAuthService _firebaseAuthService = FirebaseAuthService();

  Future<void> onLogin(String email, String password, BuildContext context) async {
    showDialog(context: context, builder: (context)=> const MyPreLoader());
    print(email);
    // initially we are checking the internet connection
    if (await MyConnectivityService.isConnectedToInternet()){
      try {
        UserCredential value = await _firebaseAuthService.signInWithEmailAndPassword(
          email: email.trim(),
          password: password.trim(),
          context: context
        );
        Navigator.pop(context);
        // Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => AuthGate()));
        // print('login success');
        MyGlobal.showSuccessSnakBar(context: context, message: "Login Successfull...!");
      } on FirebaseAuthException catch (e) {
        Navigator.pop(context);
        String errorMessage;
        switch (e.code) {
          case 'invalid-email':
            errorMessage = "The email address is not valid.";
            break;
          case 'user-disabled':
            errorMessage = "This user has been disabled.";
            break;
          case 'user-not-found':
            errorMessage = "No user found with this email.";
            break;
          case 'wrong-password':
            errorMessage = "Incorrect password.";
            break;
          default:
            errorMessage = "An unknown error occurred.";
        }
        if (mounted){
          showDialog(
            context: context,
            builder: (context) => AlertDialog(
              title: const Text("Login Error"),
              content: Text(errorMessage),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                  child: const Text("OK"),
                ),
              ],
            ),
          );
        }
      } catch (e) {
        // Handle other types of exceptions if necessary
        Navigator.pop(context);
        if (mounted){
          showDialog(
            context: context,
            builder: (context) => AlertDialog(
              title: const Text("Login Error"),
              content: const Text("An unexpected error occurred. Please try again."),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                  child: const Text("OK"),
                ),
              ],
            ),
          );
        }
      }
    }else{
      Navigator.pop(context);
      MyGlobal.showNoInternetDialog(context);
    }
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                /// icon
                const Icon(Icons.person, size: 80,),
                const SizedBox(height: 15,),
                const Text('Welcome to vCoffee', style: TextStyle(fontSize: 35, fontWeight: FontWeight.w600)),
                const SizedBox(height: 10,),
                
                const Text('Login here', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
                const SizedBox(height: 15,),
            
                ///email
                MyTextField(
                  hintText: 'Email',
                  isObscure: false,
                  controller: _emailController,
                  isIconVisible: false,
                ),
                const SizedBox(height: 10,),
                  
                ///password
                MyTextField(
                  hintText: 'Password',
                  isObscure: !_isPasswordVisible,
                  controller: _passwordController,
                  isIconVisible: true,
                  icon: IconButton(
                    icon: Icon(
                      _isPasswordVisible ? Icons.visibility : Icons.visibility_off,
                    ),
                    onPressed: () {
                      setState(() {
                        _isPasswordVisible = !_isPasswordVisible;
                      });
                    },
                  ),
                ),
                const SizedBox(height: 10,),
                ///forgot password
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context)=> const ForgotPasswordPage())),
                      child: Text('forgot password?', style: Theme.of(context).textTheme.labelSmall)),
                  ],
                ),
                const SizedBox(height: 10,),
                  
                ///login button
                MyButton(label: "Login", onTap: (){
                  // print('${_emailController.text}');
                  onLogin(_emailController.text, _passwordController.text, context);
                },),
                const SizedBox(height: 10,),
                  
                ///register if new user
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text("Don't have an account?  ",),
                    GestureDetector(
                      onTap: widget.onTap,
                      child: Text('Register', style: Theme.of(context).textTheme.labelSmall)
                    ),
                  ],
                ),
                const SizedBox(height: 20,),
                const Text('or', style: TextStyle(fontWeight: FontWeight.w500, fontSize: 18)),
                // IconButton(
                //   iconSize: 50,
                //   onPressed: (){
                //   },
                //   icon: const Icon(Icons.g_mobiledata)
                // )
                const SizedBox(height: 20,),
                GestureDetector(
                  onTap: (){
                    _onSIgnInWithGoogle();
                  },
                  child: CircleAvatar(
                    backgroundColor: Colors.white.withOpacity(0),
                    child: Image.asset('assets/png/google.png',)
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _onSIgnInWithGoogle() async {
    showDialog(context: context, builder: (context)=> const MyPreLoader());
    try{
      await _firebaseAuthService.signInWithGoogle(context);
      Navigator.pop(context);
      MyGlobal.showSuccessSnakBar(context: context, message: "Login Successfull...!");
    }catch(e){
      Navigator.pop(context);
      print("Unable to Sign in using google : $e");
    }
  }
}