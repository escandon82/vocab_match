import 'package:flutter/material.dart';
import '../services/topics_service.dart';
import '../l10n/app_localizations.dart';
import 'game_screen.dart';

class TopicsScreen extends StatefulWidget {
  const TopicsScreen({super.key});

  @override
  State<TopicsScreen> createState() => _TopicsScreenState();
}

class _TopicsScreenState extends State<TopicsScreen> {

  List<String> topics = [];

  @override
  void initState() {
    super.initState();
    loadTopics();
  }

  Future<void> loadTopics() async {
    topics = await TopicsService.loadTopicKeys();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    if (topics.isEmpty) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text(loc.topics)),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: topics.length,
        itemBuilder: (context, index) {

          final topicId = topics[index];

          final title = _getTopicTitle(loc, topicId);

          return Container(
            margin: const EdgeInsets.symmetric(vertical: 6),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: theme.cardColor,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 6,
                )
              ],
            ),
            child: Row(
              children: [

                IconButton(
                  icon: const Icon(Icons.school, color: Colors.green),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => GameScreen(topic: topicId),
                      ),
                    );
                  },
                ),

                IconButton(
                  icon: const Icon(Icons.sports_esports, color: Colors.orange),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => GameScreen(
                          topic: topicId,
                          isCompetitive: true,
                        ),
                      ),
                    );
                  },
                ),

                const SizedBox(width: 10),

                Expanded(
                  child: Text(
                    title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  /// 🔥 MAPEO TIPADO (sin hacks, sin helpers externos)
  String _getTopicTitle(AppLocalizations loc, String key) {
    switch (key) {
      case 'topic_adjectives': return loc.topic_adjectives;
      case 'topic_animals': return loc.topic_animals;
      case 'topic_body': return loc.topic_body;
      case 'topic_clothing': return loc.topic_clothing;
      case 'topic_colors': return loc.topic_colors;
      case 'topic_days': return loc.topic_days;
      case 'topic_drinks': return loc.topic_drinks;
      case 'topic_electronics': return loc.topic_electronics;
      case 'topic_elements': return loc.topic_elements;
      case 'topic_entertainment': return loc.topic_entertainment;
      case 'topic_family': return loc.topic_family;
      case 'topic_food': return loc.topic_food;
      case 'topic_health': return loc.topic_health;
      case 'topic_holidays': return loc.topic_holidays;
      case 'topic_house': return loc.topic_house;
      case 'topic_jobs': return loc.topic_jobs;
      case 'topic_languages': return loc.topic_languages;
      case 'topic_literature': return loc.topic_literature;
      case 'topic_materials': return loc.topic_materials;
      case 'topic_math': return loc.topic_math;
      case 'topic_measurements': return loc.topic_measurements;
      case 'topic_medicine': return loc.topic_medicine;
      case 'topic_money': return loc.topic_money;
      case 'topic_months': return loc.topic_months;
      case 'topic_nature': return loc.topic_nature;
      case 'topic_numbers': return loc.topic_numbers;
      case 'topic_objects': return loc.topic_objects;
      case 'topic_ordinalnumbers': return loc.topic_ordinalnumbers;
      case 'topic_places': return loc.topic_places;
      case 'topic_politics': return loc.topic_politics;
      case 'topic_project': return loc.topic_project;
      case 'topic_roles': return loc.topic_roles;
      case 'topic_questions': return loc.topic_questions;
      case 'topic_time': return loc.topic_time;
      case 'topic_tools': return loc.topic_tools;
      case 'topic_traffic': return loc.topic_traffic;
      case 'topic_verbs': return loc.topic_verbs;
      case 'topic_weather': return loc.topic_weather;

      default:
        return key; // fallback seguro
    }
  }
}