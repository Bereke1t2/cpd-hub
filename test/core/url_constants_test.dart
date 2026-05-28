import 'package:flutter_test/flutter_test.dart';
import 'package:lab_portal/core/url_constants.dart';

void main() {
  group('UrlConstants', () {
    test('static endpoints have no trailing slashes', () {
      final urls = [
        UrlConstants.loginUrl,
        UrlConstants.signupUrl,
        UrlConstants.getProblemsUrl,
        UrlConstants.getDailyProblemUrl,
        UrlConstants.getContestsUrl,
        UrlConstants.getUsersUrl,
        UrlConstants.getActivityUrl,
        UrlConstants.getInfoUrl,
      ];

      for (final url in urls) {
        expect(url.endsWith('/'), isFalse, reason: 'Unexpected trailing slash on $url');
        expect(Uri.tryParse(url)?.hasAbsolutePath, isTrue);
      }
    });

    test('parameterized endpoints interpolate IDs and usernames cleanly', () {
