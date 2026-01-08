import 'package:flutter/material.dart';

class WelcomePage extends StatefulWidget {
  const WelcomePage({super.key});

  @override
  State<WelcomePage> createState() => _WelcomePageState();
}

class _WelcomePageState extends State<WelcomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.coffee, size: 150,),
              Text("Welcome To vCoffee", style: TextStyle(fontSize: 25, fontWeight: FontWeight.w500, color: Theme.of(context).colorScheme.inversePrimary),)
            ],
          ),
        )
      ),
    );
  }
}