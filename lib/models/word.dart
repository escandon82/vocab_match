class Word {
  final Map<String, String> translations;

  Word(this.translations);
  //Word({required this.translations});

  // 🔥 ESTE ES EL QUE FALTA
  factory Word.fromJson(Map<String, dynamic> json) {
    return Word(
      json.map((key, value) => MapEntry(key, value.toString())),
    );
  }

  String get(String lang) => translations[lang] ?? '';
}