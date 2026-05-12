import 'dart:convert';
import 'package:flutter/services.dart';

class TopicsService {

  static Future<List<String>> loadTopicKeys() async {
    final jsonString =
    await rootBundle.loadString('assets/data/vocab.json');

    final Map<String, dynamic> data = json.decode(jsonString);

    return data.keys.toList(); // 🔥 claves dinámicas
  }
}