import 'package:flutter/material.dart';

/// Palette officielle RESEAUTAGE — tokens du design system v1.0
class CouleursApp {
  CouleursApp._();

  // ---- Couleurs fondatrices ----
  static const Color bleuNuit = Color(0xFF14243A);
  static const Color ivoire = Color(0xFFF7F5F0);
  static const Color vertElectrique = Color(0xFFC6F36A);
  static const Color blanc = Color(0xFFFFFFFF);
  static const Color grisBleute = Color(0xFF8993A1);
  static const Color corail = Color(0xFFFF795B);

  // ---- Rôles sémantiques ----
  // primary
  static const Color primary = bleuNuit;
  static const Color onPrimary = blanc;
  static const Color primaryContainer = Color(0xFF213148);
  static const Color onPrimaryContainer = Color(0xFFEBF1FF);

  // accent
  static const Color accent = vertElectrique;
  static const Color onAccent = bleuNuit;
  static const Color accentSoft = Color(0xFFECFACD);
  static const Color onAccentSoft = Color(0xFF141F00);

  // coral
  static const Color coral = corail;
  static const Color onCoral = bleuNuit;
  static const Color coralSoft = Color(0xFFFFEDE9);
  static const Color onCoralSoft = Color(0xFF630F00);

  // surfaces
  static const Color surface = ivoire;
  static const Color onSurface = bleuNuit;
  static const Color surfaceCard = blanc;
  static const Color onSurfaceCard = bleuNuit;
  static const Color surfaceSubtle = Color(0xFFECE9E1);
  static const Color onSurfaceSubtle = bleuNuit;
  static const Color surfaceDark = bleuNuit;
  static const Color onSurfaceDark = ivoire;

  // texte / neutres
  static const Color muted = Color(0xFF505F78);
  static const Color onMuted = blanc;
  static const Color outline = Color(0xFFCBD2DC);
  static const Color outlineStrong = bleuNuit;

  // états
  static const Color error = Color(0xFFBA1A1A);
  static const Color onError = blanc;
  static const Color success = Color(0xFF374E00);
  static const Color onSuccess = blanc;
}