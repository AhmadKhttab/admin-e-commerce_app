import 'package:admin_e_commerce_app/core/constant/colors.dart';
import 'package:flutter/material.dart';

ThemeData englishTheme = ThemeData(
  appBarTheme: AppBarTheme(
    backgroundColor: colorApp.primary,
    centerTitle: true,
    elevation: 0,
    iconTheme: IconThemeData(color: colorApp.white),
    titleTextStyle: TextStyle(
      fontFamily: 'Cairo',
      color: colorApp.white,
      fontSize: 25,
      fontWeight: FontWeight.bold,
    ),
  ),
  floatingActionButtonTheme: FloatingActionButtonThemeData(
    backgroundColor: colorApp.primary,
  ),
  fontFamily: 'Playfairdisplay',
  textTheme: TextTheme(
    headlineSmall: TextStyle(
      fontSize: 22,
      color: colorApp.black,
      fontWeight: FontWeight.bold,
    ),
    headlineMedium: TextStyle(
      fontSize: 26,
      color: colorApp.black,
      fontWeight: FontWeight.bold,
    ),
    bodySmall: TextStyle(
      height: 2,
      fontSize: 17,
      color: colorApp.black,
      fontWeight: FontWeight.bold,
    ),
  ),
);

ThemeData arabicTheme = ThemeData(
  fontFamily: 'Cairo',
  textTheme: TextTheme(
    headlineSmall: TextStyle(
      fontSize: 22,
      color: colorApp.black,
      fontWeight: FontWeight.bold,
    ),
    headlineMedium: TextStyle(
      fontSize: 26,
      color: colorApp.black,
      fontWeight: FontWeight.bold,
    ),
    bodySmall: TextStyle(
      height: 2,
      fontSize: 17,
      color: colorApp.black,
      fontWeight: FontWeight.bold,
    ),
  ),
);
