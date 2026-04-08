import 'date_formatters.dart';

/// Calculated consistency and streak statistics for a user's activity history.
class StreakStats {
  const StreakStats({
    required this.currentStreak,
    required this.longestStreak,
    required this.activeDays,
    required this.totalActivity,
    required this.consistencyRate,
  });

  final int currentStreak;
  final int longestStreak;
  final int activeDays;
  final int totalActivity;

  /// Fraction of days in the inspected window with at least one activity (0.0..1.0).
  final double consistencyRate;
}

/// Pure helpers for computing coding streaks and heatmap intensity levels.
class StreakCalculator {
  StreakCalculator._();

  /// Computes current/longest streaks and consistency over [countsByDay].
  ///
  /// Keys are normalized to UTC calendar day keys (`YYYY-MM-DD`). Only positive
  /// counts count as active days.
  static StreakStats compute(
    Map<DateTime, int> countsByDay, {
    DateTime? asOf,
    int windowDays = 30,
  }) {
    final normalized = <String, int>{};
    countsByDay.forEach((date, count) {
      if (count <= 0) return;
      final key = DateFormatters.toIsoDayKey(date);
      normalized[key] = (normalized[key] ?? 0) + count;
    });

    final totalActivity = normalized.values.fold<int>(0, (sum, c) => sum + c);
    final activeDays = normalized.length;
    final referenceDay = DateFormatters.startOfUtcDay(asOf ?? DateTime.now());

    // Current streak allows starting from today or yesterday if today is empty.
    var cursor = referenceDay;
    if (!normalized.containsKey(DateFormatters.toIsoDayKey(cursor))) {
      cursor = cursor.subtract(const Duration(days: 1));
    }
    var currentStreak = 0;
    while (normalized.containsKey(DateFormatters.toIsoDayKey(cursor))) {
      currentStreak++;
      cursor = cursor.subtract(const Duration(days: 1));
    }

    // Longest streak across all sorted active calendar days.
    final sortedDays = normalized.keys
        .map(DateFormatters.parseIsoDayKey)
        .whereType<DateTime>()
        .toList()
      ..sort();

    var longestStreak = 0;
    var run = 0;
    DateTime? previous;
    for (final day in sortedDays) {
      if (previous != null && DateFormatters.daysBetweenUtc(previous, day) == 1) {
        run++;
      } else {
        run = 1;
      }
      if (run > longestStreak) longestStreak = run;
      previous = day;
    }

    var consistencyRate = 0.0;
    if (windowDays > 0) {
      var activeInWindow = 0;
      for (var i = 0; i < windowDays; i++) {
        final day = referenceDay.subtract(Duration(days: i));
        if (normalized.containsKey(DateFormatters.toIsoDayKey(day))) {
          activeInWindow++;
        }
      }
      consistencyRate = activeInWindow / windowDays;
    }

    return StreakStats(
      currentStreak: currentStreak,
      longestStreak: longestStreak,
      activeDays: activeDays,
      totalActivity: totalActivity,
      consistencyRate: consistencyRate,
    );
  }

  /// Maps an activity count to a discrete heatmap intensity bucket (`0..4`).
  static int heatmapLevel(int count, {int maxCount = 8}) {
    if (count <= 0) return 0;
    if (maxCount <= 1) return 4;
    final ratio = count / maxCount;
    if (ratio <= 0.25) return 1;
    if (ratio <= 0.5) return 2;
    if (ratio <= 0.75) return 3;
    return 4;
  }

  /// Aggregates activity counts into [weeks] trailing 7-day buckets (oldest first).
  static List<int> weeklyTotals(
    Map<DateTime, int> countsByDay, {
    DateTime? asOf,
    int weeks = 12,
  }) {
    if (weeks <= 0) return const [];
    final normalized = <String, int>{};
    countsByDay.forEach((date, count) {
      if (count <= 0) return;
      final key = DateFormatters.toIsoDayKey(date);
      normalized[key] = (normalized[key] ?? 0) + count;
    });

    final referenceDay = DateFormatters.startOfUtcDay(asOf ?? DateTime.now());
    final buckets = List<int>.filled(weeks, 0);
    for (var dayOffset = 0; dayOffset < weeks * 7; dayOffset++) {
      final day = referenceDay.subtract(Duration(days: dayOffset));
      final count = normalized[DateFormatters.toIsoDayKey(day)] ?? 0;
      final bucketFromEnd = dayOffset ~/ 7;
      buckets[weeks - 1 - bucketFromEnd] += count;
    }
    return buckets;
  }
}
