// ignore_for_file: use_build_context_synchronously

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:coffee_shop_v/0_services/auth_service/cloud_firestore_service.dart';
import 'package:coffee_shop_v/0_services/connectivity_service/connectivity_service.dart';
import 'package:coffee_shop_v/0_services/global/my_global.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_sign_in/google_sign_in.dart';

class FirebaseAuthService{
  //instance of auth
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseMessaging _firebaseMessaging = FirebaseMessaging.instance;

  String? getCurrentUserEmail(){
    return _firebaseAuth.currentUser?.email ?? "";
  }
  

  ///sign in
  Future<UserCredential> signInWithEmailAndPassword({required String email, required String password, required BuildContext context}) async {
    UserCredential userCredentials;
    try{
      UserCredential userCredentials = await _firebaseAuth.signInWithEmailAndPassword(email: email, password: password);
      // Map<String, dynamic> user = {
      //   'userName' : email,
      //   'password': password,
      //   'email': email,
      // };
      // addUser(user: user, userCredential: userCredentials);
      storeDeviceInfo(email: email, uid: _firebaseAuth.currentUser!.uid, context: context );
      return userCredentials;
    }on FirebaseException
    catch(e){
      print(e);
      throw Exception(e);
    }
  }

  // google sign in
  final GoogleSignIn _googleSignIn = GoogleSignIn();
  Future signInWithGoogle(BuildContext context) async {
    if (await MyConnectivityService.isConnectedToInternet()){
      try{
        // bigin interactive sign in process
        final GoogleSignInAccount? gUser = await _googleSignIn.signIn();
        print('Google User: $gUser');
        
        //if gUser is null
        if (gUser == null) return;
        // obtain auth details from request
        final GoogleSignInAuthentication gAuth = await gUser.authentication;
        //create new credentials for user
        final credentials = GoogleAuthProvider.credential(
          accessToken: gAuth.accessToken,
          idToken: gAuth.idToken
        );
        // finally sign in
        storeDeviceInfo(email: gUser.email, uid: gUser.id, context: context);
        return _firebaseAuth.signInWithCredential(credentials);
      }catch (e) {
        if (e is PlatformException && e.code == 'sign_in_canceled') {
          print("Sign-in was canceled by the user.");
        } else {
          print("An error occurred during sign-in: $e");
        }
      }
    }else{
      MyGlobal.showNoInternetDialog(context);
    }
  }

  ///sign up
  Future<UserCredential> signUpWithEmailAndPassword({required String email, required String password, required String userName, required BuildContext context}) async{
    UserCredential? userCredentials;
    try{
      userCredentials = await _firebaseAuth.createUserWithEmailAndPassword(email: email, password: password);
      Map<String, dynamic> user = {
        'uid' : userCredentials.user!.uid,
        'userName': userName,
        'password': password,
        'email': email,
      };
      storeDeviceInfo(email: email, uid: userCredentials.user!.uid, context: context);
      return userCredentials;
    }
    on FirebaseAuthException
    catch (e) {
      if (e.code == 'email-already-in-use') {
        // Handle the specific error when the email is already in use
        MyGlobal.showErrorSnakBar(context: context, message: "The email address is already in use by another account.");
      } else {
        // Handle other errors
        MyGlobal.showSuccessSnakBar(context: context, message: "Sign-up failed: ${e.message}");
      }
      return userCredentials!;
    }
  }

  void storeDeviceInfo({required String email, required String uid, required BuildContext context}) async {
    String? token = await _firebaseMessaging.getToken() ?? "";
    print("TOKEN : $token");
    MyCloudFirestore().storeDeviceInfoAndToken(token: token, email: email, uid: uid, context: context );
  }


  ///signout
  Future<void> logout() async{
    // try{
    //     return await _firebaseAuth.signOut();
    //   }on FirebaseException
    //   catch(e){
    //     throw Exception(e);
    //   }
    try {
      User? user = _firebaseAuth.currentUser;
      if (user != null) {
        for (UserInfo userInfo in user.providerData) {
          if (userInfo.providerId == 'google.com') {
            // Google Sign-In
            await _googleSignIn.signOut();
          }
        }
        // Firebase Sign-Out (This will sign out from email/password as well)
        await _firebaseAuth.signOut();
      }
    } catch (error) {
      print("Sign out failed: $error");
    }
  }
}