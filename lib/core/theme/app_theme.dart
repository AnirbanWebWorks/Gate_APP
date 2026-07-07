import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  static ThemeData light() {
    const seed = Color(0xFF0F6B5B);
    final scheme = ColorScheme.fromSeed(seedColor: seed, brightness: Brightness.light);
    return _baseTheme(scheme, Brightness.light);
  }

  static ThemeData dark() {
    const seed = Color(0xFF71E5C5);
    final scheme = ColorScheme.fromSeed(seedColor: seed, brightness: Brightness.dark);
    return _baseTheme(scheme, Brightness.dark);
  }

  static ThemeData _baseTheme(ColorScheme scheme, Brightness brightness) {
    final textTheme = GoogleFonts.manropeTextTheme().copyWith(
      headlineMedium: GoogleFonts.spaceGrotesk(fontWeight: FontWeight.w700),
      headlineSmall: GoogleFonts.spaceGrotesk(fontWeight: FontWeight.w700),
      titleLarge: GoogleFonts.spaceGrotesk(fontWeight: FontWeight.w600),
    );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: scheme,
      textTheme: textTheme,
      scaffoldBackgroundColor: brightness == Brightness.light ? const Color(0xFFF5F8F5) : const Color(0xFF081411),
      cardTheme: CardTheme(
        elevation: 0,
        margin: EdgeInsets.zero,
        color: scheme.surface.withOpacity(0.88),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        foregroundColor: scheme.onSurface,
        centerTitle: false,
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: scheme.surface.withOpacity(0.92),
        indicatorColor: scheme.primaryContainer,
        labelTextStyle: MaterialStatePropertyAll(
          textTheme.labelMedium?.copyWith(fontWeight: FontWeight.w600),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: scheme.surfaceContainerHighest.withOpacity(0.45),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
