import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../theming/my_theme_privider.dart';

class MySettingsPage extends StatefulWidget {
  const MySettingsPage({super.key});

  @override
  State<MySettingsPage> createState() => _MySettingsPageState();
}

class _MySettingsPageState extends State<MySettingsPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: Column(
        children: [
          Card(
            color: Theme.of(context).colorScheme.background.withOpacity(.2),
            child: ListTile(
              title: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Dark Mode'),
                  Switch(
                    onChanged: (value)=> Provider.of<MyThemeProvider>(context, listen: false).toggleTheme(),
                    value: Provider.of<MyThemeProvider>(context, listen:false).isDarkMode,
                  )
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}