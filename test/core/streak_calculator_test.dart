import 'package:flutter_test/flutter_test.dart';
import 'package:lab_portal/core/utils/streak_calculator.dart';

void main() {
  group('StreakCalculator', () {
    test('computes current streak, longest streak, and consistency rate', () {
      final asOf = DateTime.utc(2026, 4, 10);
      final counts = <DateTime, int>{
