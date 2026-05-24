/// Represents mathematical properties and facts computed for a specific number.
class NumberProperties {
  final int number;
  final bool isOdd;
  final bool isPrime;
  final bool isFibonacci;
  final List<int> divisors;
  final String binaryString;
  final String hexString;
  final String primeFactorization;
  final List<String> matchingRules;

  const NumberProperties({
    required this.number,
    required this.isOdd,
    required this.isPrime,
    required this.isFibonacci,
    required this.divisors,
    required this.binaryString,
    required this.hexString,
    required this.primeFactorization,
    required this.matchingRules,
  });

  /// Factory method to calculate properties dynamically for a given number.
  factory NumberProperties.fromNumber({
    required int number,
    required bool isPrime,
    required bool isFibonacci,
  }) {
    final isOdd = number % 2 != 0;

    // 1. Calculate Divisors
    final List<int> divisors = [];
    for (int i = 1; i <= number; i++) {
      if (number % i == 0) divisors.add(i);
    }

    // 2. Binary and Hex
    final binaryString = number.toRadixString(2);
    final hexString = "0x${number.toRadixString(16).toUpperCase()}";

    // 3. Prime Factorization with unicode superscripts
    String factorization = "";
    if (isPrime) {
      factorization = "$number (Prime)";
    } else if (number == 1) {
      factorization = "1 (Not Prime/Composite)";
    } else {
      int temp = number;
      Map<int, int> factors = {};
      for (int i = 2; i * i <= temp; i++) {
        while (temp % i == 0) {
          factors[i] = (factors[i] ?? 0) + 1;
          temp ~/= i;
        }
      }
      if (temp > 1) {
        factors[temp] = (factors[temp] ?? 0) + 1;
      }

      String toSuperscript(int exp) {
        const superscripts = {
          '0': '⁰', '1': '¹', '2': '²', '3': '³', '4': '⁴',
          '5': '⁵', '6': '⁶', '7': '⁷', '8': '⁸', '9': '⁹'
        };
        return exp.toString().split('').map((char) => superscripts[char] ?? char).join();
      }

      factorization = factors.entries.map((e) {
        return e.value == 1 ? "${e.key}" : "${e.key}${toSuperscript(e.value)}";
      }).join(" × ");
    }

    // 4. Determine matching rule labels
    final List<String> matchingRules = [];
    if (isOdd) matchingRules.add("Odd");
    if (!isOdd) matchingRules.add("Even");
    if (isPrime) matchingRules.add("Prime");
    if (isFibonacci) matchingRules.add("Fibonacci");
    for (int i = 2; i <= 10; i++) {
      if (number % i == 0) matchingRules.add("Multiple of $i");
    }

    return NumberProperties(
      number: number,
      isOdd: isOdd,
      isPrime: isPrime,
      isFibonacci: isFibonacci,
      divisors: divisors,
      binaryString: binaryString,
      hexString: hexString,
      primeFactorization: factorization,
      matchingRules: matchingRules,
    );
  }
}
