import 'package:flutter/material.dart';
import 'package:sarmad/core/theme/app_palette.dart';

class AppTheme {
  static final lightThemeMode = ThemeData.light().copyWith(
    scaffoldBackgroundColor: AppPalette.backgroundColor,
    appBarTheme: const AppBarTheme(
      backgroundColor: AppPalette.whiteColor,
      elevation: 0,
      centerTitle: true,
      titleTextStyle: TextStyle(
        color: AppPalette.textPrimary,
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ),
      iconTheme: IconThemeData(color: AppPalette.textPrimary),
    ),
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppPalette.primaryColor,
      primary: AppPalette.primaryColor,
    ),
    tabBarTheme: const TabBarThemeData(
      labelColor: AppPalette.primaryColor,
      unselectedLabelColor: AppPalette.greyColor,
      indicatorColor: AppPalette.primaryColor,
    ),
  );
}