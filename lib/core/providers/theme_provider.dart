import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Keeps the chosen theme mode (system, light, dark) and stores it on the device.
class ThemeProvider extends ChangeNotifier {
  ThemeProvider() {
    _load();
  }

  static const String _preferenceKey = 'theme_mode';

  ThemeMode _themeMode = ThemeMode.system;

  ThemeMode get themeMode => _themeMode;

  Future<void> setThemeMode(ThemeMode themeMode) async {
    if (themeMode == _themeMode) {
      return;
    }

    _themeMode = themeMode;
    notifyListeners();

    final SharedPreferences preferences = await SharedPreferences.getInstance();
    await preferences.setString(_preferenceKey, themeMode.name);
  }

  Future<void> _load() async {
    final SharedPreferences preferences = await SharedPreferences.getInstance();
    final String? stored = preferences.getString(_preferenceKey);

    for (final ThemeMode candidate in ThemeMode.values) {
      if (candidate.name != stored || candidate == _themeMode) {
        continue;
      }

      _themeMode = candidate;
      notifyListeners();
      return;
    }
  }
}
