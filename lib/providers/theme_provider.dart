import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeProvider extends ChangeNotifier {
  static const String _darkModeKey = 'isDarkMode';
  late SharedPreferences _preferences;
  bool _isDarkMode = false;

  ThemeProvider(this._preferences) {
    _isDarkMode = _preferences.getBool(_darkModeKey) ?? false;
  }

  bool get isDarkMode => _isDarkMode;

  Future<void> toggleDarkMode() async {
    _isDarkMode = !_isDarkMode;
    await _preferences.setBool(_darkModeKey, _isDarkMode);
    notifyListeners();
  }
}
