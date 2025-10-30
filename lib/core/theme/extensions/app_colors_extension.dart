import 'package:flutter/material.dart';

/// Extensión personalizada para colores de la aplicación
class AppColorsExtension extends ThemeExtension<AppColorsExtension> {
  const AppColorsExtension({
    required this.brand,
    required this.onBrand,
    required this.card,
    required this.chip,
    required this.chipText,
    required this.statusSuccess,
    required this.statusWarning,
    required this.statusError,
  });

  final Color brand;
  final Color onBrand;
  final Color card;
  final Color chip;
  final Color chipText;
  final Color statusSuccess;
  final Color statusWarning;
  final Color statusError;

  @override
  ThemeExtension<AppColorsExtension> copyWith({
    Color? brand,
    Color? onBrand,
    Color? card,
    Color? chip,
    Color? chipText,
    Color? statusSuccess,
    Color? statusWarning,
    Color? statusError,
  }) {
    return AppColorsExtension(
      brand: brand ?? this.brand,
      onBrand: onBrand ?? this.onBrand,
      card: card ?? this.card,
      chip: chip ?? this.chip,
      chipText: chipText ?? this.chipText,
      statusSuccess: statusSuccess ?? this.statusSuccess,
      statusWarning: statusWarning ?? this.statusWarning,
      statusError: statusError ?? this.statusError,
    );
  }

  @override
  ThemeExtension<AppColorsExtension> lerp(
    ThemeExtension<AppColorsExtension>? other,
    double t,
  ) {
    if (other is! AppColorsExtension) {
      return this;
    }
    return AppColorsExtension(
      brand: Color.lerp(brand, other.brand, t)!,
      onBrand: Color.lerp(onBrand, other.onBrand, t)!,
      card: Color.lerp(card, other.card, t)!,
      chip: Color.lerp(chip, other.chip, t)!,
      chipText: Color.lerp(chipText, other.chipText, t)!,
      statusSuccess: Color.lerp(statusSuccess, other.statusSuccess, t)!,
      statusWarning: Color.lerp(statusWarning, other.statusWarning, t)!,
      statusError: Color.lerp(statusError, other.statusError, t)!,
    );
  }

  // Extensiones light
  static const light = AppColorsExtension(
    brand: Color(0xFF6200EE),
    onBrand: Colors.white,
    card: Colors.white,
    chip: Color(0xFFE5E5E5),
    chipText: Color(0xFF1F1F1F),
    statusSuccess: Color(0xFF4CAF50),
    statusWarning: Color(0xFFFFC107),
    statusError: Color(0xFFB00020),
  );

  // Extensiones dark
  static const dark = AppColorsExtension(
    brand: Color(0xFFBB86FC),
    onBrand: Colors.black,
    card: Color(0xFF1F1F1F),
    chip: Color(0xFF404040),
    chipText: Colors.white,
    statusSuccess: Color(0xFF81C784),
    statusWarning: Color(0xFFFFD54F),
    statusError: Color(0xFFCF6679),
  );
}