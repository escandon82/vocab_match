import 'package:flutter/material.dart';

class WordTile extends StatelessWidget {
  final String text;
  final bool selected;
  final bool isCorrect;
  final bool isWrong;
  final bool isHidden;
  final VoidCallback onTap;

  const WordTile({
    super.key,
    required this.text,
    required this.selected,
    required this.onTap,
    this.isCorrect = false,
    this.isWrong = false,
    this.isHidden = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scale = isCorrect ? 1.15 : 1.0;

    // 🎨 COLORES PROFESIONALES (adaptativos)
    Color bgColor = theme.cardColor;
    Color borderColor = theme.dividerColor;
    Color textColor = theme.textTheme.bodyLarge?.color ?? Colors.black;

    if (isCorrect) {
      bgColor = Colors.green.shade500;
      borderColor = Colors.green.shade700;
      textColor = Colors.white;
    } else if (isWrong) {
      bgColor = Colors.red.shade500;
      borderColor = Colors.red.shade700;
      textColor = Colors.white;
    } else if (selected) {
      bgColor = theme.colorScheme.primary.withValues(alpha: 0.15);
      borderColor = theme.colorScheme.primary;
      textColor = theme.colorScheme.primary;
    }

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: AnimatedOpacity(
        duration: const Duration(milliseconds: 250),
        opacity: isHidden ? 0.0 : 1.0,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          transform: Matrix4.identity()
            ..scaleByDouble(scale, scale, 1.0, 1.0),
          margin: const EdgeInsets.symmetric(vertical: 6),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          decoration: BoxDecoration(
            color: bgColor,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: borderColor, width: 1.5),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.05),
                blurRadius: 6,
                offset: const Offset(0, 3),
              )
            ],
          ),
          child: Center(
            child: Text(
              text,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyLarge?.copyWith(
                fontWeight: FontWeight.w600,
                color: textColor,
              ),
            ),
          ),
        ),
      ),
    );
  }
}