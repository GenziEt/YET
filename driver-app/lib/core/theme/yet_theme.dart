import 'package:flutter/material.dart';

/// MET driver experience — high-contrast, calm fleet-operations design system.
/// Semantic status colors remain distinct from the brand color so trip states
/// and safety messages retain their established meaning.
abstract final class YetTheme {
  static const Color primary = Color(0xFF174B78);
  static const Color onPrimary = Colors.white;
  static const Color tracking = Color(0xFFC34C58);
  static const Color idle = Color(0xFF19866A);
  static const Color surfaceTint = Color(0xFFEAF2F9);
  static const Color warnBg = Color(0xFFFFF5E5);
  static const Color warnFg = Color(0xFF946114);
  static const Color errorBg = Color(0xFFFCEDEF);
  static const Color errorFg = Color(0xFFB64250);
  static const Color okBg = Color(0xFFE8F5F0);
  static const Color okFg = Color(0xFF18795F);
  static const Color canvas = Color(0xFFF3F6FA);
  static const Color ink = Color(0xFF172B3D);
  static const Color inkSoft = Color(0xFF718294);

  static ThemeData light() {
    const scheme = ColorScheme.light(
      primary: primary,
      onPrimary: onPrimary,
      secondary: Color(0xFF236A9F),
      onSecondary: Colors.white,
      surface: Colors.white,
      onSurface: ink,
      error: errorFg,
      onError: Colors.white,
    );
    final base = ThemeData(useMaterial3: true, colorScheme: scheme);
    return base.copyWith(
      scaffoldBackgroundColor: canvas,
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.white,
        foregroundColor: ink,
        surfaceTintColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 1,
        centerTitle: false,
        titleTextStyle: TextStyle(color: ink, fontSize: 19, fontWeight: FontWeight.w700, letterSpacing: -.25),
        iconTheme: IconThemeData(color: primary),
        actionsIconTheme: IconThemeData(color: primary),
      ),
      textTheme: base.textTheme.apply(bodyColor: ink, displayColor: ink).copyWith(
        titleLarge: const TextStyle(fontSize: 22, fontWeight: FontWeight.w700, color: ink, letterSpacing: -.35),
        titleMedium: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700, color: ink),
        bodyMedium: const TextStyle(fontSize: 15, color: inkSoft, height: 1.4),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: primary,
          foregroundColor: onPrimary,
          minimumSize: const Size(0, 54),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
          textStyle: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700, letterSpacing: .1),
        ),
      ),
      textButtonTheme: TextButtonThemeData(style: TextButton.styleFrom(
        foregroundColor: primary,
        textStyle: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
      )),
      cardTheme: CardTheme(
        color: Colors.white,
        elevation: 0,
        margin: const EdgeInsets.symmetric(vertical: 7, horizontal: 0),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18), side: const BorderSide(color: Color(0xFFE6EDF3))),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: const Color(0xFFFAFCFE),
        contentPadding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: Color(0xFFDCE5ED))),
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: Color(0xFFDCE5ED))),
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: primary, width: 1.5)),
      ),
      snackBarTheme: base.snackBarTheme.copyWith(
        behavior: SnackBarBehavior.floating,
        backgroundColor: ink,
        contentTextStyle: const TextStyle(fontSize: 15, color: Colors.white),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
      dividerTheme: const DividerThemeData(space: 1, color: Color(0xFFE8EEF3)),
    );
  }
}
