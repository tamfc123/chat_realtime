import 'package:flutter_test/flutter_test.dart';
import 'package:chat_realtime/core/utils/validators.dart';

void main() {
  group('Validators', () {
    group('Email Validation', () {
      test('should return true for valid email', () {
        expect(Validators.isValidEmail('test@example.com'), true);
        expect(Validators.isValidEmail('user.name@domain.co.uk'), true);
        expect(Validators.isValidEmail('user+tag@example.com'), true);
      });

      test('should return false for invalid email', () {
        expect(Validators.isValidEmail(''), false);
        expect(Validators.isValidEmail('invalid'), false);
        expect(Validators.isValidEmail('invalid@'), false);
        expect(Validators.isValidEmail('@example.com'), false);
        expect(Validators.isValidEmail('test@.com'), false);
      });
    });

    group('Password Validation', () {
      test('should return true for valid password', () {
        expect(Validators.isValidPassword('abc123'), true);
        expect(Validators.isValidPassword('password1'), true);
        expect(Validators.isValidPassword('Test123'), true);
      });

      test('should return false for invalid password', () {
        expect(Validators.isValidPassword(''), false);
        expect(Validators.isValidPassword('12345'), false); // Too short
        expect(Validators.isValidPassword('abcdef'), false); // No number
        expect(Validators.isValidPassword('123456'), false); // No letter
      });

      test('should return correct error message', () {
        expect(Validators.getPasswordError(''), 'Password cannot be empty');
        expect(
          Validators.getPasswordError('abc'),
          'Password must be at least 6 characters',
        );
        expect(
          Validators.getPasswordError('abcdef'),
          'Password must contain at least one number',
        );
        expect(
          Validators.getPasswordError('123456'),
          'Password must contain at least one letter',
        );
        expect(Validators.getPasswordError('abc123'), null);
      });
    });

    group('Display Name Validation', () {
      test('should return true for valid display name', () {
        expect(Validators.isValidDisplayName('John'), true);
        expect(Validators.isValidDisplayName('John Doe'), true);
        expect(Validators.isValidDisplayName('User123'), true);
      });

      test('should return false for invalid display name', () {
        expect(Validators.isValidDisplayName(''), false);
        expect(Validators.isValidDisplayName('A'), false); // Too short
        expect(Validators.isValidDisplayName('A' * 51), false); // Too long
      });

      test('should return correct error message', () {
        expect(
          Validators.getDisplayNameError(''),
          'Display name cannot be empty',
        );
        expect(
          Validators.getDisplayNameError('A'),
          'Display name must be at least 2 characters',
        );
        expect(
          Validators.getDisplayNameError('A' * 51),
          'Display name must be less than 50 characters',
        );
        expect(Validators.getDisplayNameError('John Doe'), null);
      });
    });
  });
}
