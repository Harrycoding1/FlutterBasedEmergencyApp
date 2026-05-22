import 'package:flutter/material.dart';

class AlertProvider extends ChangeNotifier {
  List<Map<String, dynamic>> _alerts = [];

  List<Map<String, dynamic>> get alerts => _alerts;

  void addAlert(String message, String type) {
    _alerts.add({
      'message': message,
      'type': type,
      'timestamp': DateTime.now(),
    });
    notifyListeners();
  }

  void clearAlerts() {
    _alerts.clear();
    notifyListeners();
  }
}
