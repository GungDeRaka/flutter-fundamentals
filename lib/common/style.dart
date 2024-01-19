import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

const Color primaryColor = Color(0xff739072);
const Color secondaryColor = Color(0xffD2E3C8);

final TextTheme myTextTheme = TextTheme(
  displayLarge: GoogleFonts.merriweather(
      fontSize: 92,
      fontWeight: FontWeight.w300,
      letterSpacing: -1.5,
      color: primaryColor),
  displayMedium: GoogleFonts.merriweather(
      fontSize: 57,
      fontWeight: FontWeight.w300,
      letterSpacing: -0.5,
      color: primaryColor),
  displaySmall: GoogleFonts.merriweather(
      fontSize: 46, fontWeight: FontWeight.w400, color: primaryColor),
  headlineMedium: GoogleFonts.merriweather(
      fontSize: 32,
      fontWeight: FontWeight.w400,
      letterSpacing: 0.25,
      color: primaryColor),
  headlineSmall: GoogleFonts.merriweather(
      fontSize: 23, fontWeight: FontWeight.w400, color: primaryColor),
  titleLarge: GoogleFonts.merriweather(
      fontSize: 19,
      fontWeight: FontWeight.w500,
      letterSpacing: 0.15,
      color: primaryColor),
  titleMedium: GoogleFonts.merriweather(
      fontSize: 15,
      fontWeight: FontWeight.w400,
      letterSpacing: 0.15,
      color: primaryColor),
  titleSmall: GoogleFonts.merriweather(
      fontSize: 13,
      fontWeight: FontWeight.w500,
      letterSpacing: 0.1,
      color: primaryColor),
  bodyLarge: GoogleFonts.libreFranklin(
      fontSize: 16,
      fontWeight: FontWeight.w400,
      letterSpacing: 0.5,
      color: primaryColor),
  bodyMedium: GoogleFonts.libreFranklin(
      fontSize: 14,
      fontWeight: FontWeight.w400,
      letterSpacing: 0.25,
      color: primaryColor),
  labelLarge: GoogleFonts.libreFranklin(
      fontSize: 14,
      fontWeight: FontWeight.w500,
      letterSpacing: 1.25,
      color: primaryColor),
  bodySmall: GoogleFonts.libreFranklin(
      fontSize: 12,
      fontWeight: FontWeight.w400,
      letterSpacing: 0.4,
      color: primaryColor),
  labelSmall: GoogleFonts.libreFranklin(
      fontSize: 10,
      fontWeight: FontWeight.w400,
      letterSpacing: 1.5,
      color: primaryColor),
);
