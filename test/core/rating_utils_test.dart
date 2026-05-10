import 'package:flutter_test/flutter_test.dart';
import 'package:lab_portal/core/utils/rating_utils.dart';

void main() {
  group('RatingUtils', () {
    test('tierForRating classifies key Codeforces boundaries', () {
      expect(RatingUtils.tierForRating(0), RatingTier.unrated);
      expect(RatingUtils.tierForRating(800), RatingTier.newbie);
      expect(RatingUtils.tierForRating(1200), RatingTier.pupil);
      expect(RatingUtils.tierForRating(1400), RatingTier.specialist);
      expect(RatingUtils.tierForRating(1600), RatingTier.expert);
      expect(RatingUtils.tierForRating(1900), RatingTier.candidateMaster);
      expect(RatingUtils.tierForRating(2100), RatingTier.master);
      expect(RatingUtils.tierForRating(2300), RatingTier.internationalMaster);
      expect(RatingUtils.tierForRating(2400), RatingTier.grandmaster);
      expect(RatingUtils.tierForRating(2600), RatingTier.internationalGrandmaster);
      expect(RatingUtils.tierForRating(3200), RatingTier.legendaryGrandmaster);
    });

    test('formatDelta adds explicit sign for positive values', () {
      expect(RatingUtils.formatDelta(42), '+42');
      expect(RatingUtils.formatDelta(-15), '-15');
      expect(RatingUtils.formatDelta(0), '0');
    });

    test('progressToNextTier stays within 0.0 and 1.0', () {
      expect(RatingUtils.progressToNextTier(0), 0.0);
      expect(RatingUtils.progressToNextTier(1500), closeTo(0.5, 0.001));
      expect(RatingUtils.progressToNextTier(3500), 1.0);
    });

    test('summarize returns null for empty list and accurate stats otherwise', () {
      expect(RatingUtils.summarize(const []), isNull);
      final summary = RatingUtils.summarize([1200, 1350, 1300, 1450])!;
      expect(summary.count, 4);
      expect(summary.current, 1450);
      expect(summary.peak, 1450);
      expect(summary.lowest, 1200);
      expect(summary.average, closeTo(1325.0, 0.001));
      expect(summary.totalDelta, 250);
    });

    test('normalizeSeries maps ratings to 0..1 sparkline values', () {
      expect(RatingUtils.normalizeSeries(const []), isEmpty);
      expect(RatingUtils.normalizeSeries([1500]), [0.5]);
      expect(RatingUtils.normalizeSeries([1500, 1500]), [0.5, 0.5]);
      expect(RatingUtils.normalizeSeries([1000, 1500, 2000]), [0.0, 0.5, 1.0]);
    });
  });
}
