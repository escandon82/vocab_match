import 'package:flutter/material.dart';
import '../config/app_settings.dart';
import '../l10n/app_localizations.dart';
import '../../models/word.dart';
import '../../widgets/word_tile.dart';
import 'dart:math';
import 'dart:async';
import '../../services/tts_service.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:vibration/vibration.dart';
import '../services/vocab_service.dart';

class GameScreen extends StatefulWidget {
  final String topic;
  final bool isCompetitive;

  const GameScreen({
    super.key,
    required this.topic,
    this.isCompetitive = false,
  });

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {

  Set<String> correctWords = {};
  Set<String> wrongWords = {};
  Set<String> hiddenWords = {};

  final Random rand = Random();
  final AudioPlayer player = AudioPlayer();

  int timeLeft = 60;
  late Timer timer;
  bool isGameOver = false;

  late List<Word> allWords;
  List<Word> currentWords = [];
  List<String> englishOptions = [];

  Word? selectedWord;
  String? selectedEnglish;

  int score = 0;

  @override
  void initState() {
    super.initState();
    loadWordsFromJson();
    if (widget.isCompetitive) {
      startTimer();
    }
  }

  Future<void> loadWordsFromJson() async {
    allWords = await VocabService.loadWordsByTopic(widget.topic);
    loadWords();
  }

  void loadWords() {
    if (allWords.isEmpty) return;

    final shuffled = List<Word>.from(allWords)..shuffle();
    currentWords = shuffled.take(5).toList();

    englishOptions = currentWords
        .map((w) => w.get(AppSettings.learningLanguage))
        .toList()
      ..shuffle();

    setState(() {});
  }

  void startTimer() {
    timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (!mounted) return;

      if (timeLeft > 0) {
        setState(() => timeLeft--);
      } else {
        t.cancel();
        endGame();
      }
    });
  }

  void endGame() {
    final loc = AppLocalizations.of(context)!;

    setState(() {
      isGameOver = true;
    });

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        title: Text(loc.timeUp),
        content: Text('${loc.yourScore}: $score'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context);
            },
            child: Text(loc.exit),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    if (widget.isCompetitive) {
      timer.cancel();
    }
    super.dispose();
  }

  void checkMatch() async {
    if (isGameOver) return;
    if (selectedWord == null || selectedEnglish == null) return;

    final correct =
    selectedWord!.get(AppSettings.learningLanguage);

    if (correct == selectedEnglish) {

      setState(() {
        score += widget.isCompetitive ? 10 : 1;
        correctWords.add(selectedWord!.get(AppSettings.nativeLanguage));
        hiddenWords.add(selectedWord!.get(AppSettings.nativeLanguage));
      });

      /// 🔊 TTS CORRECTO (🔥 AQUÍ ESTÁ EL FIX)
      await TtsService.speak(
        correct,
        AppSettings.learningLanguage,
      );

      /// 🔊 SONIDO
      await player.play(AssetSource('sounds/correct.mp3'));

      await Future.delayed(const Duration(milliseconds: 500));

      if (!mounted) return;

      setState(() {
        loadWords();
        correctWords.clear();
        hiddenWords.clear();
      });

    } else {

      setState(() {
        wrongWords.add(selectedWord!.get(AppSettings.nativeLanguage));
      });

      /// 📳 VIBRACIÓN
      if (await Vibration.hasVibrator()) {
        Vibration.vibrate(duration: 200);
      }

      await Future.delayed(const Duration(milliseconds: 400));

      if (!mounted) return;

      setState(() {
        wrongWords.clear();
      });
    }

    setState(() {
      selectedWord = null;
      selectedEnglish = null;
    });
  }

  @override
  Widget build(BuildContext context) {

    final loc = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: widget.isCompetitive
            ? Text('⏱️ $timeLeft   |   ${loc.score}: $score')
            : Text('${loc.game} (${loc.score}: $score)'),
      ),

      body: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [

          /// 🟢 NATIVO
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: currentWords.map((w) {
              return WordTile(
                text: w.get(AppSettings.nativeLanguage),
                selected: selectedWord == w,
                isCorrect: correctWords.contains(w.get(AppSettings.nativeLanguage)),
                isWrong: wrongWords.contains(w.get(AppSettings.nativeLanguage)),
                isHidden: hiddenWords.contains(w.get(AppSettings.nativeLanguage)),
                onTap: () {
                  if (isGameOver) return;

                  setState(() {
                    selectedWord = w;
                  });

                  if (selectedEnglish != null) {
                    checkMatch();
                  }
                },
              );
            }).toList(),
          ),

          /// 🔵 LEARNING
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: englishOptions.map((e) {
              return WordTile(
                text: e,
                selected: selectedEnglish == e,
                onTap: () {
                  if (isGameOver) return;

                  setState(() {
                    selectedEnglish = e;
                  });

                  if (selectedWord != null) {
                    checkMatch();
                  }
                },
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}