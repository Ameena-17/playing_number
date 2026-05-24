import 'package:flutter/material.dart';
import '../models/highlight_rule.dart';
import '../models/number_properties.dart';

/// State Manager for the PlayNumbers grid. Encapsulates caching and state updates.
class NumbersViewModel extends ChangeNotifier {
  // Reactive fields
  HighlightRule _selectedRule = HighlightRule.none;
  int _multiplesMultiplier = 3;
  int? _hoveredNumber;

  // Precomputed Math Sets for O(1) grid rendering checks
  final Set<int> _primes = {};
  final Set<int> _fibonacci = {};

  NumbersViewModel() {
    _precomputeMath();
  }

  // Getters
  HighlightRule get selectedRule => _selectedRule;
  int get multiplesMultiplier => _multiplesMultiplier;
  int? get hoveredNumber => _hoveredNumber;
  Set<int> get primes => _primes;
  Set<int> get fibonacci => _fibonacci;

  /// Run precomputations on initialization (Sieve/Trial division for primes & Fibonacci)
  void _precomputeMath() {
    // 1. Precompute primes up to 100
    for (int i = 1; i <= 100; i++) {
      if (_isPrimeCheck(i)) _primes.add(i);
    }

    // 2. Precompute Fibonacci up to 100
    int a = 1;
    int b = 1;
    _fibonacci.add(a);
    while (b <= 100) {
      _fibonacci.add(b);
      int next = a + b;
      a = b;
      b = next;
    }
  }

  /// Primality check helper using O(sqrt(N)) trial division
  bool _isPrimeCheck(int n) {
    if (n < 2) return false;
    for (int i = 2; i * i <= n; i++) {
      if (n % i == 0) return false;
    }
    return true;
  }

  /// Check whether a number matches the active mathematical rule
  bool isHighlighted(int number) {
    switch (_selectedRule) {
      case HighlightRule.none:
        return false;
      case HighlightRule.odd:
        return number % 2 != 0;
      case HighlightRule.even:
        return number % 2 == 0;
      case HighlightRule.prime:
        return _primes.contains(number);
      case HighlightRule.fibonacci:
        return _fibonacci.contains(number);
      case HighlightRule.multiples:
        return number % _multiplesMultiplier == 0;
    }
  }

  /// Get how many numbers in the grid match the currently active rule
  int getMatchCount() {
    int count = 0;
    for (int i = 1; i <= 100; i++) {
      if (isHighlighted(i)) count++;
    }
    return count;
  }

  /// Generate full math signatures and facts for a given tapped number
  NumberProperties getPropertiesForNumber(int number) {
    return NumberProperties.fromNumber(
      number: number,
      isPrime: _primes.contains(number),
      isFibonacci: _fibonacci.contains(number),
    );
  }

  // Setters (with listener notifications)
  
  void updateRule(HighlightRule rule) {
    if (_selectedRule != rule) {
      _selectedRule = rule;
      notifyListeners();
    }
  }

  void updateMultiplier(int value) {
    if (_multiplesMultiplier != value) {
      _multiplesMultiplier = value;
      notifyListeners();
    }
  }

  void updateHoveredNumber(int? number) {
    if (_hoveredNumber != number) {
      _hoveredNumber = number;
      notifyListeners();
    }
  }
}
