enum AppMode {
  social,
  shopping,
  food,
  realEstate,
}

class AppConfig {
  final String appName;
  final AppMode appMode;
  final bool isDarkMode;
  final String primaryColorHex;

  AppConfig({
    this.appName = 'SocioTemplate',
    this.appMode = AppMode.social,
    this.isDarkMode = false,
    this.primaryColorHex = '#2196F3',
  });

  AppConfig copyWith({
    String? appName,
    AppMode? appMode,
    bool? isDarkMode,
    String? primaryColorHex,
  }) {
    return AppConfig(
      appName: appName ?? this.appName,
      appMode: appMode ?? this.appMode,
      isDarkMode: isDarkMode ?? this.isDarkMode,
      primaryColorHex: primaryColorHex ?? this.primaryColorHex,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'appName': appName,
      'appMode': appMode.index,
      'isDarkMode': isDarkMode,
      'primaryColorHex': primaryColorHex,
    };
  }

  factory AppConfig.fromJson(Map<String, dynamic> json) {
    return AppConfig(
      appName: json['appName'] ?? 'SocioTemplate',
      appMode: AppMode.values[json['appMode'] ?? 0],
      isDarkMode: json['isDarkMode'] ?? false,
      primaryColorHex: json['primaryColorHex'] ?? '#2196F3',
    );
  }
}
