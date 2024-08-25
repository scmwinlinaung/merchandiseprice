import 'package:flutter/material.dart';
import 'package:myanmarmarketprice/constants/color_constant.dart';

class ThemeConstant {
  static final lightTheme = ThemeData(
    scaffoldBackgroundColor: Colors.white,
    appBarTheme: const AppBarTheme(
        iconTheme: IconThemeData(color: Colors.white),
        color: ColorConstant.primary),
    primaryColor: ColorConstant.primary,
    indicatorColor: const Color(0xff5e87d4),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: ColorConstant.secondary),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        elevation: 0.5,
        backgroundColor: ColorConstant.primary,
      ),
    ),
    textTheme: const TextTheme(
      displayLarge: TextStyle(
        // color: ColorConstant.secondary,
        fontSize: 25,
        fontWeight: FontWeight.w600,
      ),
      titleLarge: TextStyle(
        color: Colors.white,
        fontSize: 18,
        fontWeight: FontWeight.bold,
      ),
      titleMedium: TextStyle(
        // color: ColorConstant.secondary,
        fontSize: 18,
        fontWeight: FontWeight.w300,
      ),
      titleSmall: TextStyle(
        // color: ColorConstant.secondary,
        fontSize: 18,
        fontWeight: FontWeight.w300,
        decoration: TextDecoration.underline,
      ),
      labelLarge: TextStyle(
        color: Colors.yellow,
        fontSize: 18,
        fontWeight: FontWeight.w300,
      ),
      bodyLarge: TextStyle(
        // color: ColorConstant.secondary,
        fontSize: 17,
        fontWeight: FontWeight.normal,
      ),
      bodyMedium: TextStyle(
        // color: ColorConstant.secondary,
        fontSize: 15,
        fontWeight: FontWeight.normal,
      ),
    ),
    colorScheme: ColorScheme.fromSwatch().copyWith(
        brightness: Brightness.light,
        primary: ColorConstant.primary,
        primaryContainer: ColorConstant.primaryContainer,
        secondary: ColorConstant.secondary,
        secondaryContainer: ColorConstant.secondaryContainer,
        tertiary: ColorConstant.tertiary,
        tertiaryContainer: ColorConstant.tertiaryContainer),
  );

  static final darkTheme = ThemeData(
    appBarTheme: const AppBarTheme(
        iconTheme: IconThemeData(color: Colors.white),
        color: ColorConstant.primary),
    primaryColor: ColorConstant.darkPrimary,
    iconTheme: IconThemeData(
      color: Colors.lightBlue.shade200,
      opacity: 0.8,
    ),
    colorScheme: ColorScheme.fromSwatch().copyWith(
        brightness: Brightness.dark,
        primary: ColorConstant.darkPrimary,
        primaryContainer: ColorConstant.darkPrimaryContainer,
        secondary: ColorConstant.darkSecondary,
        secondaryContainer: ColorConstant.darkSecondaryContainer,
        tertiary: ColorConstant.darkTertiary,
        tertiaryContainer: ColorConstant.darkTertiaryContainer),
    textTheme: const TextTheme(
      displayLarge: TextStyle(
        color: ColorConstant.darkSecondary,
        fontSize: 25,
        fontWeight: FontWeight.w600,
      ),
      titleLarge: TextStyle(
        color: Colors.white,
        fontSize: 18,
        fontWeight: FontWeight.w600,
      ),
      titleMedium: TextStyle(
        color: ColorConstant.darkSecondary,
        fontSize: 18,
        fontWeight: FontWeight.w300,
      ),
      titleSmall: TextStyle(
        color: ColorConstant.darkSecondary,
        fontSize: 18,
        fontWeight: FontWeight.w300,
        decoration: TextDecoration.underline,
      ),
      labelLarge: TextStyle(
        color: Colors.white,
        fontSize: 18,
        fontWeight: FontWeight.w300,
      ),
      bodyLarge: TextStyle(
        color: ColorConstant.darkSecondary,
        fontSize: 17,
        fontWeight: FontWeight.normal,
      ),
      bodyMedium: TextStyle(
        color: ColorConstant.darkSecondary,
        fontSize: 15,
        fontWeight: FontWeight.normal,
      ),
    ),
  );
}
