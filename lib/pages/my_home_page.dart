import 'package:coffee_shop_v/utils/my_bottom_nav_bar.dart';
import 'package:coffee_shop_v/utils/my_drawer.dart';
import 'package:flutter/material.dart';

import 'cart_page.dart';
import 'shopping_page.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {

  int _tabIndex = 0;

  void navigate(int tabIndex){
    setState(() {
      _tabIndex = tabIndex;
    });
  }

  final List<Widget> tabsList = [
    ShoppingPage(), CartPage()
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Coffee Shop')),
      drawer: MyDrawer(),
      body: tabsList[_tabIndex],
      bottomNavigationBar: MyBottomNavBar(myFunction: navigate),
    );
  }
}