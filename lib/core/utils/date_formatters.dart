/// Pure date, duration, and contest countdown formatting helpers.
class DateFormatters {
  DateFormatters._();

  static const List<String> _monthNames = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ];

  /// Returns a UTC date truncated to midnight (00:00:00).
  static DateTime startOfUtcDay(DateTime date) {
    final utc = date.toUtc();
    return DateTime.utc(utc.year, utc.month, utc.day);
  }

  /// Returns an ISO-8601 calendar day key (`YYYY-MM-DD`) in UTC.
  static String toIsoDayKey(DateTime date) {
    final utc = date.toUtc();
    final year = utc.year.toString().padLeft(4, '0');
    final month = utc.month.toString().padLeft(2, '0');
    final day = utc.day.toString().padLeft(2, '0');
    return '$year-$month-$day';
  }

  /// Parses an ISO day key (`YYYY-MM-DD`) into a UTC [DateTime], or `null` if invalid.
  static DateTime? parseIsoDayKey(String raw) {
    final match = RegExp(r'^(\d{4})-(\d{2})-(\d{2})$').firstMatch(raw.trim());
    if (match == null) return null;
    final year = int.tryParse(match.group(1)!);
    final month = int.tryParse(match.group(2)!);
    final day = int.tryParse(match.group(3)!);
    if (year == null || month == null || day == null) return null;
    if (month < 1 || month > 12 || day < 1 || day > 31) return null;
    final parsed = DateTime.utc(year, month, day);
    if (parsed.year != year || parsed.month != month || parsed.day != day) {
      return null;
    }
    return parsed;
  }

  /// Formats a date as `Mar 15` (or `Mar 15, 2026` when [includeYear] is true).
  static String formatShortDate(DateTime date, {bool includeYear = false}) {
    final utc = date.toUtc();
    final month = _monthNames[utc.month - 1];
    return includeYear ? '$month ${utc.day}, ${utc.year}' : '$month ${utc.day}';
  }

  /// Formats a relative timestamp like `just now`, `5m ago`, `3h ago`, or `2d ago`.
  static String formatRelativeTime(DateTime target, {DateTime? now}) {
    final reference = (now ?? DateTime.now()).toUtc();
    final utcTarget = target.toUtc();
    final diff = reference.difference(utcTarget);

    if (diff.isNegative) {
      return 'in ${formatCompactDuration(diff.abs())}';
    }
    if (diff.inSeconds < 45) return 'just now';
    if (diff.inMinutes < 60) return '${diff.inMinutes}m ago';
    if (diff.inHours < 24) return '${diff.inHours}h ago';
    if (diff.inDays < 7) return '${diff.inDays}d ago';
    if (diff.inDays < 30) return '${diff.inDays ~/ 7}w ago';
    if (diff.inDays < 365) return '${diff.inDays ~/ 30}mo ago';
    return '${diff.inDays ~/ 365}y ago';
  }

  /// Formats a duration concisely (e.g. `2d 4h`, `1h 30m`, `45s`).
  static String formatCompactDuration(Duration duration) {
    final safe = duration.isNegative ? Duration.zero : duration;
    final days = safe.inDays;
    final hours = safe.inHours.remainder(24);
    final minutes = safe.inMinutes.remainder(60);
    final seconds = safe.inSeconds.remainder(60);

    if (days > 0) {
      return hours > 0 ? '${days}d ${hours}h' : '${days}d';
    }
    if (hours > 0) {
      return minutes > 0 ? '${hours}h ${minutes}m' : '${hours}h';
    }
    if (minutes > 0) {
      return seconds > 0 ? '${minutes}m ${seconds}s' : '${minutes}m';
    }
    return '${seconds}s';
  }

  /// Formats a contest countdown clock (`HH:MM:SS` or `Dd HH:MM:SS`).
  static String formatCountdown(Duration remaining) {
    if (remaining <= Duration.zero) return '00:00:00';
    final days = remaining.inDays;
    final hours = remaining.inHours.remainder(24).toString().padLeft(2, '0');
    final minutes = remaining.inMinutes.remainder(60).toString().padLeft(2, '0');
    final seconds = remaining.inSeconds.remainder(60).toString().padLeft(2, '0');
    return days > 0 ? '${days}d $hours:$minutes:$seconds' : '$hours:$minutes:$seconds';
  }

  /// Returns whole UTC calendar days between [from] and [to] (`to - from`).
  static int daysBetweenUtc(DateTime from, DateTime to) {
    final start = startOfUtcDay(from);
    final end = startOfUtcDay(to);
    return end.difference(start).inDays;
  }
}
