import 'package:shared_preferences/shared_preferences.dart';
import '../config/app_settings.dart';

class SettingsService {

  static Future loadSettings() async {
    final prefs = await SharedPreferences.getInstance();

    AppSettings.nativeLanguage =
        prefs.getString('nativeLanguage') ?? AppSettings.nativeLanguage;

    AppSettings.learningLanguage =
        prefs.getString('learningLanguage') ?? AppSettings.learningLanguage;

    AppSettings.themeMode =
        prefs.getString('themeMode') ?? AppSettings.themeMode;
  }

  // 👇 AQUÍ HACES EL CAMBIO
  static Future saveSettings() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setString('nativeLanguage', AppSettings.nativeLanguage);
    await prefs.setString('learningLanguage', AppSettings.learningLanguage);
    await prefs.setString('themeMode', AppSettings.themeMode);
  }
}