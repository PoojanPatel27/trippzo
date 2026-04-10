import 'package:flutter/material.dart';

class AppTheme {
  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,

    // 🔹 Colors
    primaryColor: const Color(0xFF2DA7C7),
    scaffoldBackgroundColor: const Color(0xFFF5F5F5),

    // 🔹 AppBar
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.white,
      elevation: 0,
      iconTheme: IconThemeData(color: Colors.black),
    ),

    // 🔹 Text Theme
    textTheme: const TextTheme(
      headlineMedium: TextStyle(
        fontFamily: "Poppins",
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: Color(0xFF1C1C1C),
      ),
      bodyMedium: TextStyle(
        fontFamily: "Poppins",
        fontSize: 14,
        color: Color(0xFF777777),
      ),
    ),

    // 🔹 Buttons
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFF2DA7C7),
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        textStyle: const TextStyle(
          fontFamily: "Poppins",
          fontWeight: FontWeight.w600,
        ),
      ),
    ),

    // 🔹 Indicators / dots
    colorScheme: const ColorScheme.light(
      primary: Color(0xFF2DA7C7),
      secondary: Color(0xFFFF7A00),
    ),
  );
}