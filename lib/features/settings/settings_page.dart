import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/config/app_config.dart';
import '../../core/services/config_service.dart';
import '../../core/theme/theme_provider.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  late TextEditingController _appNameController;

  @override
  void initState() {
    super.initState();
    final configService = context.read<ConfigService>();
    _appNameController = TextEditingController(text: configService.config.appName);
  }

  @override
  void dispose() {
    _appNameController.dispose();
    super.dispose();
  }

  Future<void> _updateAppName(String name) async {
    final configService = context.read<ConfigService>();
    await configService.updateConfig(appName: name);
    setState(() {}); // refresh UI
  }

  Future<void> _updateAppMode(AppMode mode) async {
    final configService = context.read<ConfigService>();
    await configService.updateConfig(appMode: mode);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = context.watch<ThemeProvider>();
    final configService = context.watch<ConfigService>();
    final currentConfig = configService.config;

    return Scaffold(
      appBar: AppBar(title: const Text('App Configuration')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text('App Identity', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          TextField(
            controller: _appNameController,
            decoration: const InputDecoration(labelText: 'App Name'),
            onSubmitted: _updateAppName,
          ),
          const SizedBox(height: 24),
          const Text('App Mode (Template)', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          SegmentedButton<AppMode>(
            segments: const [
              ButtonSegment(value: AppMode.social, label: Text('Social')),
              ButtonSegment(value: AppMode.shopping, label: Text('Shop')),
              ButtonSegment(value: AppMode.food, label: Text('Food')),
              ButtonSegment(value: AppMode.realEstate, label: Text('Real Estate')),
            ],
            selected: {currentConfig.appMode},
            onSelectionChanged: (Set<AppMode> newSelection) {
              _updateAppMode(newSelection.first);
            },
          ),
          const SizedBox(height: 24),
          const Text('Theme & Appearance', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          SwitchListTile(
            title: const Text('Dark Mode'),
            value: themeProvider.isDarkMode,
            onChanged: (val) => themeProvider.toggleTheme(),
          ),
          ListTile(
            title: const Text('Primary Color'),
            trailing: CircleAvatar(
              backgroundColor: Theme.of(context).primaryColor,
              radius: 12,
            ),
            onTap: () {
               // Simple color picker mock
               themeProvider.updatePrimaryColor('#E91E63'); // Switch to Pink as demo
            },
          ),
        ],
      ),
    );
  }
}
