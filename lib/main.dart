import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'services/settings_service.dart';
import 'services/tongue_twister_service.dart';
import 'config/app_settings.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'l10n/app_localizations.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Future.wait([
    SettingsService.loadSettings(),
    TongueTwisterService.load(),
  ]);

  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {

  late Locale _locale;

  @override
  void initState() {
    super.initState();
    _locale = Locale(AppSettings.nativeLanguage);
  }

  // 🎨 CAMBIO DE TEMA
  void updateTheme() {
    setState(() {});
  }

  // 🌍 CAMBIO DE IDIOMA (🔥 CLAVE)
  void updateLanguage(String code) {
    setState(() {
      _locale = Locale(code);
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      // 🌍 IDIOMA DINÁMICO
      locale: _locale,

      supportedLocales: const [
        Locale('es'),
        Locale('en'),
        Locale('fr'),
        Locale('de'),
        Locale('it'),
        Locale('pt'),
      ],

      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],

      // 🎨 TEMAS
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      themeMode: AppSettings.themeMode == "dark"
          ? ThemeMode.dark
          : ThemeMode.light,

      // 🏠 HOME
      home: HomeScreen(
        onThemeChanged: updateTheme,
        onLanguageChanged: updateLanguage, // 🔥 CONECTA TODO
      ),
    );
  }
}