import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Constants {
  static const Color portalGreen = Color(0xFF00FF9C);
  static const Color spaceBlue = Color(0xFF1A1A40);
  static const Color accentPurple = Color(0xFF9C27B0);

  // Light Theme
  static final ThemeData lightTheme = ThemeData(
    primaryColor: portalGreen,
    scaffoldBackgroundColor: Colors.grey.shade100,
    appBarTheme: AppBarTheme(
      backgroundColor: portalGreen,
      titleTextStyle: GoogleFonts.orbitron(
        fontSize: 22,
        fontWeight: FontWeight.bold,
        color: Colors.black,
      ),
      iconTheme: const IconThemeData(color: Colors.black),
      centerTitle: true,
    ),
    textTheme: GoogleFonts.robotoTextTheme().copyWith(
      titleLarge: GoogleFonts.montserrat(
        fontSize: 22,
        fontWeight: FontWeight.bold,
        color: portalGreen,
      ),
      bodyMedium: GoogleFonts.poppins(
        fontSize: 18,
        color: Colors.black87,
      ),
    ),
    cardTheme: CardThemeData(
      color: Colors.white,
      shadowColor: portalGreen,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
    ),
  );

  // Dark Theme
  static final ThemeData darkTheme = ThemeData(
    primaryColor: portalGreen,
    scaffoldBackgroundColor: spaceBlue,
    appBarTheme: AppBarTheme(
      backgroundColor: portalGreen,
      titleTextStyle: GoogleFonts.orbitron(
        fontSize: 22,
        fontWeight: FontWeight.bold,
        color: Colors.black,
      ),
      iconTheme: const IconThemeData(color: Colors.black),
      centerTitle: true,
    ),
    textTheme: GoogleFonts.robotoTextTheme().copyWith(
      titleLarge: GoogleFonts.montserrat(
        fontSize: 22,
        fontWeight: FontWeight.bold,
        color: portalGreen,
      ),
      bodyMedium: GoogleFonts.poppins(
        fontSize: 18,
        color: Colors.white,
      ),
    ),
    cardTheme: CardThemeData(
      color: Colors.grey[900],
      shadowColor: portalGreen,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
    ),
  );
}