import 'package:flutter/material.dart';
import 'package:google_nav_bar/google_nav_bar.dart';

class MyBottomNavBar extends StatefulWidget {
  final Function(int tabIndex) myFunction;
  const MyBottomNavBar({
    super.key,
    required this.myFunction
  });

  @override
  State<MyBottomNavBar> createState() => _MyBottomNavBarState();
}

class _MyBottomNavBarState extends State<MyBottomNavBar> {

  @override
  Widget build(BuildContext context) {
    return Container(
      child: GNav(
        color: Theme.of(context).colorScheme.primary,
        mainAxisAlignment: MainAxisAlignment.center,
        onTabChange: (value) => widget.myFunction(value),
        tabBorderRadius: 20,
        tabs: [
          GButton(
            icon: Icons.home,
            text: "Home",
          ),
          GButton(
            icon: Icons.trolley,
            text: "Cart",
          )
        ],
      )
    );
  }
}

  