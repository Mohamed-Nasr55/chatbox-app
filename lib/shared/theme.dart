import 'package:flutter/material.dart';

class AppTheme {
  static ThemeData darkTheme = ThemeData(
    primaryColor: Color(0xff24786D),
    appBarTheme: AppBarTheme(
      backgroundColor: Color(0xff24786D),
      titleTextStyle: TextStyle(
        color: Colors.white,
        fontWeight: FontWeight.bold,
        fontSize: 20,
      ),
      centerTitle: true,
      
    )
  );
}
