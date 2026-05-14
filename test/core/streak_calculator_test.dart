import 'package:flutter_test/flutter_test.dart';
import 'package:lab_portal/core/utils/streak_calculator.dart';

void main() {
  group('StreakCalculator', () {
    test('computes current streak, longest streak, and consistency rate', () {
      final asOf = DateTime.utc(2026, 4, 10);
      final counts = <DateTime, int>{
        DateTime.utc(2026, 4, 1): 2,
        DateTime.utc(2026, 4, 2): 1,
        DateTime.utc(2026, 4, 3): 4,
        DateTime.utc(2026, 4, 4): 3,
        DateTime.utc(2026, 4, 8): 1,
        DateTime.utc(2026, 4, 9): 5,
        DateTime.utc(2026, 4, 10): 2,
      };

      final stats = StreakCalculator.compute(counts, asOf: asOf, windowDays: 10);
      expect(stats.currentStreak, 3);
      expect(stats.longestStreak, 4);
      expect(stats.activeDays, 7);
      expect(stats.totalActivity, 18);
      expect(stats.consistencyRate, closeTo(0.7, 0.001));
    });

    test('keeps current streak alive when only yesterday is active', () {
      final asOf = DateTime.utc(2026, 5, 5);
      final counts = <DateTime, int>{
        DateTime.utc(2026, 5, 3): 1,
        DateTime.utc(2026, 5, 4): 2,
      };

      final stats = StreakCalculator.compute(counts, asOf: asOf, windowDays: 5);
      expect(stats.currentStreak, 2);
      expect(stats.longestStreak, 2);
    });

    test('ignores zero and negative counts and merges same-day entries', () {
      final asOf = DateTime.utc(2026, 5, 10);
      final counts = <DateTime, int>{
        DateTime.utc(2026, 5, 10, 8): 2,
        DateTime.utc(2026, 5, 10, 20): 3,
        DateTime.utc(2026, 5, 9): 0,
        DateTime.utc(2026, 5, 8): -1,
      };

      final stats = StreakCalculator.compute(counts, asOf: asOf, windowDays: 3);
      expect(stats.activeDays, 1);
      expect(stats.totalActivity, 5);
      expect(stats.currentStreak, 1);
    });

    test('heatmapLevel buckets activity counts into 0..4', () {
      expect(StreakCalculator.heatmapLevel(0), 0);
      expect(StreakCalculator.heatmapLevel(1, maxCount: 8), 1);
      expect(StreakCalculator.heatmapLevel(4, maxCount: 8), 2);
      expect(StreakCalculator.heatmapLevel(6, maxCount: 8), 3);
      expect(StreakCalculator.heatmapLevel(8, maxCount: 8), 4);
      expect(StreakCalculator.heatmapLevel(20, maxCount: 8), 4);
    });

    test('weeklyTotals aggregates trailing 7-day buckets oldest first', () {
      final asOf = DateTime.utc(2026, 5, 14);
      final counts = <DateTime, int>{
        DateTime.utc(2026, 5, 14): 3,
        DateTime.utc(2026, 5, 10): 2,
        DateTime.utc(2026, 5, 5): 4,
      };

      final weeks = StreakCalculator.weeklyTotals(counts, asOf: asOf, weeks: 3);
      expect(weeks, [0, 4, 5]);
    });
  });
}
