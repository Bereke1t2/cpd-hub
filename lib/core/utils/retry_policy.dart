import 'dart:math' as math;

/// Exponential backoff and HTTP retry classification helpers.
class RetryPolicy {
  const RetryPolicy({
    this.maxAttempts = 3,
    this.baseDelay = const Duration(milliseconds: 300),
    this.maxDelay = const Duration(seconds: 5),
    this.backoffFactor = 2.0,
  });

  final int maxAttempts;
  final Duration baseDelay;
  final Duration maxDelay;
  final double backoffFactor;

  /// Returns `true` when [statusCode] represents a transient HTTP error.
  static bool isRetryableStatusCode(int? statusCode) {
    if (statusCode == null) return false;
    return statusCode == 408 ||
        statusCode == 429 ||
        statusCode == 500 ||
        statusCode == 502 ||
        statusCode == 503 ||
        statusCode == 504;
  }

  /// Returns `true` if another attempt should be scheduled after [attempt].
  bool shouldRetry({
    required int attempt,
    int? statusCode,
    bool isNetworkError = false,
  }) {
    if (attempt >= maxAttempts) return false;
    if (isNetworkError) return true;
    return isRetryableStatusCode(statusCode);
  }

  /// Computes the delay before the retry following 1-indexed [attempt].
  Duration delayForAttempt(int attempt) {
    if (attempt <= 1) return _clampDelay(baseDelay);
    final multiplier = math.pow(backoffFactor, attempt - 1).toDouble();
    final ms = (baseDelay.inMilliseconds * multiplier).round();
    return _clampDelay(Duration(milliseconds: ms));
  }

  Duration _clampDelay(Duration candidate) {
    if (candidate > maxDelay) return maxDelay;
    if (candidate.isNegative) return Duration.zero;
    return candidate;
  }
}
