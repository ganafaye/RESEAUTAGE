import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Typographie RESEAUTAGE : Manrope (titres) + Inter (corps) + JetBrains Mono (données tabulaires)
class TypographieApp {
  TypographieApp._();

  // ---- Styles nommés selon le design system ----

  static TextStyle displayLg(Color c) => GoogleFonts.manrope(
        fontSize: 36,
        fontWeight: FontWeight.w800,
        height: 40 / 36,
        letterSpacing: -0.75,
        color: c,
      );

  static TextStyle displayLgMobile(Color c) => GoogleFonts.manrope(
        fontSize: 30,
        fontWeight: FontWeight.w800,
        height: 34 / 30,
        letterSpacing: -0.6,
        color: c,
      );

  static TextStyle headlineLg(Color c) => GoogleFonts.manrope(
        fontSize: 24,
        fontWeight: FontWeight.w800,
        height: 28 / 24,
        letterSpacing: -0.4,
        color: c,
      );

  static TextStyle headlineMd(Color c) => GoogleFonts.manrope(
        fontSize: 20,
        fontWeight: FontWeight.w700,
        height: 25 / 20,
        letterSpacing: -0.3,
        color: c,
      );

  static TextStyle titleMd(Color c) => GoogleFonts.manrope(
        fontSize: 16,
        fontWeight: FontWeight.w700,
        height: 22 / 16,
        letterSpacing: -0.15,
        color: c,
      );

  static TextStyle bodyLg(Color c) => GoogleFonts.inter(
        fontSize: 15,
        fontWeight: FontWeight.w400,
        height: 22 / 15,
        color: c,
      );

  static TextStyle bodyMd(Color c) => GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        height: 20 / 14,
        color: c,
      );

  static TextStyle bodySm(Color c) => GoogleFonts.inter(
        fontSize: 12,
        fontWeight: FontWeight.w500,
        height: 17 / 12,
        letterSpacing: 0.1,
        color: c,
      );

  static TextStyle labelLg(Color c) => GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        height: 18 / 14,
        color: c,
      );

  static TextStyle labelMd(Color c) => GoogleFonts.inter(
        fontSize: 12,
        fontWeight: FontWeight.w600,
        height: 16 / 12,
        letterSpacing: 0.2,
        color: c,
      );

  static TextStyle labelSm(Color c) => GoogleFonts.inter(
        fontSize: 11,
        fontWeight: FontWeight.w700,
        height: 14 / 11,
        letterSpacing: 0.5,
        color: c,
      );

  static TextStyle monoSm(Color c) => GoogleFonts.jetBrainsMono(
        fontSize: 11,
        fontWeight: FontWeight.w600,
        height: 15 / 11,
        letterSpacing: 0.2,
        color: c,
      );

  /// Sur-titre "eyebrow" (ex : "DÉMARRAGE", "INITIALISATION LOCALE")
  static TextStyle surTitre(Color c) => GoogleFonts.inter(
        fontSize: 11,
        fontWeight: FontWeight.w700,
        letterSpacing: 1.8,
        color: c,
      );

  /// TextTheme Material complet mappé sur nos styles
  static TextTheme texteTheme(Color c) => TextTheme(
        displayLarge: displayLg(c),
        displayMedium: displayLgMobile(c),
        headlineLarge: headlineLg(c),
        headlineMedium: headlineMd(c),
        headlineSmall: headlineMd(c),
        titleLarge: titleMd(c),
        titleMedium: titleMd(c),
        titleSmall: labelLg(c),
        bodyLarge: bodyLg(c),
        bodyMedium: bodyMd(c),
        bodySmall: bodySm(c),
        labelLarge: labelLg(c),
        labelMedium: labelMd(c),
        labelSmall: labelSm(c),
      );
}