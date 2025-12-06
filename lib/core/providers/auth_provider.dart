import 'package:flutter/material.dart';


class AuthProvider extends ChangeNotifier {
  bool _isAuthenticated = false;
  bool get isAuthenticated => _isAuthenticated;

  Future<void> init() async {
    // Check if token exists in shared prefs?
    // For now we just start unauthenticated
    // _isAuthenticated = prefs.getBool('is_logged_in') ?? false;
    notifyListeners();
  }

  Future<void> login(String email, String password) async {
    await Future.delayed(const Duration(seconds: 1)); // Mock Network
    _isAuthenticated = true;
    notifyListeners();
  }

  Future<void> logout() async {
    _isAuthenticated = false;
    notifyListeners();
  }
}
