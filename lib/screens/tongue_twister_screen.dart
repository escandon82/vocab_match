import 'package:flutter/material.dart';
import '../config/app_settings.dart';
import '../l10n/app_localizations.dart';
import '../services/tts_service.dart';
import '../services/tongue_twister_service.dart';

class TongueTwisterScreen extends StatefulWidget {
  const TongueTwisterScreen({super.key});

  @override
  State<TongueTwisterScreen> createState() => _TongueTwisterScreenState();
}

class _TongueTwisterScreenState extends State<TongueTwisterScreen> {

  String currentTwister = "";

  @override
  void initState() {
    super.initState();
    initData();
  }

  Future<void> initData() async {
    await TongueTwisterService.load();
    loadNewTwister();
  }

  void loadNewTwister() {
    setState(() {
      currentTwister = TongueTwisterService.getRandom(
        AppSettings.learningLanguage,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: Text(loc.tongueTwisters),

        /// 🔊 AUDIO (arriba derecha ✔)
        actions: [
          IconButton(
            icon: const Icon(Icons.volume_up),
            onPressed: currentTwister.isNotEmpty
                ? () => TtsService.speak(
              currentTwister,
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
          child: Text(
            currentTwister,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 24,
              height: 1.5,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),

      /// 🔽 BOTÓN
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: loadNewTwister,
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
      ),
    );
  }
}