/// Competitive programming rating tiers and analytics helpers.
enum RatingTier {
  unrated('Unrated', 0),
  newbie('Newbie', 1),
  pupil('Pupil', 1200),
  specialist('Specialist', 1400),
  expert('Expert', 1600),
  candidateMaster('Candidate Master', 1900),
  master('Master', 2100),
  internationalMaster('International Master', 2300),
  grandmaster('Grandmaster', 2400),
  internationalGrandmaster('International Grandmaster', 2600),
  legendaryGrandmaster('Legendary Grandmaster', 3000);

  const RatingTier(this.label, this.minRating);

  final String label;
  final int minRating;
}

/// Summary statistics over a series of contest ratings.
class RatingSummary {
  const RatingSummary({
    required this.count,
    required this.current,
    required this.peak,
    required this.lowest,
    required this.average,
    required this.totalDelta,
  });

  final int count;
  final int current;
  final int peak;
  final int lowest;
  final double average;
  final int totalDelta;
}

/// Helper methods for interpreting and formatting contest ratings.
class RatingUtils {
  RatingUtils._();

  /// Returns the competitive programming tier for [rating].
  static RatingTier tierForRating(int rating) {
    if (rating <= 0) return RatingTier.unrated;
    if (rating < 1200) return RatingTier.newbie;
    if (rating < 1400) return RatingTier.pupil;
    if (rating < 1600) return RatingTier.specialist;
    if (rating < 1900) return RatingTier.expert;
    if (rating < 2100) return RatingTier.candidateMaster;
    if (rating < 2300) return RatingTier.master;
    if (rating < 2400) return RatingTier.internationalMaster;
    if (rating < 2600) return RatingTier.grandmaster;
    if (rating < 3000) return RatingTier.internationalGrandmaster;
    return RatingTier.legendaryGrandmaster;
  }

  /// Formats a rating change with an explicit sign (`+42`, `-15`, `0`).
  static String formatDelta(int delta) {
    if (delta > 0) return '+$delta';
    return delta.toString();
  }

  /// Computes progress (0.0..1.0) toward the next rating tier boundary.
  static double progressToNextTier(int rating) {
    final tier = tierForRating(rating);
    if (tier == RatingTier.unrated) return 0.0;
    if (tier == RatingTier.legendaryGrandmaster) return 1.0;

    final values = RatingTier.values;
    final nextTier = values[tier.index + 1];
    final span = nextTier.minRating - tier.minRating;
    if (span <= 0) return 1.0;
    final progress = (rating - tier.minRating) / span;
    return progress.clamp(0.0, 1.0);
  }

  /// Computes aggregate statistics across an ordered list of ratings.
  static RatingSummary? summarize(List<int> ratings) {
    if (ratings.isEmpty) return null;
    var peak = ratings.first;
    var lowest = ratings.first;
    var sum = 0;
    for (final value in ratings) {
      if (value > peak) peak = value;
      if (value < lowest) lowest = value;
      sum += value;
    }
    return RatingSummary(
      count: ratings.length,
      current: ratings.last,
      peak: peak,
      lowest: lowest,
      average: sum / ratings.length,
      totalDelta: ratings.last - ratings.first,
    );
  }

  /// Normalizes rating points into `0.0..1.0` coordinates for sparklines.
  static List<double> normalizeSeries(List<int> ratings) {
    if (ratings.isEmpty) return const [];
    if (ratings.length == 1) return const [0.5];
    var minVal = ratings.first;
    var maxVal = ratings.first;
    for (final value in ratings) {
      if (value < minVal) minVal = value;
      if (value > maxVal) maxVal = value;
    }
    final range = maxVal - minVal;
    if (range == 0) {
      return List<double>.filled(ratings.length, 0.5, growable: false);
    }
    return ratings
        .map((value) => (value - minVal) / range)
        .toList(growable: false);
  }
}
