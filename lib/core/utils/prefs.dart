import 'package:shared_preferences/shared_preferences.dart';

class ThemePreferences {
  static const String _themeKey = 'theme_mode';
  static const String _customColorKey = 'custom_color';
  
  static Future<String> getThemeMode() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_themeKey) ?? 'system';
  }

  static Future<void> setThemeMode(String themeMode) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_themeKey, themeMode);
  }

  static Future<int?> getCustomColor() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(_customColorKey);
  }

  static Future<void> setCustomColor(int colorValue) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_customColorKey, colorValue);
  }
}