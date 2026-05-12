import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_it.dart';
import 'app_localizations_pt.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('it'),
    Locale('pt'),
  ];

  /// No description provided for @hello.
  ///
  /// In es, this message translates to:
  /// **'Hola'**
  String get hello;

  /// No description provided for @topics.
  ///
  /// In es, this message translates to:
  /// **'Vocabulario'**
  String get topics;

  /// No description provided for @phrases.
  ///
  /// In es, this message translates to:
  /// **'Frases'**
  String get phrases;

  /// No description provided for @questions.
  ///
  /// In es, this message translates to:
  /// **'Interrogativos'**
  String get questions;

  /// No description provided for @antonyms.
  ///
  /// In es, this message translates to:
  /// **'Antónimos'**
  String get antonyms;

  /// No description provided for @sayings.
  ///
  /// In es, this message translates to:
  /// **'Refranes'**
  String get sayings;

  /// No description provided for @tongueTwisters.
  ///
  /// In es, this message translates to:
  /// **'Trabalenguas'**
  String get tongueTwisters;

  /// No description provided for @next.
  ///
  /// In es, this message translates to:
  /// **'Siguiente'**
  String get next;

  /// No description provided for @settings.
  ///
  /// In es, this message translates to:
  /// **'Configuración'**
  String get settings;

  /// No description provided for @statistics.
  ///
  /// In es, this message translates to:
  /// **'Estadísticas'**
  String get statistics;

  /// No description provided for @appVersion.
  ///
  /// In es, this message translates to:
  /// **'vocab match v1.0'**
  String get appVersion;

  /// No description provided for @nativeLanguage.
  ///
  /// In es, this message translates to:
  /// **'Idioma nativo'**
  String get nativeLanguage;

  /// No description provided for @learningLanguage.
  ///
  /// In es, this message translates to:
  /// **'Idioma de aprendizaje'**
  String get learningLanguage;

  /// No description provided for @theme.
  ///
  /// In es, this message translates to:
  /// **'Tema'**
  String get theme;

  /// No description provided for @light.
  ///
  /// In es, this message translates to:
  /// **'Claro'**
  String get light;

  /// No description provided for @dark.
  ///
  /// In es, this message translates to:
  /// **'Oscuro'**
  String get dark;

  /// No description provided for @game.
  ///
  /// In es, this message translates to:
  /// **'Juego'**
  String get game;

  /// No description provided for @score.
  ///
  /// In es, this message translates to:
  /// **'Puntaje'**
  String get score;

  /// No description provided for @yourScore.
  ///
  /// In es, this message translates to:
  /// **'Tu puntaje'**
  String get yourScore;

  /// No description provided for @correct.
  ///
  /// In es, this message translates to:
  /// **'Correcto'**
  String get correct;

  /// No description provided for @incorrect.
  ///
  /// In es, this message translates to:
  /// **'Incorrecto'**
  String get incorrect;

  /// No description provided for @gameOver.
  ///
  /// In es, this message translates to:
  /// **'Fin del juego'**
  String get gameOver;

  /// No description provided for @retry.
  ///
  /// In es, this message translates to:
  /// **'Reintentar'**
  String get retry;

  /// No description provided for @exit.
  ///
  /// In es, this message translates to:
  /// **'Salir'**
  String get exit;

  /// No description provided for @finishGame.
  ///
  /// In es, this message translates to:
  /// **'Finalizar'**
  String get finishGame;

  /// No description provided for @chooseCorrectAnswer.
  ///
  /// In es, this message translates to:
  /// **'Elige la respuesta correcta'**
  String get chooseCorrectAnswer;

  /// No description provided for @timeUp.
  ///
  /// In es, this message translates to:
  /// **'⏱️ Tiempo terminado'**
  String get timeUp;

  /// No description provided for @topic_adjectives.
  ///
  /// In es, this message translates to:
  /// **'Adjetivos'**
  String get topic_adjectives;

  /// No description provided for @topic_animals.
  ///
  /// In es, this message translates to:
  /// **'Animales'**
  String get topic_animals;

  /// No description provided for @topic_body.
  ///
  /// In es, this message translates to:
  /// **'Cuerpo'**
  String get topic_body;

  /// No description provided for @topic_clothing.
  ///
  /// In es, this message translates to:
  /// **'Vestimenta'**
  String get topic_clothing;

  /// No description provided for @topic_colors.
  ///
  /// In es, this message translates to:
  /// **'Colores'**
  String get topic_colors;

  /// No description provided for @topic_days.
  ///
  /// In es, this message translates to:
  /// **'Días'**
  String get topic_days;

  /// No description provided for @topic_drinks.
  ///
  /// In es, this message translates to:
  /// **'Bebidas'**
  String get topic_drinks;

  /// No description provided for @topic_electronics.
  ///
  /// In es, this message translates to:
  /// **'Electrónica'**
  String get topic_electronics;

  /// No description provided for @topic_elements.
  ///
  /// In es, this message translates to:
  /// **'Elementos'**
  String get topic_elements;

  /// No description provided for @topic_entertainment.
  ///
  /// In es, this message translates to:
  /// **'Entretenimiento'**
  String get topic_entertainment;

  /// No description provided for @topic_family.
  ///
  /// In es, this message translates to:
  /// **'Familia'**
  String get topic_family;

  /// No description provided for @topic_food.
  ///
  /// In es, this message translates to:
  /// **'Alimentos'**
  String get topic_food;

  /// No description provided for @topic_health.
  ///
  /// In es, this message translates to:
  /// **'Salud'**
  String get topic_health;

  /// No description provided for @topic_holidays.
  ///
  /// In es, this message translates to:
  /// **'Festividades'**
  String get topic_holidays;

  /// No description provided for @topic_house.
  ///
  /// In es, this message translates to:
  /// **'Casa'**
  String get topic_house;

  /// No description provided for @topic_jobs.
  ///
  /// In es, this message translates to:
  /// **'Ocupaciones'**
  String get topic_jobs;

  /// No description provided for @topic_languages.
  ///
  /// In es, this message translates to:
  /// **'Idiomas'**
  String get topic_languages;

  /// No description provided for @topic_literature.
  ///
  /// In es, this message translates to:
  /// **'Literatura'**
  String get topic_literature;

  /// No description provided for @topic_materials.
  ///
  /// In es, this message translates to:
  /// **'Materiales'**
  String get topic_materials;

  /// No description provided for @topic_math.
  ///
  /// In es, this message translates to:
  /// **'Matemáticas'**
  String get topic_math;

  /// No description provided for @topic_measurements.
  ///
  /// In es, this message translates to:
  /// **'Magnitudes'**
  String get topic_measurements;

  /// No description provided for @topic_medicine.
  ///
  /// In es, this message translates to:
  /// **'Medicina'**
  String get topic_medicine;

  /// No description provided for @topic_money.
  ///
  /// In es, this message translates to:
  /// **'Dinero'**
  String get topic_money;

  /// No description provided for @topic_months.
  ///
  /// In es, this message translates to:
  /// **'Meses'**
  String get topic_months;

  /// No description provided for @topic_nature.
  ///
  /// In es, this message translates to:
  /// **'Naturaleza'**
  String get topic_nature;

  /// No description provided for @topic_numbers.
  ///
  /// In es, this message translates to:
  /// **'Números'**
  String get topic_numbers;

  /// No description provided for @topic_objects.
  ///
  /// In es, this message translates to:
  /// **'Objetos'**
  String get topic_objects;

  /// No description provided for @topic_ordinalnumbers.
  ///
  /// In es, this message translates to:
  /// **'Números ordinales'**
  String get topic_ordinalnumbers;

  /// No description provided for @topic_places.
  ///
  /// In es, this message translates to:
  /// **'Lugares'**
  String get topic_places;

  /// No description provided for @topic_politics.
  ///
  /// In es, this message translates to:
  /// **'Política'**
  String get topic_politics;

  /// No description provided for @topic_project.
  ///
  /// In es, this message translates to:
  /// **'Proyecto'**
  String get topic_project;

  /// No description provided for @topic_roles.
  ///
  /// In es, this message translates to:
  /// **'Cargos'**
  String get topic_roles;

  /// No description provided for @topic_questions.
  ///
  /// In es, this message translates to:
  /// **'Interrogativos'**
  String get topic_questions;

  /// No description provided for @topic_time.
  ///
  /// In es, this message translates to:
  /// **'Tiempo'**
  String get topic_time;

  /// No description provided for @topic_tools.
  ///
  /// In es, this message translates to:
  /// **'Herramientas'**
  String get topic_tools;

  /// No description provided for @topic_traffic.
  ///
  /// In es, this message translates to:
  /// **'Tráfico'**
  String get topic_traffic;

  /// No description provided for @topic_verbs.
  ///
  /// In es, this message translates to:
  /// **'Verbos'**
  String get topic_verbs;

  /// No description provided for @topic_weather.
  ///
  /// In es, this message translates to:
  /// **'Clima'**
  String get topic_weather;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'de',
    'en',
    'es',
    'fr',
    'it',
    'pt',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
    case 'it':
      return AppLocalizationsIt();
    case 'pt':
      return AppLocalizationsPt();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
