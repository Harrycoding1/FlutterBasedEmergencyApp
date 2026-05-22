import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthProvider extends ChangeNotifier {
  late SharedPreferences _preferences;
  bool _isAuthenticated = false;

  AuthProvider(this._preferences) {
    _isAuthenticated = _preferences.getBool('isAuthenticated') ?? false;
  }

  bool get isAuthenticated => _isAuthenticated;

  Future<void> login(String email, String password) async {
    try {
      // TODO: Implement actual Firebase authentication
      _isAuthenticated = true;
      await _preferences.setBool('isAuthenticated', true);
      notifyListeners();
    } catch (e) {
      _isAuthenticated = false;
      rethrow;
    }
  }

  Future<void> logout() async {
    _isAuthenticated = false;
    await _preferences.setBool('isAuthenticated', false);
    notifyListeners();
  }
}
