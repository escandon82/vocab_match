import 'package:flutter/material.dart';
import '../services/tts_service.dart';
import '../config/app_settings.dart';
import '../l10n/app_localizations.dart';
import '../services/antonyms_service.dart';

class AntonymsScreen extends StatefulWidget {
  const AntonymsScreen({super.key});

  @override
  State<AntonymsScreen> createState() => _AntonymsScreenState();
}

class _AntonymsScreenState extends State<AntonymsScreen> {
  final AntonymsService _service = AntonymsService();

  Map<String, dynamic>? currentQuestion;

  String? selectedOption;
  bool answered = false;

  @override
  @override
  void initState() {
    super.initState();
    _init();
  }

  Future<void> _init() async {
    await _service.loadData();
    _loadQuestion();
  }

  void _loadQuestion() {
    currentQuestion = _service.generateQuestion(
      native: AppSettings.nativeLanguage,
      target: AppSettings.learningLanguage,
    );

    selectedOption = null;
    answered = false;

    setState(() {});
  }

  void _selectOption(String option) {
    if (answered) return;

    setState(() {
      selectedOption = option;
      answered = true;
    });
  }

  Color _getColor(String option) {
    if (!answered) return Colors.grey.shade200;

    if (option == currentQuestion!["correct"]) {
      return Colors.green.shade300;
    } else if (option == selectedOption) {
      return Colors.red.shade300;
    } else {
      return Colors.grey.shade200;
    }
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    if (currentQuestion == null) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    final question = currentQuestion!["question"];
    final translation = currentQuestion!["translation"];
    final options = List<String>.from(currentQuestion!["options"]);

    return Scaffold(
      appBar: AppBar(
        title: Text(loc.antonyms),
        actions: [
          IconButton(
            icon: const Icon(Icons.volume_up),
            onPressed: answered
                ? () => TtsService.speak(
              currentQuestion!["correct"],
              AppSettings.learningLanguage,
            )
                : null,
          ),
        ],
      ),
      body: Column(
        children: [
          const SizedBox(height: 20),

          /// 🌍 TRADUCCIÓN
          Text(
            translation,
            style: const TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 8),

          /// 🧠 PALABRA
          Text(
            question,
            style: const TextStyle(
              fontSize: 20,
              color: Colors.grey,
            ),
          ),

          const SizedBox(height: 30),

          /// 🎯 OPCIONES (vertical como pediste)
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: options.length,
              itemBuilder: (context, index) {
                final option = options[index];

                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: GestureDetector(
                    onTap: () => _selectOption(option),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        vertical: 18,
                        horizontal: 16,
                      ),
                      decoration: BoxDecoration(
                        color: _getColor(option),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Center(
                        child: Text(
                          option,
                          style: const TextStyle(fontSize: 18),
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          /// ⏭ BOTÓN SIGUIENTE (igual a tus otras pantallas)
          Padding(
            padding: const EdgeInsets.all(16),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: answered ? _loadQuestion : null,
                child: Text(loc.next), // ✔ usa intl si ya lo tienes
              ),
            ),
          ),
        ],
      ),
    );
  }
}