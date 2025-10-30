import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Colores base de la aplicación
class AppColors {
  // Colores primarios
  static const Color primaryLight = Color(0xFF6200EE);
  static const Color primaryDark = Color(0xFFBB86FC);
  
  // Colores secundarios
  static const Color secondaryLight = Color(0xFF03DAC6);
  static const Color secondaryDark = Color(0xFF03DAC6);
  
  // Colores de fondo
  static const Color backgroundLight = Color(0xFFFFFFFF);
  static const Color backgroundDark = Color(0xFF121212);
  
  // Colores de superficie
  static const Color surfaceLight = Color(0xFFFFFFFF);
  static const Color surfaceDark = Color(0xFF121212);
  
  // Colores de error
  static const Color errorLight = Color(0xFFB00020);
  static const Color errorDark = Color(0xFFCF6679);
  
  // Colores neutros
  static const Color neutral100 = Color(0xFFF5F5F5);
  static const Color neutral200 = Color(0xFFE5E5E5);
  static const Color neutral300 = Color(0xFFD4D4D4);
  static const Color neutral400 = Color(0xFFA3A3A3);
  static const Color neutral500 = Color(0xFF737373);
  static const Color neutral600 = Color(0xFF525252);
  static const Color neutral700 = Color(0xFF404040);
  static const Color neutral800 = Color(0xFF262626);
  static const Color neutral900 = Color(0xFF171717);
}

/// Tipografía de la aplicación
class AppTypography {
  static TextTheme get textTheme => GoogleFonts.interTextTheme();
  
  // Escala de tipografía
  static const double scale = 1.0;
  
  // Tamaños de fuente
  static const double displayLarge = 57 * scale;
  static const double displayMedium = 45 * scale;
  static const double displaySmall = 36 * scale;
  static const double headlineLarge = 32 * scale;
  static const double headlineMedium = 28 * scale;
  static const double headlineSmall = 24 * scale;
  static const double titleLarge = 22 * scale;
  static const double titleMedium = 16 * scale;
  static const double titleSmall = 14 * scale;
  static const double bodyLarge = 16 * scale;
  static const double bodyMedium = 14 * scale;
  static const double bodySmall = 12 * scale;
  static const double labelLarge = 14 * scale;
  static const double labelMedium = 12 * scale;
  static const double labelSmall = 11 * scale;
}

/// Espaciado y dimensiones
class AppSpacing {
  static const double xs = 4.0;
  static const double sm = 8.0;
  static const double md = 16.0;
  static const double lg = 24.0;
  static const double xl = 32.0;
  static const double xxl = 40.0;
  
  // Border radius
  static const double radiusXs = 4.0;
  static const double radiusSm = 8.0;
  static const double radiusMd = 12.0;
  static const double radiusLg = 16.0;
  static const double radiusXl = 24.0;
  
  // Elevation
  static const double elevationXs = 2.0;
  static const double elevationSm = 4.0;
  static const double elevationMd = 8.0;
  static const double elevationLg = 16.0;
  static const double elevationXl = 24.0;
}