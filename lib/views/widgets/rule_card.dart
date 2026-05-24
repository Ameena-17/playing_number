import 'package:flutter/material.dart';
import '../../../models/highlight_rule.dart';

/// Interactive tactile card for selecting HighlightRules in the ribbon
class RuleCard extends StatelessWidget {
  final HighlightRule rule;
  final bool isSelected;
  final VoidCallback onTap;

  const RuleCard({
    super.key,
    required this.rule,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final style = RuleStyle.fromRule(rule);

    // Mini descriptive badge counts
    String badgeText = "";
    if (rule == HighlightRule.odd) badgeText = "50 odd";
    if (rule == HighlightRule.even) badgeText = "50 even";
    if (rule == HighlightRule.prime) badgeText = "25 primes";
    if (rule == HighlightRule.fibonacci) badgeText = "10 fibs";
    if (rule == HighlightRule.multiples) badgeText = "multiples";

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        width: 130,
        margin: const EdgeInsets.only(right: 12, bottom: 6, top: 6),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: isSelected
              ? LinearGradient(
                  colors: style.gradientColors,
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                )
              : const LinearGradient(
                  colors: [Color(0x0CFFFFFF), Color(0x06FFFFFF)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
          border: Border.all(
            color: isSelected ? style.baseColor.withValues(alpha: 0.7) : const Color(0x0EFFFFFF),
            width: isSelected ? 1.5 : 1.0,
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: style.glowColor.withValues(alpha: 0.35),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  )
                ]
              : [],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Icon(
                  style.icon,
                  size: 20,
                  color: isSelected ? Colors.white : style.baseColor,
                ),
                if (badgeText.isNotEmpty && !isSelected)
                  Text(
                    badgeText,
                    style: TextStyle(
                      fontSize: 9,
                      fontWeight: FontWeight.bold,
                      color: style.baseColor.withValues(alpha: 0.8),
                    ),
                  )
              ],
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  style.title,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                    color: isSelected ? Colors.white : Colors.white70,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  isSelected ? "Active" : "Tap to apply",
                  style: TextStyle(
                    fontSize: 10,
                    color: isSelected ? Colors.white70 : Colors.white38,
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
