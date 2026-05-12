import 'dart:convert';
import 'dart:math';
import 'package:flutter/services.dart';

class AntonymsService {
  final Random _random = Random();

  List<dynamic> _data = [];

  /// 📦 Cargar JSON (llamar una sola vez)
  Future<void> loadData() async {
    if (_data.isNotEmpty) return;

    final String jsonString =
    await rootBundle.loadString('assets/data/antonyms.json');

    final Map<String, dynamic> jsonMap = json.decode(jsonString);

    _data = jsonMap.values.toList(); // 👈 convierte pair1, pair2...
  }

  /// 🎯 Generar pregunta
  Map<String, dynamic> generateQuestion({
    required String native,
    required String target,
  }) {
    final pair = _data[_random.nextInt(_data.length)];

    final ant1 = pair["antonym1"];
    final ant2 = pair["antonym2"];

    final askFirst = _random.nextBool();

    final questionWord = askFirst ? ant1[native] : ant2[native];
    final translation = askFirst ? ant1[target] : ant2[target];
    final correctAnswer = askFirst ? ant2[target] : ant1[target];

    final options = _generateOptions(correctAnswer, target);

    return {
      "question": questionWord,
      "translation": translation,
      "correct": correctAnswer,
      "options": options,
    };
  }

  List<String> _generateOptions(String correct, String target) {
    final Set<String> opts = {correct};

    while (opts.length < 3) {
      final pair = _data[_random.nextInt(_data.length)];

      final option = _random.nextBool()
          ? pair["antonym1"][target]
          : pair["antonym2"][target];

      if (option != correct) {
        opts.add(option);
      }
    }

    final list = opts.toList();
    list.shuffle();
    return list;
  }
}