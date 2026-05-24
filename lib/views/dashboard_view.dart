import 'package:flutter/material.dart';
import '../models/highlight_rule.dart';
import '../viewmodels/numbers_viewmodel.dart';
import 'widgets/number_detail_sheet.dart';
import 'widgets/number_grid_tile.dart';
import 'widgets/rule_card.dart';

/// The primary UI view of the application, reactively bound to the state via a [NumbersViewModel].
class DashboardView extends StatelessWidget {
  final NumbersViewModel viewModel;

  const DashboardView({
    super.key,
    required this.viewModel,
  });

  /// Displays the dynamic bottom properties sheet modal for a tapped integer
  void _showNumberDetails(BuildContext context, int number) {
    final properties = viewModel.getPropertiesForNumber(number);
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF0F172A),
      elevation: 30,
      barrierColor: Colors.black.withValues(alpha: 0.6),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
      ),
      builder: (context) => NumberDetailSheet(properties: properties),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // 1. Nebula Cosmic Radial Backdrop Gradient
          Container(
            decoration: const BoxDecoration(
              gradient: RadialGradient(
                center: Alignment(0, -0.6),
                radius: 1.6,
                colors: [
                  Color(0xFF1E1B4B), // indigo-space
                  Color(0xFF020617), // slate-black
                ],
              ),
            ),
          ),

          SafeArea(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 800), // wide layout protection
                child: ListenableBuilder(
                  listenable: viewModel,
                  builder: (context, _) {
                    final activeStyle = RuleStyle.fromRule(viewModel.selectedRule);
                    final matchCount = viewModel.getMatchCount();
                    final double matchPercent = matchCount / 100.0;

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // 2. Responsive Header Panel
                        Padding(
                          padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    "PLAY NUMBERS",
                                    style: TextStyle(
                                      fontSize: 11,
                                      fontWeight: FontWeight.w900,
                                      letterSpacing: 2.5,
                                      color: Color(0xFF00F0FF),
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Row(
                                    children: [
                                      Text(
                                        activeStyle.title,
                                        style: const TextStyle(
                                          fontSize: 26,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.white,
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      AnimatedContainer(
                                        duration: const Duration(milliseconds: 300),
                                        width: 8,
                                        height: 8,
                                        decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          color: viewModel.selectedRule == HighlightRule.none
                                              ? Colors.grey
                                              : activeStyle.baseColor,
                                          boxShadow: viewModel.selectedRule == HighlightRule.none
                                              ? []
                                              : [
                                                  BoxShadow(
                                                    color: activeStyle.glowColor.withValues(alpha: 0.8),
                                                    blurRadius: 8,
                                                    spreadRadius: 1,
                                                  )
                                                ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                              // Circular Percentage Metric
                              Stack(
                                alignment: Alignment.center,
                                children: [
                                  SizedBox(
                                    width: 52,
                                    height: 52,
                                    child: CircularProgressIndicator(
                                      value: matchPercent,
                                      strokeWidth: 4.5,
                                      backgroundColor: const Color(0x1AFFFFFF),
                                      valueColor: AlwaysStoppedAnimation<Color>(
                                          viewModel.selectedRule == HighlightRule.none
                                              ? const Color(0xFF475569)
                                              : activeStyle.baseColor),
                                    ),
                                  ),
                                  Text(
                                    "${(matchPercent * 100).toInt()}%",
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold,
                                      color: viewModel.selectedRule == HighlightRule.none
                                          ? const Color(0xFF94A3B8)
                                          : activeStyle.baseColor,
                                    ),
                                  ),
                                ],
                              )
                            ],
                          ),
                        ),

                        // Active Rule Descriptions
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                          child: AnimatedSize(
                            duration: const Duration(milliseconds: 250),
                            alignment: Alignment.topLeft,
                            child: Text(
                              viewModel.selectedRule == HighlightRule.none
                                  ? "Tap any rule below or adjust settings to highlight numbers in real-time."
                                  : "${activeStyle.description} ($matchCount highlighted)",
                              style: const TextStyle(
                                fontSize: 13,
                                color: Colors.white60,
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 16),

                        // 3. Highlight Rules Selector Ribbon
                        SizedBox(
                          height: 125,
                          child: ListView(
                            scrollDirection: Axis.horizontal,
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            physics: const BouncingScrollPhysics(),
                            children: HighlightRule.values.map((rule) {
                              return RuleCard(
                                rule: rule,
                                isSelected: viewModel.selectedRule == rule,
                                onTap: () => viewModel.updateRule(rule),
                              );
                            }).toList(),
                          ),
                        ),

                        // 4. Custom Multiples Slider (Active when rule is multiples)
                        AnimatedSize(
                          duration: const Duration(milliseconds: 250),
                          child: viewModel.selectedRule == HighlightRule.multiples
                              ? Padding(
                                  padding: const EdgeInsets.fromLTRB(20, 12, 20, 4),
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                                    decoration: BoxDecoration(
                                      color: const Color(0x0CFFFFFF),
                                      borderRadius: BorderRadius.circular(16),
                                      border: Border.all(color: const Color(0x0EFFFFFF)),
                                    ),
                                    child: Row(
                                      children: [
                                        Text(
                                          "Multiple of: ${viewModel.multiplesMultiplier}",
                                          style: const TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.w600,
                                            color: Color(0xFFFF6E40),
                                          ),
                                        ),
                                        Expanded(
                                          child: SliderTheme(
                                            data: SliderTheme.of(context).copyWith(
                                              activeTrackColor: const Color(0xFFFF6E40),
                                              inactiveTrackColor: Colors.white10,
                                              thumbColor: const Color(0xFFFF6E40),
                                              overlayColor: const Color(0x33FF6E40),
                                              valueIndicatorColor: const Color(0xFFFF6E40),
                                            ),
                                            child: Slider(
                                              value: viewModel.multiplesMultiplier.toDouble(),
                                              min: 2,
                                              max: 15,
                                              divisions: 13,
                                              label: "${viewModel.multiplesMultiplier}",
                                              onChanged: (double val) {
                                                viewModel.updateMultiplier(val.toInt());
                                              },
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                )
                              : const SizedBox.shrink(),
                        ),

                        // 5. Glassmorphic Grid Panel
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
                            child: Container(
                              decoration: BoxDecoration(
                                color: const Color(0x0AFFFFFF),
                                borderRadius: BorderRadius.circular(24),
                                border: Border.all(color: const Color(0x09FFFFFF)),
                              ),
                              padding: const EdgeInsets.all(12),
                              child: LayoutBuilder(
                                builder: (context, constraints) {
                                  final double gridWidth = constraints.maxWidth;
                                  int columns = 10;
                                  
                                  // Responsive columns
                                  if (gridWidth < 300) {
                                    columns = 6;
                                  } else if (gridWidth < 400) {
                                    columns = 8;
                                  }

                                  return GridView.builder(
                                    physics: const BouncingScrollPhysics(),
                                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                                      crossAxisCount: columns,
                                      mainAxisSpacing: 8,
                                      crossAxisSpacing: 8,
                                      childAspectRatio: 1.0,
                                    ),
                                    itemCount: 100,
                                    itemBuilder: (context, index) {
                                      final number = index + 1;
                                      final isMatch = viewModel.isHighlighted(number);
                                      return NumberGridTile(
                                        number: number,
                                        isHighlighted: isMatch,
                                        ruleStyle: activeStyle,
                                        isHovered: viewModel.hoveredNumber == number,
                                        onHover: (hovering) {
                                          viewModel.updateHoveredNumber(hovering ? number : null);
                                        },
                                        onTap: () {
                                          _showNumberDetails(context, number);
                                        },
                                      );
                                    },
                                  );
                                },
                              ),
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
