import 'package:coffee_shop_v/pages/my_settings_page.dart';
import 'package:flutter/material.dart';

import '../0_services/auth_service/firebase_auth_service.dart';

class MyDrawer extends StatelessWidget {
  MyDrawer({super.key});

  final FirebaseAuthService _firebaseAuthService = FirebaseAuthService();

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        children:[
          const DrawerHeader(child: Icon(Icons.coffee_maker, size: 80,)),

          Padding(
            padding: const EdgeInsets.only(left: 20),
            child: ListTile(
              leading: Icon(Icons.coffee),
              title: const Text('Home'),
              onTap: (){
                Navigator.pop(context);
              },
            ),
          ),

          // code for Settings page
          Padding(
            padding: const EdgeInsets.only(left: 20),
            child: ListTile(
              leading: const Icon(Icons.settings),
              title: const Text('Settings'),
              onTap: (){
                Navigator.pop(context);
                Navigator.push(context, MaterialPageRoute(builder: (context)=> MySettingsPage()));
              },
            ),
          ),
          Expanded(child: SizedBox()),

          Padding(
            padding: const EdgeInsets.only(left: 20),
            child: ListTile(
              leading: const Icon(Icons.logout),
              title: const Text('Logout'),
              onTap: (){
                Navigator.pop(context);
                _firebaseAuthService.logout();
              },
            ),
          )
        ]
      ),
    );
  }
}