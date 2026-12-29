import 'package:flutter_test/flutter_test.dart';
import 'package:lab_portal/core/utils/retry_policy.dart';

void main() {
  group('RetryPolicy', () {
    test('isRetryableStatusCode flags transient HTTP statuses', () {
      expect(RetryPolicy.isRetryableStatusCode(408), isTrue);
      expect(RetryPolicy.isRetryableStatusCode(429), isTrue);
      expect(RetryPolicy.isRetryableStatusCode(500), isTrue);
      expect(RetryPolicy.isRetryableStatusCode(503), isTrue);
      expect(RetryPolicy.isRetryableStatusCode(400), isFalse);
      expect(RetryPolicy.isRetryableStatusCode(401), isFalse);
      expect(RetryPolicy.isRetryableStatusCode(404), isFalse);
      expect(RetryPolicy.isRetryableStatusCode(null), isFalse);
    });

    test('shouldRetry respects maxAttempts and error kind', () {
      const policy = RetryPolicy(maxAttempts: 3);
      expect(policy.shouldRetry(attempt: 1, statusCode: 503), isTrue);
      expect(policy.shouldRetry(attempt: 2, isNetworkError: true), isTrue);
      expect(policy.shouldRetry(attempt: 3, isNetworkError: true), isFalse);
      expect(policy.shouldRetry(attempt: 1, statusCode: 404), isFalse);
    });

    test('delayForAttempt applies capped exponential backoff', () {
      const policy = RetryPolicy(
        baseDelay: Duration(milliseconds: 200),
        maxDelay: Duration(milliseconds: 500),
        backoffFactor: 2.0,
      );
      expect(policy.delayForAttempt(1), const Duration(milliseconds: 200));
      expect(policy.delayForAttempt(2), const Duration(milliseconds: 400));
      expect(policy.delayForAttempt(3), const Duration(milliseconds: 500));
    });
  });
}
