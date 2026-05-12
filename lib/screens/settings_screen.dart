import 'package:flutter/material.dart';
import '../config/app_settings.dart';
import '../l10n/app_localizations.dart';
import '../services/settings_service.dart';

class SettingsScreen extends StatefulWidget {
  final VoidCallback onThemeChanged;
  final Function(String) onLanguageChanged;

  const SettingsScreen({
    super.key,
    required this.onThemeChanged,
    required this.onLanguageChanged,
  });

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: Text(loc.settings),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            // 🌍 IDIOMA NATIVO
            _buildDropdown(
              title: loc.nativeLanguage,
              value: AppSettings.nativeLanguage,
              items: AppSettings.languages,
              onChanged: (value) async {
                setState(() {
                  AppSettings.nativeLanguage = value;
                });

                await SettingsService.saveSettings();

                widget.onLanguageChanged(value); // 🔥 cambio global inmediato
              },
            ),

            const SizedBox(height: 20),

            // 🌍 IDIOMA DE APRENDIZAJE
            _buildDropdown(
              title: loc.learningLanguage,
              value: AppSettings.learningLanguage,
              items: AppSettings.languages,
              onChanged: (value) async {
                setState(() {
                  AppSettings.learningLanguage = value;
                });

                await SettingsService.saveSettings();
              },
            ),

            const SizedBox(height: 20),

            // 🎨 TEMA
            _buildDropdown(
              title: loc.theme,
              value: AppSettings.themeMode,
              items: {
                "light": loc.light,
                "dark": loc.dark,
              },
              onChanged: (value) async {
                setState(() {
                  AppSettings.themeMode = value;
                });

                await SettingsService.saveSettings();
                widget.onThemeChanged();
              },
            ),
          ],
        ),
      ),
    );
  }

  // 🔽 Dropdown reutilizable (TIPADO PRO)
  Widget _buildDropdown({
    required String title,
    required String value,
    required Map<String, String> items,
    required Function(String) onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title),
        const SizedBox(height: 8),
        DropdownButtonFormField<String>(
          initialValue: items.containsKey(value) ? value : null,
          decoration: InputDecoration(
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            contentPadding: const EdgeInsets.symmetric(horizontal: 12),
          ),
          items: items.entries.map((e) {
            return DropdownMenuItem<String>(
              value: e.key,
              child: Text(e.value),
            );
          }).toList(),
          onChanged: (value) {
            if (value != null) {
              onChanged(value); // 🔥 aquí se elimina el nullable
            }
          },
        ),
      ],
    );
  }
}