import 'package:coffee_shop_v/theming/my_theme_data.dart';
import 'package:flutter/material.dart';

class MyThemeProvider extends ChangeNotifier{

  // initially set the theming as light mode
  ThemeData _themeData = MyThemeData.lightMode;

  // setter for theeme data
  set themeData(ThemeData themeData){
    _themeData = themeData;
  }

  // getter for theme data
  ThemeData get themeData => _themeData;

  // a boolean getter for is dark mode
  bool get isDarkMode => _themeData == MyThemeData.darkMode;

  // a simple method for toggling between light mode and dark
  void toggleTheme(){
    themeData = _themeData == MyThemeData.lightMode
      ? MyThemeData.darkMode
      : MyThemeData.lightMode;
    
    notifyListeners();
  }
}