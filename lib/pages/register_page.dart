import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:coffee_shop_v/0_services/global/my_global.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../0_services/auth_service/firebase_auth_service.dart';
import '../utils/my_button.dart';
import '../utils/my_textfield.dart';
import '../utils/pre_loader.dart';


class RegisterPage extends StatefulWidget {
  final Function()? onTap;
  const RegisterPage({super.key, required this.onTap});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {

  final TextEditingController _userNameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  Future<void> _onRegister(String email, String password) async {
    showDialog(context: context, builder: (context)=> const MyPreLoader());
    final FirebaseAuthService fbas = FirebaseAuthService();
      if (_passwordController.text == _confirmPasswordController.text) {
        fbas.signUpWithEmailAndPassword(
          email: email.trim(),
          password: password.trim(),
          userName: _userNameController.text.trim(),
          context: context
        ).then((value) async {
            // for popping the refresh indicator
            Navigator.pop(context);
            // await _addUserInFirebaseDatabase();
            // debugPrint('Register success');
            if (mounted){
              MyGlobal.showSuccessSnakBar(context: context, message: "Account Created Successfully");
            }
        }).catchError((error) async {
            Navigator.pop(context);
            print('Error creation failed');
        });
      }
      else{
        Navigator.pop(context);
        // showToast(message: "Password and Confirm Password should match");
        // print("Password and Confirm Password should match");
        MyGlobal.showInfoDialog(context: context, message: "Password and Confirm Password should match");
      }
    }

    // Future<void> _addUserInFirebaseDatabase() async {
    //   // _firestore.collection('users').add(user);
    //   // _firestore.collection('users').snapshots().map((event) => event);
    //   String userId = "${_auth.currentUser!.email!.split('@')[0]}_${_auth.currentUser!.uid}";
    //   Map<String, dynamic> userMapData = {
    //     'email': _emailController.text.trim(),
    //     'password': _passwordController.text.trim(),
    //     'uid': _auth.currentUser!.uid,
    //     'userName': _userNameController.text.trim(),
    //   };
      
    //   _firestore.collection('users')
    //   .doc(userId)
    //   .set({
    //     'user_details': userMapData
    //   }, SetOptions(merge: true));
    // }

    bool _isPasswordVisible1 = false;
    bool _isPasswordVisible2 = false;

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
              children: [
                ///icon
                const Icon(Icons.person, size: 80,),
                const SizedBox(height: 20,),
                Text('Welcome to bbChat App', style: Theme.of(context).textTheme.headlineLarge),
                const SizedBox(height: 15,),

                Text('Register here', style: Theme.of(context).textTheme.labelMedium,),
                const SizedBox(height: 15,),

                ///User name
                MyTextField(hintText: 'User Name', isObscure: false, controller: _userNameController,isIconVisible: false),
                const SizedBox(height: 10,),

                ///email
                MyTextField(hintText: 'Email', isObscure: false, controller: _emailController, isIconVisible: false),
                const SizedBox(height: 10,),

                // MyTextField(
                //   hintText: 'Password',
                  
                //   controller: _passwordController,
                //   isIconVisible: true,
                //   icon: IconButton(
                //     icon: Icon(
                //       _isPasswordVisible ? Icons.visibility : Icons.visibility_off,
                //     ),
                //     onPressed: () {
                //       setState(() {
                //         _isPasswordVisible = !_isPasswordVisible;
                //       });
                //     },
                //   ),
                // ),

                ///password
                MyTextField(
                  hintText: 'Password', isObscure: !_isPasswordVisible1, controller: _passwordController, isIconVisible: true, 
                  icon: IconButton(
                    icon: Icon(
                      _isPasswordVisible1 ? Icons.visibility : Icons.visibility_off,
                    ),
                    onPressed: () {
                      setState(() {
                        _isPasswordVisible1 = !_isPasswordVisible1;
                      });
                    },
                  ),
                ),
                const SizedBox(height: 10,),

                ///confirm Password
                MyTextField(
                  hintText: 'Confirm Password', isObscure: !_isPasswordVisible2, controller: _confirmPasswordController, isIconVisible: true,
                  icon: IconButton(
                    icon: Icon(
                      _isPasswordVisible2 ? Icons.visibility : Icons.visibility_off,
                    ),
                    onPressed: () {
                      setState(() {
                        _isPasswordVisible2 = !_isPasswordVisible2;
                      });
                    },
                  ),
                ),
                const SizedBox(height: 10,),

                ///login button
                MyButton(
                  label: "Register",
                  onTap: (){
                    _onRegister(_emailController.text.trim(), _passwordController.text.trim());
                  },
                ),
                const SizedBox(height: 10,),

                ///register if new user
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text("Already have an account?",),
                    GestureDetector(
                      onTap: widget.onTap,
                      child: Text('Login',  style: Theme.of(context).textTheme.labelSmall,)
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}