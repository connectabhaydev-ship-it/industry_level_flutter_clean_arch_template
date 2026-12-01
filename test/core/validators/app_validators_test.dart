import 'package:flutter_test/flutter_test.dart';
import 'package:industry_level_bloc_flutter_template/core/validators/validators.dart';

void main() {
  // No navigator in unit tests, so appL10n falls back to English.
  group('AppValidators', () {
    test('email', () {
      expect(AppValidators.email(''), 'Email is required');
      expect(AppValidators.email('not-an-email'), isNotNull);
      expect(AppValidators.email('a.b@mail.co.uk'), isNull);
      expect(AppValidators.email('  user@example.com  '), isNull);
    });

    test('password requires length, cases, digit and symbol', () {
      expect(AppValidators.password(''), 'Password is required');
      expect(AppValidators.password('password'), isNotNull);
      expect(AppValidators.password('Passw0rd!'), isNull);
    });

    test('confirmPassword must match', () {
      expect(AppValidators.confirmPassword('', 'Passw0rd!'), isNotNull);
      expect(
        AppValidators.confirmPassword('other', 'Passw0rd!'),
        'Passwords do not match',
      );
      expect(AppValidators.confirmPassword('Passw0rd!', 'Passw0rd!'), isNull);
    });

    test('newPassword cannot equal old one', () {
      expect(
        AppValidators.newPassword('Passw0rd!', oldPassword: 'Passw0rd!'),
        'New password cannot be the same as the old password',
      );
      expect(
        AppValidators.newPassword('N3wPass!', oldPassword: 'Passw0rd!'),
        isNull,
      );
    });

    test('name accepts unicode letters, hyphens and apostrophes', () {
      expect(AppValidators.name('José'), isNull);
      expect(AppValidators.name("Anne-Marie O'Neil"), isNull);
      expect(AppValidators.name('R2D2'), isNotNull);
    });

    test('mobile is 7 to 15 digits', () {
      expect(AppValidators.mobile('123456'), isNotNull);
      expect(AppValidators.mobile('9876543210'), isNull);
      expect(AppValidators.mobile('98765abc10'), isNotNull);
    });

    test('otp checks digits and length', () {
      expect(AppValidators.otp('12ab56'), 'OTP must contain digits only');
      expect(AppValidators.otp('1234'), 'OTP must be 6 digits long');
      expect(AppValidators.otp('123456'), isNull);
      expect(AppValidators.otp('1234', length: 4), isNull);
    });

    test('required', () {
      expect(AppValidators.required('   '), 'This field is required');
      expect(AppValidators.required('x'), isNull);
    });
  });
}
