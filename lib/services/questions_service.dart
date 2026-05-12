import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/word.dart';

class QuestionsService {
  static Future<List<Word>> loadQuestions() async {
    final String jsonString =
    await rootBundle.loadString('assets/data/questions.json');

    final data = jsonDecode(jsonString);

    final List list = data['Preguntas'] ?? [];

    return list.map((e) => Word.fromJson(e)).toList();
  }
}