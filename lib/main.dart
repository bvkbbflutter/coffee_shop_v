import 'package:coffee_shop_v/0_services/auth_service/auth_gate.dart';
import 'package:coffee_shop_v/firebase_options.dart';
import 'package:coffee_shop_v/models/coffee_shop_model.dart';
import 'package:coffee_shop_v/theming/my_theme_privider.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '0_services/device_info_service/device_info_global.dart';

Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  // await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  print("Handling a background message: ${message.messageId}");
  print("Handling a background message: ${message.data}");
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
  MyDeviceInfo().getDeviceInfo();
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => MyThemeProvider()),
        ChangeNotifierProvider(create: (context) => CoffeeShopModel())
      ],
      child: const MyApp(),
    )
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: Provider.of<MyThemeProvider>(context).themeData,
      // home: MyHomePage(),
      home: const AuthGate(),
    );
  }
}