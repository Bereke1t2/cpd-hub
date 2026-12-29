import 'package:flutter_test/flutter_test.dart';
import 'package:lab_portal/core/utils/pagination.dart';

void main() {
  group('Pagination', () {
    test('clampPage bounds invalid page numbers', () {
      expect(Pagination.clampPage(0, 25, 10), 1);
      expect(Pagination.clampPage(5, 25, 10), 3);
      expect(Pagination.clampPage(2, 25, 10), 2);
      expect(Pagination.clampPage(1, 0, 10), 1);
    });

    test('paginate slices items accurately and reports navigation flags', () {
      final items = List.generate(12, (i) => i + 1);
      final page1 = Pagination.paginate(items, page: 1, pageSize: 5);
      expect(page1.items, [1, 2, 3, 4, 5]);
      expect(page1.totalPages, 3);
      expect(page1.hasPreviousPage, isFalse);
      expect(page1.hasNextPage, isTrue);

      final page3 = Pagination.paginate(items, page: 3, pageSize: 5);
      expect(page3.items, [11, 12]);
      expect(page3.hasPreviousPage, isTrue);
      expect(page3.hasNextPage, isFalse);
    });

    test('paginate handles empty collections', () {
      final slice = Pagination.paginate<int>(const [], page: 2, pageSize: 10);
      expect(slice.items, isEmpty);
      expect(slice.page, 1);
      expect(slice.totalPages, 1);
      expect(slice.hasNextPage, isFalse);
      expect(slice.hasPreviousPage, isFalse);
    });

    test('hasMorePages compares loaded and total counts', () {
      expect(Pagination.hasMorePages(loadedCount: 10, totalCount: 20), isTrue);
      expect(Pagination.hasMorePages(loadedCount: 20, totalCount: 20), isFalse);
    });

    test('mergeUniqueById preserves order and skips duplicates', () {
      final existing = [
        {'id': 'a', 'v': 1},
        {'id': 'b', 'v': 2},
      ];
      final incoming = [
        {'id': 'b', 'v': 99},
        {'id': 'c', 'v': 3},
      ];
      final merged = Pagination.mergeUniqueById(
        existing,
        incoming,
        (item) => item['id'] as String,
      );
      expect(merged.map((e) => e['id']).toList(), ['a', 'b', 'c']);
      expect(merged[1]['v'], 2);
    });
  });
}
