import 'package:flutter_tts/flutter_tts.dart';
import '../config/app_settings.dart';

class TtsService {
  static final FlutterTts _tts = FlutterTts();

  /// 🔊 Hablar
  static Future speak(String text, String langCode) async {
    if (text.isEmpty) return;

    final ttsLang = AppSettings.ttsCodes[langCode] ?? "en-US";

    await _tts.stop(); // 🔥 evita solapamientos
    await _tts.setLanguage(ttsLang);
    await _tts.setSpeechRate(0.45); // velocidad cómoda
    await _tts.setPitch(1.0);

    await _tts.speak(text);
  }

  /// ⛔ Detener (opcional)
  static Future stop() async {
    await _tts.stop();
  }
}