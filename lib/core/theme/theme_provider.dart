import 'package:flutter/material.dart';
import '../services/config_service.dart';

import 'app_theme.dart';

class ThemeProvider extends ChangeNotifier {
  final ConfigService _configService;

  ThemeProvider(this._configService);

  ThemeData get themeData => AppTheme.getTheme(
        isDarkMode: _configService.config.isDarkMode,
        primaryColorHex: _configService.config.primaryColorHex,
      );

  bool get isDarkMode => _configService.config.isDarkMode;

  Future<void> toggleTheme() async {
    await _configService.updateConfig(
      isDarkMode: !_configService.config.isDarkMode,
    );
  }

  Future<void> updatePrimaryColor(String hex) async {
    // Basic hex parsing
    hex = hex.replaceAll('#', '');
    if (hex.length == 6) {
      hex = 'FF$hex';
    }
    final intValue = int.tryParse('0x$hex');
    if (intValue != null) {
       await _configService.updateConfig(primaryColorValue: intValue);
    }
  }
}
