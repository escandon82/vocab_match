class AppSettings {
  static String nativeLanguage = "es";
  static String learningLanguage = "en";

  static String themeMode = "light";

  static const Map<String, String> languages = {
    "de": "Alemán",
    "es": "Español",
    "fr": "Francés",
    "en": "Inglés",
    "it": "Italiano",
    "pt": "Portugués",
  };

  // 🔥 NUEVO (CLAVE PARA TTS)
  static const Map<String, String> ttsCodes = {
    "es": "es-ES",
    "en": "en-US",
    "fr": "fr-FR",
    "de": "de-DE",
    "it": "it-IT",
    "pt": "pt-PT",
  };
}