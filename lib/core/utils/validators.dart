/// Input validation helpers for authentication, profiles, and contest forms.
class Validators {
  Validators._();

  static final RegExp _emailPattern = RegExp(
    r'^[A-Za-z0-9._%+\-]+@[A-Za-z0-9.\-]+\.[A-Za-z]{2,}$',
  );

  static final RegExp _usernamePattern = RegExp(r'^[A-Za-z0-9_.\-]{3,32}$');
  static final RegExp _contestIdPattern = RegExp(r'^[a-z0-9]+(?:-[a-z0-9]+)*$');

  /// Returns `true` when [value] is a syntactically valid email address.
  static bool isValidEmail(String value) {
    final trimmed = value.trim();
    return trimmed.isNotEmpty && _emailPattern.hasMatch(trimmed);
  }

  /// Returns `true` when [value] is a valid CPD Hub handle (3-32 chars).
  static bool isValidUsername(String value) {
    final trimmed = value.trim();
    if (!_usernamePattern.hasMatch(trimmed)) return false;
    if (trimmed.startsWith('.') || trimmed.endsWith('.')) return false;
    return !trimmed.contains('..');
  }

  /// Returns `true` when [value] is an HTTP or HTTPS URL with a host.
  static bool isValidHttpUrl(String value) {
    final uri = Uri.tryParse(value.trim());
    if (uri == null || !uri.hasScheme || uri.host.isEmpty) return false;
    return uri.scheme == 'http' || uri.scheme == 'https';
  }

  /// Returns `true` when [value] matches a kebab-case contest identifier.
  static bool isValidContestId(String value) {
    return _contestIdPattern.hasMatch(value.trim());
  }

  /// Returns `true` when [value] has at least [minLength] non-whitespace characters.
  static bool hasMinLength(String value, int minLength) {
    return value.trim().length >= minLength;
  }

  /// Evaluates password strength on a 0..4 scale.
  ///
  /// Criteria: length >= 8, mixed case, digit, and special character.
  static int passwordStrengthScore(String password) {
    if (password.isEmpty) return 0;
    var score = 0;
    if (password.length >= 8) score++;
    if (RegExp(r'[a-z]').hasMatch(password) && RegExp(r'[A-Z]').hasMatch(password)) {
      score++;
    }
    if (RegExp(r'\d').hasMatch(password)) score++;
    if (RegExp(r'[^A-Za-z0-9]').hasMatch(password)) score++;
    return score;
  }

  /// Returns a human-readable strength label for a password score.
  static String passwordStrengthLabel(String password) {
    final score = passwordStrengthScore(password);
    switch (score) {
      case 0:
      case 1:
        return 'Weak';
      case 2:
        return 'Fair';
      case 3:
        return 'Strong';
      default:
        return 'Very strong';
    }
  }

  /// Validates an email field and returns an error message or `null`.
  static String? validateEmail(String? value) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) return 'Email is required.';
    if (!isValidEmail(text)) return 'Enter a valid email address.';
    return null;
  }

  /// Validates a username field and returns an error message or `null`.
  static String? validateUsername(String? value) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) return 'Username is required.';
    if (text.length < 3) return 'Username must be at least 3 characters.';
    if (text.length > 32) return 'Username must be 32 characters or fewer.';
    if (!isValidUsername(text)) {
      return 'Use letters, numbers, underscores, hyphens, or single dots.';
    }
    return null;
  }

  /// Validates a password field and returns an error message or `null`.
  static String? validatePassword(String? value, {int minLength = 8}) {
    final text = value ?? '';
    if (text.isEmpty) return 'Password is required.';
    if (text.length < minLength) {
      return 'Password must be at least $minLength characters.';
    }
    return null;
  }

  /// Validates that a required text field is not empty after trimming.
  static String? validateRequired(String? value, {String fieldName = 'Field'}) {
    if (value == null || value.trim().isEmpty) {
      return '$fieldName is required.';
    }
    return null;
  }
}
