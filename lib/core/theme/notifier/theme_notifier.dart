import 'package:flutter/material.dart';
import 'package:sa_movilessemana/core/utils/prefs.dart';

class ThemeNotifier extends ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.system;
  Color _customColor = Colors.deepPurple;

  ThemeMode get themeMode => _themeMode;
  Color get customColor => _customColor;

  ThemeNotifier() {
    _loadPreferences();
  }

  Future<void> _loadPreferences() async {
    await _loadThemeMode();
    await _loadCustomColor();
  }

  Future<void> _loadThemeMode() async {
    final mode = await ThemePreferences.getThemeMode();
    setThemeMode(ThemeMode.values.firstWhere(
      (element) => element.toString().split('.').last == mode,
      orElse: () => ThemeMode.system,
    ));
  }

  Future<void> _loadCustomColor() async {
    final colorValue = await ThemePreferences.getCustomColor();
    if (colorValue != null) {
      _customColor = Color(colorValue);
      notifyListeners();
    }
  }

  void setThemeMode(ThemeMode mode) {
    _themeMode = mode;
    ThemePreferences.setThemeMode(mode.toString().split('.').last);
    notifyListeners();
  }

  void setCustomColor(Color color) {
    _customColor = color;
    ThemePreferences.setCustomColor(color.value);
    notifyListeners();
  }
}