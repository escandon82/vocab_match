import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/word.dart';

class PhrasesService {
  static Future<List<Word>> loadPhrases() async {
    final String jsonString =
    await rootBundle.loadString('assets/data/phrases.json');

    final data = json.decode(jsonString);

    final List list = data['Frases'];

    return list.map((e) => Word.fromJson(e)).toList();
  }
}