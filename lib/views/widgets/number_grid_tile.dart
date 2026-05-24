import 'package:flutter/material.dart';
import '../../../models/highlight_rule.dart';

/// A stateful grid tile widget that manages tactile scaling, hover responses, and highlight visual changes.
class NumberGridTile extends StatefulWidget {
  final int number;
  final bool isHighlighted;
  final RuleStyle ruleStyle;
  final bool isHovered;
  final ValueChanged<bool> onHover;
  final VoidCallback onTap;

  const NumberGridTile({
    super.key,
    required this.number,
    required this.isHighlighted,
    required this.ruleStyle,
    required this.isHovered,
    required this.onHover,
    required this.onTap,
  });

  @override
  State<NumberGridTile> createState() => _NumberGridTileState();
}

class _NumberGridTileState extends State<NumberGridTile> with SingleTickerProviderStateMixin {
  late AnimationController _animController;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    // Bouncy gesture scale animation controller on press down
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 100),
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.9).animate(
      CurvedAnimation(parent: _animController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _animController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scale = widget.isHovered ? 1.05 : 1.0;

    return MouseRegion(
      onEnter: (_) => widget.onHover(true),
      onExit: (_) => widget.onHover(false),
      child: GestureDetector(
        onTapDown: (_) => _animController.forward(),
        onTapUp: (_) => _animController.reverse(),
        onTapCancel: () => _animController.reverse(),
        onTap: widget.onTap,
        child: AnimatedScale(
          scale: scale * _scaleAnimation.value,
          duration: const Duration(milliseconds: 120),
          curve: Curves.easeOut,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            curve: Curves.easeInOut,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              gradient: widget.isHighlighted
                  ? LinearGradient(
                      colors: widget.ruleStyle.gradientColors,
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    )
                  : null,
              color: widget.isHighlighted ? null : const Color(0x0DFFFFFF),
              border: Border.all(
                color: widget.isHighlighted
                    ? widget.ruleStyle.baseColor.withValues(alpha: 0.8)
                    : const Color(0x0CFFFFFF),
                width: widget.isHighlighted ? 1.5 : 1.0,
              ),
              boxShadow: widget.isHighlighted
                  ? [
                      BoxShadow(
                        color: widget.ruleStyle.glowColor.withValues(alpha: 0.35),
                        blurRadius: 6,
                        spreadRadius: 0.5,
                      )
                    ]
                  : [],
            ),
            child: Text(
              "${widget.number}",
              style: TextStyle(
                fontSize: 13,
                fontWeight: widget.isHighlighted ? FontWeight.w800 : FontWeight.w500,
                color: widget.isHighlighted ? Colors.white : Colors.white70,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
