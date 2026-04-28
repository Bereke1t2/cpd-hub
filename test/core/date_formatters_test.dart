import 'package:flutter_test/flutter_test.dart';
import 'package:lab_portal/core/utils/date_formatters.dart';

void main() {
  group('DateFormatters', () {
    test('toIsoDayKey and parseIsoDayKey round-trip UTC dates', () {
      final date = DateTime.utc(2026, 4, 7, 18, 45);
      final key = DateFormatters.toIsoDayKey(date);
      expect(key, '2026-04-07');
      expect(DateFormatters.parseIsoDayKey(key), DateTime.utc(2026, 4, 7));
    });

    test('parseIsoDayKey rejects malformed and impossible dates', () {
      expect(DateFormatters.parseIsoDayKey('2026-02-30'), isNull);
      expect(DateFormatters.parseIsoDayKey('2026-13-01'), isNull);
      expect(DateFormatters.parseIsoDayKey('not-a-date'), isNull);
      expect(DateFormatters.parseIsoDayKey(''), isNull);
    });

    test('startOfUtcDay truncates time component', () {
      final date = DateTime.utc(2026, 5, 19, 23, 59, 59);
      expect(DateFormatters.startOfUtcDay(date), DateTime.utc(2026, 5, 19));
    });

    test('formatShortDate formats with and without year', () {
      final date = DateTime.utc(2026, 3, 15);
      expect(DateFormatters.formatShortDate(date), 'Mar 15');
      expect(
        DateFormatters.formatShortDate(date, includeYear: true),
        'Mar 15, 2026',
      );
    });

    test('formatRelativeTime handles past and future offsets', () {
      final now = DateTime.utc(2026, 5, 10, 12, 0, 0);
      expect(
        DateFormatters.formatRelativeTime(
          now.subtract(const Duration(seconds: 20)),
          now: now,
        ),
        'just now',
      );
      expect(
        DateFormatters.formatRelativeTime(
          now.subtract(const Duration(minutes: 5)),
          now: now,
        ),
        '5m ago',
      );
      expect(
        DateFormatters.formatRelativeTime(
          now.subtract(const Duration(hours: 3)),
          now: now,
        ),
        '3h ago',
      );
      expect(
        DateFormatters.formatRelativeTime(
          now.subtract(const Duration(days: 2)),
          now: now,
        ),
        '2d ago',
      );
      expect(
        DateFormatters.formatRelativeTime(
          now.subtract(const Duration(days: 14)),
          now: now,
        ),
        '2w ago',
      );
      expect(
        DateFormatters.formatRelativeTime(
          now.add(const Duration(hours: 2, minutes: 30)),
          now: now,
        ),
        'in 2h 30m',
      );
    });

    test('formatCompactDuration clamps negative values', () {
      expect(DateFormatters.formatCompactDuration(const Duration(seconds: -5)), '0s');
      expect(DateFormatters.formatCompactDuration(const Duration(days: 2, hours: 4)), '2d 4h');
      expect(DateFormatters.formatCompactDuration(const Duration(hours: 1, minutes: 30)), '1h 30m');
      expect(DateFormatters.formatCompactDuration(const Duration(minutes: 5, seconds: 12)), '5m 12s');
    });

    test('formatCountdown formats HH:MM:SS and multi-day clocks', () {
      expect(DateFormatters.formatCountdown(Duration.zero), '00:00:00');
      expect(
        DateFormatters.formatCountdown(
          const Duration(hours: 1, minutes: 5, seconds: 9),
        ),
        '01:05:09',
      );
      expect(
        DateFormatters.formatCountdown(
          const Duration(days: 3, hours: 2, minutes: 10, seconds: 4),
        ),
        '3d 02:10:04',
      );
    });

    test('daysBetweenUtc ignores intra-day timestamps', () {
      final a = DateTime.utc(2026, 3, 1, 23, 59);
      final b = DateTime.utc(2026, 3, 2, 0, 1);
      expect(DateFormatters.daysBetweenUtc(a, b), 1);
      expect(DateFormatters.daysBetweenUtc(b, a), -1);
    });
  });
}
