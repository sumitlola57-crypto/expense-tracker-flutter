import 'package:flutter/material.dart';

class GradientBackground extends StatelessWidget {
  final Widget child;

  const GradientBackground({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: isDark
              ? [
            const Color(0xFF2A1B4D),
            const Color(0xFF4A2E7A),
            const Color(0xFF1F1235),
          ]
              : [
            const Color(0xFFB39DDB),
            const Color(0xFF9575CD),
            const Color(0xFFD1C4E9),
          ],
        ),
      ),
      child: child,
    );
  }
}