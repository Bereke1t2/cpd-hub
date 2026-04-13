/// Pure string formatting and normalization utilities.
class StringUtils {
  StringUtils._();

  /// Extracts up to [maxLetters] uppercase initials from a full name or handle.
  static String initials(String input, {int maxLetters = 2}) {
    final trimmed = input.trim();
    if (trimmed.isEmpty || maxLetters <= 0) return '';
    final parts = trimmed
        .split(RegExp(r'[\s._\-]+'))
        .where((part) => part.isNotEmpty)
        .toList();
    if (parts.isEmpty) return '';
    if (parts.length == 1) {
      final word = parts.first;
      return word.substring(0, word.length < maxLetters ? word.length : maxLetters).toUpperCase();
    }
    final buffer = StringBuffer();
    for (var i = 0; i < parts.length && buffer.length < maxLetters; i++) {
      buffer.write(parts[i][0].toUpperCase());
    }
    return buffer.toString();
  }

  /// Truncates [text] to [maxLength] characters, appending [ellipsis] when cut.
  static String truncate(String text, int maxLength, {String ellipsis = '...'}) {
    if (maxLength <= 0) return '';
    if (text.length <= maxLength) return text;
    if (maxLength <= ellipsis.length) return text.substring(0, maxLength);
    return '${text.substring(0, maxLength - ellipsis.length).trimRight()}$ellipsis';
  }

  /// Converts arbitrary text into a lowercase URL-safe slug.
  static String slugify(String input) {
    return input
        .trim()
        .toLowerCase()
        .replaceAll(RegExp(r'[^a-z0-9\s\-]'), '')
        .replaceAll(RegExp(r'[\s\-]+'), '-')
        .replaceAll(RegExp(r'^-+|-+$'), '');
  }

  /// Formats a singular or plural noun based on [count].
  static String pluralize(int count, String singular, {String? plural}) {
    final word = count == 1 ? singular : (plural ?? '${singular}s');
    return '$count $word';
  }

  /// Formats integers compactly (`950`, `1.2K`, `3.4M`).
  static String formatCompactCount(int value) {
    final abs = value.abs();
    final sign = value < 0 ? '-' : '';
    if (abs < 1000) return '$value';
    if (abs < 1000000) {
      final scaled = abs / 1000;
      return '$sign${_stripTrailingZero(scaled.toStringAsFixed(1))}K';
    }
    final scaled = abs / 1000000;
    return '$sign${_stripTrailingZero(scaled.toStringAsFixed(1))}M';
  }

  /// Collapses repeated whitespace and lowercases a search query.
  static String normalizeQuery(String query) {
    return query.trim().toLowerCase().replaceAll(RegExp(r'\s+'), ' ');
  }

  static String _stripTrailingZero(String formatted) {
    return formatted.endsWith('.0')
        ? formatted.substring(0, formatted.length - 2)
        : formatted;
  }
}
