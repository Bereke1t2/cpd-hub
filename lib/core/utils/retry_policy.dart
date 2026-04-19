import 'dart:math' as math;

/// Exponential backoff and HTTP retry classification helpers.
class RetryPolicy {
  const RetryPolicy({
    this.maxAttempts = 3,
