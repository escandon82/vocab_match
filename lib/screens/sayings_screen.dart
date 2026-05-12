import 'package:flutter/material.dart';
import '../services/content_service.dart';
import '../l10n/app_localizations.dart';
import 'content_screen.dart';

class SayingsScreen extends StatelessWidget {
  const SayingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    final service = ContentService<Map<String, dynamic>>(
      assetPath: 'assets/data/sayings.json',
      jsonKey: 'Refranes',
      fromJson: (json) => json,
    );

    return ContentScreen<Map<String, dynamic>>(
      title: loc.sayings, // ✅ intl correcto
      service: service,
      getText: (item, lang) => item[lang] ?? "",
    );
  }
}