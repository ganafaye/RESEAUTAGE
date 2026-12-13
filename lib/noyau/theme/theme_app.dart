import 'package:flutter/material.dart';
import 'couleurs_app.dart';
import 'espacements_app.dart';
import 'typographie_app.dart';

class ThemeApp {
  ThemeApp._();

  static ThemeData clair() {
    final base = ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: CouleursApp.surface,
      colorScheme: const ColorScheme.light(
        primary: CouleursApp.primary,
        onPrimary: CouleursApp.onPrimary,
        primaryContainer: CouleursApp.primaryContainer,
        onPrimaryContainer: CouleursApp.onPrimaryContainer,
        secondary: CouleursApp.accent,
        onSecondary: CouleursApp.onAccent,
        tertiary: CouleursApp.coral,
        onTertiary: CouleursApp.onCoral,
        surface: CouleursApp.surface,
        onSurface: CouleursApp.onSurface,
        error: CouleursApp.error,
        onError: CouleursApp.onError,
        outline: CouleursApp.outline,
      ),
    );

    final texte = TypographieApp.texteTheme(CouleursApp.onSurface);

    return base.copyWith(
      textTheme: texte,
      appBarTheme: AppBarTheme(
        backgroundColor: CouleursApp.surface,
        foregroundColor: CouleursApp.onSurface,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: texte.titleLarge,
      ),
      cardTheme: CardThemeData(
        color: CouleursApp.surfaceCard,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(EspacementsApp.rDefault),
          side: const BorderSide(color: CouleursApp.outline, width: 1),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: CouleursApp.accent,
          foregroundColor: CouleursApp.onAccent,
          minimumSize: const Size(0, 52),
          elevation: 0,
          textStyle: texte.labelLarge?.copyWith(
            fontSize: 15,
            fontWeight: FontWeight.w700,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(EspacementsApp.rDefault),
            side: const BorderSide(color: CouleursApp.outlineStrong, width: 1.5),
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: CouleursApp.onSurface,
          minimumSize: const Size.fromHeight(52),
          side: const BorderSide(color: CouleursApp.outlineStrong, width: 1.5),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(EspacementsApp.rDefault),
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: CouleursApp.primary,
          textStyle: texte.labelLarge,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: CouleursApp.surfaceCard,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        hintStyle: const TextStyle(color: CouleursApp.grisBleute),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(EspacementsApp.rDefault),
          borderSide: const BorderSide(color: CouleursApp.outline, width: 1),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(EspacementsApp.rDefault),
          borderSide: const BorderSide(color: CouleursApp.outline, width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(EspacementsApp.rDefault),
          borderSide: const BorderSide(color: CouleursApp.outlineStrong, width: 1.5),
        ),
      ),
      dividerTheme: const DividerThemeData(
        color: CouleursApp.outline,
        thickness: 1,
        space: 1,
      ),
      chipTheme: base.chipTheme.copyWith(
        backgroundColor: CouleursApp.surfaceCard,
        side: const BorderSide(color: CouleursApp.outline),
        labelStyle: texte.labelMedium,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(EspacementsApp.rFull),
        ),
      ),
    );
  }
}