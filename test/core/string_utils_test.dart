import 'package:flutter_test/flutter_test.dart';
import 'package:lab_portal/core/utils/string_utils.dart';

void main() {
  group('StringUtils', () {
    test('initials handles multi-word, single-word, and empty inputs', () {
      expect(StringUtils.initials('Bereket Aschalew'), 'BA');
      expect(StringUtils.initials('bereket_aschalew'), 'BA');
      expect(StringUtils.initials('cpd'), 'CP');
      expect(StringUtils.initials('   '), '');
    });

    test('truncate cuts text cleanly with ellipsis', () {
      expect(StringUtils.truncate('short', 10), 'short');
      expect(StringUtils.truncate('competitive programming', 14), 'competitive...');
      expect(StringUtils.truncate('hello', 2), 'he');
      expect(StringUtils.truncate('hello', 0), '');
    });

    test('slugify converts titles into URL-safe slugs', () {
      expect(StringUtils.slugify('Binary Search & Sorting!'), 'binary-search-sorting');
      expect(StringUtils.slugify('  DP --- Intro  '), 'dp-intro');
    });

    test('pluralize handles singular, default plural, and custom plural', () {
      expect(StringUtils.pluralize(1, 'problem'), '1 problem');
      expect(StringUtils.pluralize(5, 'problem'), '5 problems');
      expect(StringUtils.pluralize(2, 'entry', plural: 'entries'), '2 entries');
    });

    test('formatCompactCount formats thousands and millions cleanly', () {
      expect(StringUtils.formatCompactCount(42), '42');
      expect(StringUtils.formatCompactCount(1000), '1K');
      expect(StringUtils.formatCompactCount(1250), '1.3K');
      expect(StringUtils.formatCompactCount(2000000), '2M');
      expect(StringUtils.formatCompactCount(-1500), '-1.5K');
    });

    test('normalizeQuery trims, lowercases, and collapses spaces', () {
      expect(StringUtils.normalizeQuery('  Graph   Theory\tBFS  '), 'graph theory bfs');
    });
  });
}
