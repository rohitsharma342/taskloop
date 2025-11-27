import 'package:flutter/material.dart';
import 'constants.dart';

class AppTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      primarySwatch: MaterialColor(
        AppConstants.primaryColor.value,
        <int, Color>{
          50: AppConstants.primaryColor.withOpacity(0.1),
          100: AppConstants.primaryColor.withOpacity(0.2),
          200: AppConstants.primaryColor.withOpacity(0.3),
          300: AppConstants.primaryColor.withOpacity(0.4),
          400: AppConstants.primaryColor.withOpacity(0.5),
          500: AppConstants.primaryColor,
          600: AppConstants.primaryColor.withOpacity(0.7),
          700: AppConstants.primaryColor.withOpacity(0.8),
          800: AppConstants.primaryColor.withOpacity(0.9),
          900: AppConstants.primaryColor,
        },
      ),
      primaryColor: AppConstants.primaryColor,
      colorScheme: ColorScheme.fromSwatch(
        primarySwatch: MaterialColor(
          AppConstants.primaryColor.value,
          <int, Color>{
            50: AppConstants.primaryColor.withOpacity(0.1),
            100: AppConstants.primaryColor.withOpacity(0.2),
            200: AppConstants.primaryColor.withOpacity(0.3),
            300: AppConstants.primaryColor.withOpacity(0.4),
            400: AppConstants.primaryColor.withOpacity(0.5),
            500: AppConstants.primaryColor,
            600: AppConstants.primaryColor.withOpacity(0.7),
            700: AppConstants.primaryColor.withOpacity(0.8),
            800: AppConstants.primaryColor.withOpacity(0.9),
            900: AppConstants.primaryColor,
          },
        ),
      ).copyWith(
        background: AppConstants.backgroundColor,
        surface: AppConstants.cardColor,
      ),
      scaffoldBackgroundColor: AppConstants.backgroundColor,
      appBarTheme: AppBarTheme(
        backgroundColor: AppConstants.cardColor,
        elevation: 0,
        iconTheme: IconThemeData(color: AppConstants.textPrimary),
        titleTextStyle: TextStyle(
          color: AppConstants.textPrimary,
          fontSize: 18,
          fontWeight: FontWeight.w600,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppConstants.primaryColor,
          foregroundColor: Colors.white,
          elevation: 2,
          padding: EdgeInsets.symmetric(
            horizontal: AppConstants.paddingLarge,
            vertical: AppConstants.paddingMedium,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppConstants.borderRadius),
          ),
        ),
      ),
      cardTheme: CardThemeData(
        color: AppConstants.cardColor,
        elevation: AppConstants.cardElevation,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppConstants.borderRadius),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppConstants.borderRadius),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppConstants.borderRadius),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppConstants.borderRadius),
          borderSide: BorderSide(color: AppConstants.primaryColor),
        ),
        filled: true,
        fillColor: AppConstants.cardColor,
        contentPadding: EdgeInsets.symmetric(
          horizontal: AppConstants.paddingMedium,
          vertical: AppConstants.paddingMedium,
        ),
      ),
    );
  }
}