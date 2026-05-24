import 'package:flutter/material.dart';

/// Dynamic rules for highlighting numbers in the grid
enum HighlightRule {
  none,
  odd,
  even,
  prime,
  fibonacci,
  multiples,
}

/// Model carrying color scheme and styling configurations for each mathematical rule
class RuleStyle {
  final String title;
  final String description;
  final IconData icon;
  final Color baseColor;
  final List<Color> gradientColors;
  final Color glowColor;

  const RuleStyle({
    required this.title,
    required this.description,
    required this.icon,
    required this.baseColor,
    required this.gradientColors,
    required this.glowColor,
  });

  /// Generate rule styles dynamically
  factory RuleStyle.fromRule(HighlightRule rule) {
    switch (rule) {
      case HighlightRule.none:
        return const RuleStyle(
          title: "Clear Grid",
          description: "No filters active. All numbers in clean state.",
          icon: Icons.grid_view_rounded,
          baseColor: Colors.grey,
          gradientColors: [Color(0xFF334155), Color(0xFF1E293B)],
          glowColor: Colors.transparent,
        );
      case HighlightRule.odd:
        return const RuleStyle(
          title: "Odd Numbers",
          description: "Integers not divisible by 2.",
          icon: Icons.looks_one_rounded,
          baseColor: Color(0xFFFFB000), // Rich Neon Amber
          gradientColors: [Color(0xFFFFD54F), Color(0xFFFF8F00)],
          glowColor: Color(0xFFFFB000),
        );
      case HighlightRule.even:
        return const RuleStyle(
          title: "Even Numbers",
          description: "Integers divisible by 2.",
          icon: Icons.looks_two_rounded,
          baseColor: Color(0xFF00F0FF), // Cyber Cyan
          gradientColors: [Color(0xFF26C6DA), Color(0xFF00ACC1)],
          glowColor: Color(0xFF00F0FF),
        );
      case HighlightRule.prime:
        return const RuleStyle(
          title: "Primes",
          description: "Numbers greater than 1 with exactly two divisors.",
          icon: Icons.auto_awesome_rounded,
          baseColor: Color(0xFFE040FB), // Vibrant Violet
          gradientColors: [Color(0xFFF50057), Color(0xFFD500F9)],
          glowColor: Color(0xFFE040FB),
        );
      case HighlightRule.fibonacci:
        return const RuleStyle(
          title: "Fibonacci",
          description: "Numbers generated from the sum of the preceding two.",
          icon: Icons.blur_on_rounded,
          baseColor: Color(0xFF00E676), // Bright Emerald
          gradientColors: [Color(0xFF69F0AE), Color(0xFF00C853)],
          glowColor: Color(0xFF00E676),
        );
      case HighlightRule.multiples:
        return const RuleStyle(
          title: "Multiples of X",
          description: "Numbers divisible by the custom selected multiplier.",
          icon: Icons.hub_rounded,
          baseColor: Color(0xFFFF6E40), // Vivid Orange
          gradientColors: [Color(0xFFFFAB40), Color(0xFFFF3D00)],
          glowColor: Color(0xFFFF6E40),
        );
    }
  }
}
