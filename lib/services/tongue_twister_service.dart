import 'dart:convert';
import 'dart:math';
import 'package:flutter/services.dart';

class TongueTwisterService {
  static Map<String, List<String>> _data = {};
  static final Random _rand = Random();

  static Future load() async {
    final jsonString =
    await rootBundle.loadString('assets/data/tongue_twisters.json');

    final Map<String, dynamic> decoded = json.decode(jsonString);

    _data = decoded.map((key, value) =>
        MapEntry(key, List<String>.from(value)));
  }

  static String getRandom(String languageCode) {
    final list = _data[languageCode] ?? [];

    if (list.isEmpty) return "No data";

    return list[_rand.nextInt(list.length)];
  }
}