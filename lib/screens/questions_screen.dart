import 'package:flutter/material.dart';
import '../services/tts_service.dart';
import '../config/app_settings.dart';
import '../l10n/app_localizations.dart';
import '../models/word.dart';
import '../widgets/word_tile.dart';
import 'dart:math';
import '../services/content_service.dart';

class QuestionsScreen extends StatefulWidget {
  const QuestionsScreen({super.key});

  @override
  State<QuestionsScreen> createState() => _QuestionsScreenState();
}

class _QuestionsScreenState extends State<QuestionsScreen> {

  final Random rand = Random();

  final service = ContentService<Word>(
    assetPath: 'assets/data/questions.json',
    jsonKey: 'Preguntas',
    fromJson: (json) => Word.fromJson(json),
  );

  List<Word> allQuestions = [];

  Word? currentQuestion;
  List<String> options = [];

  String? selected;
  bool? isCorrect;

  @override
  void initState() {
    super.initState();
    initData();
  }

  Future<void> initData() async {
    await service.load();
    allQuestions = service.getAll();
    generateQuestion();
  }

  void generateQuestion() {
    if (allQuestions.isEmpty) return;

    currentQuestion = allQuestions[rand.nextInt(allQuestions.length)];

    final correctAnswer =
    currentQuestion!.get(AppSettings.learningLanguage);

    final wrongAnswers = allQuestions
        .where((w) =>
    w.get(AppSettings.learningLanguage) != correctAnswer)
        .toList()
      ..shuffle();

    options = [
      correctAnswer,
      wrongAnswers[0].get(AppSettings.learningLanguage),
      wrongAnswers[1].get(AppSettings.learningLanguage),
    ]..shuffle();

    selected = null;
    isCorrect = null;

    setState(() {});
  }

  void selectOption(String value) {
    if (selected != null) return;

    final correct =
    currentQuestion!.get(AppSettings.learningLanguage);

    setState(() {
      selected = value;
      isCorrect = value == correct;
    });
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    if (currentQuestion == null) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    final nativeText =
    currentQuestion!.get(AppSettings.nativeLanguage);

    final correctAnswer =
    currentQuestion!.get(AppSettings.learningLanguage);

    return Scaffold(
      appBar: AppBar(
        title: Text(loc.questions),
        actions: [
          IconButton(
            icon: const Icon(Icons.volume_up),

            /// 🔊 SOLO DESPUÉS DE RESPONDER
            onPressed: selected != null
                ? () => TtsService.speak(
              correctAnswer,
              AppSettings.learningLanguage,
            )
                : null,
          ),
        ],
      ),

      /// 🧠 CONTENIDO
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [

              /// PREGUNTA (idioma nativo)
              Text(
                nativeText,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 40),

              /// OPCIONES (idioma aprendizaje)
              ...options.map((opt) => WordTile(
                text: opt,
                selected: selected == opt,
                isCorrect: selected != null && opt == correctAnswer,
                isWrong: selected == opt && opt != correctAnswer,
                isHidden: false,
                onTap: () => selectOption(opt),
              )),
            ],
          ),
        ),
      ),

      /// 🔽 BOTÓN
      bottomNavigationBar: selected != null
          ? SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: generateQuestion,
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              child: Text(
                loc.next,
                style: const TextStyle(fontSize: 18),
              ),
            ),
          ),
        ),
      )
          : null,
    );
  }
}