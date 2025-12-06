import 'package:flutter/foundation.dart';
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../config/app_config.dart';

class ConfigService extends ChangeNotifier {
  static const String _configKey = 'app_config';
  late SharedPreferences _prefs;
  AppConfig _currentConfig = AppConfig();

  AppConfig get config => _currentConfig;

  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
    _loadConfig();
  }

  void _loadConfig() {
    final String? jsonString = _prefs.getString(_configKey);
    if (jsonString != null) {
      try {
        final Map<String, dynamic> jsonMap = json.decode(jsonString);
        _currentConfig = AppConfig.fromJson(jsonMap);
      } catch (e) {
        // Fallback to default if load fails
        _currentConfig = AppConfig();
      }
    }
  }

  Future<void> _saveConfig() async {
    await _prefs.setString(_configKey, json.encode(_currentConfig.toJson()));
  }

  Future<void> updateConfig({
    String? appName,
    AppMode? appMode,
    bool? isDarkMode,
    int? primaryColorValue,
  }) async {
    // Auto-switch color based on mode if not explicitly overridden by user recently?
    // For now, let's enforce a conceptual color for each mode if the user switches mode.

    int? newPrimaryColor = primaryColorValue;
    if (appMode != null && primaryColorValue == null) {
       // Set default colors for modes if changing mode
       switch (appMode) {
         case AppMode.social:
           newPrimaryColor = 0xFF1877F2; // Facebook Blue
           break;
         case AppMode.shopping:
           newPrimaryColor = 0xFFE91E63; // Pinkish Red
           break;
         case AppMode.food:
           newPrimaryColor = 0xFFFF5722; // Orange
           break;
         case AppMode.realEstate:
           newPrimaryColor = 0xFF009688; // Teal
           break;
       }
    }

    String? newHex;
    if (newPrimaryColor != null) {
      // Ensure we have a valid int
      newHex = '#${newPrimaryColor.toRadixString(16).padLeft(8, '0').substring(2)}'; // 0xAARRGGBB -> RRGGBB roughly, or just simple
      // Simpler:
      newHex = '#${(newPrimaryColor & 0xFFFFFF).toRadixString(16).padLeft(6, '0').toUpperCase()}';
    }

    _currentConfig = _currentConfig.copyWith(
      appName: appName,
      appMode: appMode,
      isDarkMode: isDarkMode,
      primaryColorHex: newHex,
    );
    notifyListeners();
    await _saveConfig();
  }
}
