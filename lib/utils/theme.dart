import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

const plum = Color(0xFF4A154B);
const violet = Color(0xFF7C3085);
const brandGradient = LinearGradient(
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
  colors: [plum, violet],
);

ThemeData buildTheme() {
  final rounded = OutlineInputBorder(
    borderRadius: BorderRadius.circular(14),
    borderSide: BorderSide.none,
  );

  return ThemeData(
    colorScheme: ColorScheme.fromSeed(seedColor: plum, primary: plum),
    scaffoldBackgroundColor: const Color(0xFFF7F4F8),
    textTheme: GoogleFonts.poppinsTextTheme(),
    appBarTheme: const AppBarTheme(
      backgroundColor: plum,
      foregroundColor: Colors.white,
    ),
    badgeTheme: const BadgeThemeData(backgroundColor: Color(0xFFE01E5A)),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: const Color(0xFFF0EBF2),
      border: rounded,
      enabledBorder: rounded,
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        shape:
        RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
    ),
  );
}

