import 'package:flutter_test/flutter_test.dart';
import 'package:lab_portal/core/utils/validators.dart';

void main() {
  group('Validators', () {
    test('isValidEmail accepts standard emails and rejects invalid ones', () {
