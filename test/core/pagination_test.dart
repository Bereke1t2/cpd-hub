import 'package:flutter_test/flutter_test.dart';
import 'package:lab_portal/core/utils/pagination.dart';

void main() {
  group('Pagination', () {
    test('clampPage bounds invalid page numbers', () {
      expect(Pagination.clampPage(0, 25, 10), 1);
      expect(Pagination.clampPage(5, 25, 10), 3);
