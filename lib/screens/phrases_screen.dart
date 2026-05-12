import 'package:flutter/material.dart';
import '../services/content_service.dart';
import '../l10n/app_localizations.dart';
import '../models/word.dart'; // ✅ FALTABA
import 'content_screen.dart';

class PhrasesScreen extends StatelessWidget {
  const PhrasesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    final service = ContentService<Word>(
      assetPath: 'assets/data/phrases.json',
      jsonKey: 'Frases',
      fromJson: (json) => Word.fromJson(json),
    );

    return ContentScreen<Word>(
      title: loc.phrases,
      service: service,
      getText: (item, lang) => item.get(lang),
    );
  }
}