import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
//import 'package:shared_preferences/shared_preferences.dart';
import '../config/app_settings.dart';
import '../services/content_service.dart';

class ContentScreen<T> extends StatefulWidget {
  final String title;
  final ContentService<T> service;
  final String Function(T item, String lang) getText;

  const ContentScreen({
    super.key,
    required this.title,
    required this.service,
    required this.getText,
  });

  @override
  State<ContentScreen<T>> createState() => _ContentScreenState<T>();
}

class _ContentScreenState<T> extends State<ContentScreen<T>> {
  T? currentItem;

  String learningLang = "en";
  String nativeLang = "es";

  final FlutterTts flutterTts = FlutterTts();

  @override
  void initState() {
    super.initState();
    initData();
  }

  Future<void> initData() async {
    learningLang = AppSettings.learningLanguage;
    nativeLang = AppSettings.nativeLanguage;

    await widget.service.load();

    setState(() {
      currentItem = widget.service.getRandom();
    });
  }

  void nextItem() {
    setState(() {
      currentItem = widget.service.getRandom();
    });
  }

  Future speak(String text, String langCode) async {
    final ttsLang = AppSettings.ttsCodes[langCode] ?? "en-US";
    await flutterTts.setLanguage(ttsLang);
    await flutterTts.speak(text);
  }

  @override
  Widget build(BuildContext context) {
    if (currentItem == null) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    final learningText = widget.getText(currentItem as T, learningLang);
    final nativeText = widget.getText(currentItem as T, nativeLang);

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        actions: [
          IconButton(
            icon: const Icon(Icons.volume_up),
            onPressed: () {
              if (currentItem != null) {
                final text = widget.getText(currentItem as T, learningLang);
                speak(text, learningLang);
              }
            },
          ),
        ],
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [

            /// 🔝 CONTENIDO
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [

                  /// 🌍 Idioma aprendizaje
                  Text(
                    learningText,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 30),

                  /// 🧠 Idioma nativo
                  Text(
                    nativeText,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.grey[700],
                    ),
                  ),
                ],
              ),
            ),

            /// 🔽 Botón
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: nextItem,
                child: const Text("Siguiente"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}