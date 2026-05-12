import 'package:flutter/material.dart';
import 'topics_screen.dart';
import 'questions_screen.dart';
import 'phrases_screen.dart';
import 'antonyms_screen.dart';
import 'sayings_screen.dart';
import 'tongue_twister_screen.dart';
import 'settings_screen.dart';
import '../config/app_settings.dart';
import '../l10n/app_localizations.dart';

class HomeScreen extends StatefulWidget {
  final VoidCallback onThemeChanged;
  final Function(String) onLanguageChanged;

  const HomeScreen({
    super.key,
    required this.onThemeChanged,
    required this.onLanguageChanged,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  /// 🎨 Paleta consistente (8 botones)
  static const List<Color> _buttonColors = [
    Color(0xFF2563EB),
    Color(0xFF7C3AED),
    Color(0xFFDB2777),
    Color(0xFFDC2626),
    Color(0xFFF59E0B),
    Color(0xFF059669),
    Color(0xFF0891B2),
    Color(0xFF4F46E5),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final loc = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,

      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: constraints.maxHeight,
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    children: [

                      const SizedBox(height: 10),

                      // 🔝 HEADER
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            '${loc.hello}, Renny Escandón 👋',
                            style: theme.textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          CircleAvatar(
                            radius: 22,
                            backgroundColor: theme.colorScheme.primary,
                            child: const Icon(Icons.person, color: Colors.white),
                          ),
                        ],
                      ),

                      const SizedBox(height: 30),

                      // 🌍 IDIOMA ACTUAL
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: theme.cardColor,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(_getLanguageName(AppSettings.nativeLanguage)),
                            const SizedBox(width: 10),
                            const Icon(Icons.arrow_forward),
                            const SizedBox(width: 10),
                            Text(_getLanguageName(AppSettings.learningLanguage)),
                          ],
                        ),
                      ),

                      const SizedBox(height: 40),

                      // 🎮 BOTONES

                      _buildMainButton(context,
                        title: loc.topics,
                        icon: Icons.menu_book,
                        index: 0,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const TopicsScreen(),
                            ),
                          );
                        },
                      ),

                      const SizedBox(height: 20),

                      _buildMainButton(context,
                        title: loc.questions,
                        icon: Icons.quiz,
                        index: 1,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const QuestionsScreen(),
                            ),
                          );
                        },
                      ),

                      const SizedBox(height: 20),

                      _buildMainButton(context,
                        title: loc.phrases,
                        icon: Icons.chat,
                        index: 2,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const PhrasesScreen(),
                            ),
                          );
                        },
                      ),

                      const SizedBox(height: 20),

                      _buildMainButton(context,
                        title: loc.antonyms,
                        icon: Icons.compare_arrows,
                        index: 3,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => AntonymsScreen(),
                            ),
                          );
                        },
                      ),

                      const SizedBox(height: 20),

                      _buildMainButton(context,
                        title: loc.sayings,
                        icon: Icons.format_quote,
                        index: 4,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => SayingsScreen(),
                            ),
                          );
                        },
                      ),

                      const SizedBox(height: 20),

                      _buildMainButton(context,
                        title: loc.tongueTwisters,
                        icon: Icons.record_voice_over,
                        index: 5,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const TongueTwisterScreen(),
                            ),
                          );
                        },
                      ),

                      const SizedBox(height: 20),

                      _buildMainButton(context,
                        title: loc.statistics,
                        icon: Icons.bar_chart,
                        index: 6,
                        onTap: () {},
                      ),

                      const SizedBox(height: 20),

                      _buildMainButton(context,
                        title: loc.settings,
                        icon: Icons.settings,
                        index: 7,
                        onTap: () async {
                          await Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => SettingsScreen(
                                onThemeChanged: widget.onThemeChanged,
                                onLanguageChanged: widget.onLanguageChanged,
                              ),
                            ),
                          );

                          setState(() {});
                        },
                      ),

                      const SizedBox(height: 30),

                      // 💡 FOOTER
                      Text(
                        loc.appVersion,
                        style: theme.textTheme.bodySmall,
                      ),

                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  String _getLanguageName(String code) {
    return AppSettings.languages[code] ?? code;
  }

  /// 🔥 BOTÓN PRO (Material + InkWell)
  Widget _buildMainButton(
      BuildContext context, {
        required String title,
        required IconData icon,
        required int index,
        required VoidCallback onTap,
      }) {
    final color = _buttonColors[index % _buttonColors.length];

    return Material(
      color: color,
      borderRadius: BorderRadius.circular(16),
      elevation: 4,
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        splashColor: Colors.white.withValues(alpha: 0.2),
        highlightColor: Colors.white.withValues(alpha: 0.1),
        onTap: onTap,
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 18),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: Colors.white),
              const SizedBox(width: 10),
              Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}