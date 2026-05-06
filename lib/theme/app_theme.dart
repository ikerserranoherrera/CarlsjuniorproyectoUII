import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  static const Color primaryColor = Color(0xFF000000); // Black
  static const Color secondaryColor = Color(0xFFFFCD00); // Gold
  static const Color backgroundColor = Color(0xFF1A1A1A); // Matte Black
  static const Color textColor = Color(0xFFFFFFFF); // White
  static const Color errorColor = Color(0xFFCF6679);

  static ThemeData get darkTheme {
    return ThemeData(
      brightness: Brightness.dark,
      primaryColor: primaryColor,
      scaffoldBackgroundColor: backgroundColor,
      colorScheme: const ColorScheme.dark(
        primary: primaryColor,
        secondary: secondaryColor,
        surface: backgroundColor,
        background: backgroundColor,
        error: errorColor,
        onPrimary: textColor,
        onSecondary: primaryColor,
        onSurface: textColor,
        onBackground: textColor,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: primaryColor,
        elevation: 0,
        centerTitle: true,
        iconTheme: IconThemeData(color: secondaryColor),
        titleTextStyle: TextStyle(
          color: secondaryColor,
          fontSize: 24,
          fontWeight: FontWeight.bold,
          fontFamily: 'Impact', // Fallback, will use GoogleFonts in main if needed
        ),
      ),
      textTheme: TextTheme(
        displayLarge: GoogleFonts.robotoCondensed(
          color: textColor,
          fontSize: 32,
          fontWeight: FontWeight.bold,
        ),
        displayMedium: GoogleFonts.robotoCondensed(
          color: textColor,
          fontSize: 28,
          fontWeight: FontWeight.bold,
        ),
        bodyLarge: GoogleFonts.openSans(
          color: textColor,
          fontSize: 16,
        ),
        bodyMedium: GoogleFonts.openSans(
          color: textColor,
          fontSize: 14,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: secondaryColor,
          foregroundColor: primaryColor,
          textStyle: GoogleFonts.robotoCondensed(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: primaryColor,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: secondaryColor),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: Colors.grey.shade700),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: secondaryColor, width: 2),
        ),
        labelStyle: GoogleFonts.openSans(color: Colors.grey.shade400),
        hintStyle: GoogleFonts.openSans(color: Colors.grey.shade600),
      ),
    );
  }
}
