import 'package:flutter/material.dart';
import '../../../models/number_properties.dart';

/// Modal bottom drawer showing complete mathematical properties for a selected integer
class NumberDetailSheet extends StatelessWidget {
  final NumberProperties properties;

  const NumberDetailSheet({
    super.key,
    required this.properties,
  });

  @override
  Widget build(BuildContext context) {
    final number = properties.number;
    final isPrime = properties.isPrime;
    final isFib = properties.isFibonacci;

    return Container(
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
        border: Border.all(color: const Color(0x1F94A3B8), width: 1.5),
        gradient: const LinearGradient(
          colors: [Color(0xFF0F172A), Color(0xFF1E293B)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      padding: const EdgeInsets.all(24.0),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Center(
              child: Container(
                width: 50,
                height: 5,
                decoration: BoxDecoration(
                  color: Colors.white24,
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    gradient: LinearGradient(
                      colors: isPrime
                          ? [const Color(0xFFE040FB), const Color(0xFFD500F9)]
                          : isFib
                              ? [const Color(0xFF00E676), const Color(0xFF00C853)]
                              : [const Color(0xFF00F0FF), const Color(0xFF00ACC1)],
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: (isPrime
                                ? const Color(0xFFE040FB)
                                : isFib
                                    ? const Color(0xFF00E676)
                                    : const Color(0xFF00F0FF))
                            .withValues(alpha: 0.3),
                        blurRadius: 15,
                        spreadRadius: 2,
                      )
                    ],
                  ),
                  child: Text(
                    "$number",
                    style: const TextStyle(
                      fontSize: 36,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      height: 1.0,
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Properties of $number",
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        isPrime ? "Prime & Composite checks complete." : "Composite Integer.",
                        style: const TextStyle(
                          fontSize: 14,
                          color: Colors.white60,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 28),
            const Text(
              "MATHEMATICAL SIGNATURES",
              style: TextStyle(
                fontSize: 11,
                letterSpacing: 1.5,
                fontWeight: FontWeight.w800,
                color: Colors.white38,
              ),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: properties.matchingRules.map((rule) {
                final isAccent = ["Odd", "Even", "Prime", "Fibonacci"].contains(rule);
                return Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: isAccent ? const Color(0x1F00F0FF) : const Color(0x0CFFFFFF),
                    borderRadius: BorderRadius.circular(30),
                    border: Border.all(
                      color: isAccent ? const Color(0x4D00F0FF) : const Color(0x13FFFFFF),
                    ),
                  ),
                  child: Text(
                    rule,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: isAccent ? const Color(0xFF00F0FF) : Colors.white70,
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 24),
            const Text(
              "FACTS & VALUES",
              style: TextStyle(
                fontSize: 11,
                letterSpacing: 1.5,
                fontWeight: FontWeight.w800,
                color: Colors.white38,
              ),
            ),
            const SizedBox(height: 12),
            _buildFactRow("Prime Factorization", properties.primeFactorization, Icons.blur_circular),
            _buildFactRow("Binary System", properties.binaryString, Icons.developer_mode),
            _buildFactRow("Hexadecimal", properties.hexString, Icons.tag),
            _buildFactRow(
              "Divisors (${properties.divisors.length})",
              properties.divisors.join(", "),
              Icons.format_list_bulleted,
              isLast: true,
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  /// Row element helper inside the facts list
  Widget _buildFactRow(String label, String value, IconData icon, {bool isLast = false}) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14.0),
      decoration: BoxDecoration(
        border: isLast ? null : const Border(bottom: BorderSide(color: Color(0x0EFFFFFF))),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20, color: const Color(0xFF94A3B8)),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: Colors.white60,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
