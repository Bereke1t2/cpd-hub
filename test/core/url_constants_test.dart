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
      expect(UrlConstants.problemLikeUrl('42'), endsWith('/problems/42/like'));
      expect(UrlConstants.problemDislikeUrl('42'), endsWith('/problems/42/dislike'));
      expect(UrlConstants.problemSolveUrl('42'), endsWith('/problems/42/solve'));
      expect(
        UrlConstants.contestLeaderboardUrl('codeforces-1932'),
        endsWith('/contests/codeforces-1932/leaderboard'),
      );
      expect(
        UrlConstants.userProfileUrl('bereket'),
        endsWith('/users/profile/bereket'),
      );
      expect(
        UrlConstants.userHeatmapUrl('bereket'),
        endsWith('/users/profile/bereket/analytics/heatmap'),
      );
      expect(
        UrlConstants.userRatingHistoryUrl('bereket'),
        endsWith('/users/profile/bereket/analytics/rating-history'),
      );
      expect(
        UrlConstants.userAttendanceUrl('bereket'),
        endsWith('/users/profile/bereket/attendance'),
      );
      expect(
        UrlConstants.userSubmissionsUrl('bereket'),
        endsWith('/users/profile/bereket/submissions'),
      );
    });
  });
}
