import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/word.dart';

class VocabService {
  static Future<List<Word>> loadWordsByTopic(String topic) async {
    final String jsonString =
    await rootBundle.loadString('assets/data/vocab.json');

    final data = jsonDecode(jsonString);

    final List wordsJson = data[topic] ?? [];

    return wordsJson.map((jsonWord) {
      return Word.fromJson(jsonWord);
    }).toList();
  }
}