import 'package:flutter/material.dart';
import 'package:movie_box/gen/colors.gen.dart';
import 'package:movie_box/gen/fonts.gen.dart';

class AppTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      fontFamily: FontFamily.poppins,
      scaffoldBackgroundColor:
          ColorName.scaffoldBackground, // Updated to #DBDBDF
      colorScheme: const ColorScheme.light(
        primary: ColorName.primaryDark,
        secondary: ColorName.blue,
        tertiary: ColorName.pink,
        surface: ColorName.scaffoldBackground,
      ),
      textTheme: const TextTheme().apply(
        bodyColor: ColorName.primaryDark,
        displayColor: ColorName.primaryDark,
        fontFamily: FontFamily.poppins,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: ColorName.white, // Updated to White
        elevation: 0,
        iconTheme: IconThemeData(color: ColorName.primaryDark),
        titleTextStyle: TextStyle(
          color: ColorName.primaryDark,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      fontFamily: FontFamily.poppins,
      scaffoldBackgroundColor: ColorName.primaryDark,
      colorScheme: const ColorScheme.dark(
        primary: ColorName.primaryDark,
        secondary: ColorName.blue,
        tertiary: ColorName.pink,
        surface: ColorName.primaryDark,
      ),
      textTheme: const TextTheme().apply(
        bodyColor: ColorName.white,
        displayColor: ColorName.white,
        fontFamily: FontFamily.poppins,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: ColorName.primaryDark,
        elevation: 0,
        iconTheme: IconThemeData(color: ColorName.white),
        titleTextStyle: TextStyle(
          color: ColorName.white,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
