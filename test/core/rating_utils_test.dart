import 'package:flutter_test/flutter_test.dart';
import 'package:lab_portal/core/utils/rating_utils.dart';

void main() {
  group('RatingUtils', () {
    test('tierForRating classifies key Codeforces boundaries', () {
      expect(RatingUtils.tierForRating(0), RatingTier.unrated);
      expect(RatingUtils.tierForRating(800), RatingTier.newbie);
