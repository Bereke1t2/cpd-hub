import 'package:flutter_test/flutter_test.dart';
import 'package:lab_portal/core/utils/validators.dart';

void main() {
  group('Validators', () {
    test('isValidEmail accepts standard emails and rejects invalid ones', () {
      expect(Validators.isValidEmail('user@example.com'), isTrue);
      expect(Validators.isValidEmail('first.last+tag@astu.edu.et'), isTrue);
      expect(Validators.isValidEmail('missing-at.com'), isFalse);
      expect(Validators.isValidEmail('bad@domain'), isFalse);
      expect(Validators.isValidEmail('   '), isFalse);
    });

    test('isValidUsername enforces length and character rules', () {
      expect(Validators.isValidUsername('bereket_01'), isTrue);
      expect(Validators.isValidUsername('cpd.user'), isTrue);
      expect(Validators.isValidUsername('ab'), isFalse);
      expect(Validators.isValidUsername('.leading'), isFalse);
      expect(Validators.isValidUsername('trailing.'), isFalse);
      expect(Validators.isValidUsername('two..dots'), isFalse);
      expect(Validators.isValidUsername('bad handle'), isFalse);
    });

    test('isValidHttpUrl allows only http and https URLs with host', () {
      expect(Validators.isValidHttpUrl('https://codeforces.com/problemset'), isTrue);
      expect(Validators.isValidHttpUrl('http://localhost:8000/api'), isTrue);
      expect(Validators.isValidHttpUrl('ftp://example.com'), isFalse);
      expect(Validators.isValidHttpUrl('/relative/path'), isFalse);
    });

    test('isValidContestId accepts kebab-case IDs', () {
      expect(Validators.isValidContestId('codeforces-1932'), isTrue);
      expect(Validators.isValidContestId('atcoder-abc-350'), isTrue);
      expect(Validators.isValidContestId('Bad_ID'), isFalse);
      expect(Validators.isValidContestId('-leading'), isFalse);
    });

    test('hasMinLength checks trimmed length', () {
      expect(Validators.hasMinLength('  abc  ', 3), isTrue);
      expect(Validators.hasMinLength('  ab  ', 3), isFalse);
    });

    test('passwordStrengthScore and labels reflect complexity', () {
      expect(Validators.passwordStrengthScore(''), 0);
      expect(Validators.passwordStrengthLabel('abc'), 'Weak');
      expect(Validators.passwordStrengthLabel('abcdefgh'), 'Weak');
      expect(Validators.passwordStrengthLabel('Abcdefgh'), 'Fair');
      expect(Validators.passwordStrengthLabel('Abcdefg1'), 'Strong');
      expect(Validators.passwordStrengthLabel('Abcdef1!'), 'Very strong');
    });

    test('form validators return user-friendly messages', () {
      expect(Validators.validateEmail(''), 'Email is required.');
      expect(Validators.validateEmail('bad'), isNotNull);
      expect(Validators.validateEmail('dev@cpd.org'), isNull);

      expect(Validators.validateUsername(''), 'Username is required.');
      expect(Validators.validateUsername('a'), isNotNull);
      expect(Validators.validateUsername('valid_user'), isNull);

      expect(Validators.validatePassword(''), 'Password is required.');
      expect(Validators.validatePassword('short'), isNotNull);
      expect(Validators.validatePassword('longenough'), isNull);

      expect(
        Validators.validateRequired('   ', fieldName: 'Handle'),
        'Handle is required.',
      );
      expect(Validators.validateRequired('ok', fieldName: 'Handle'), isNull);
    });
  });
}
