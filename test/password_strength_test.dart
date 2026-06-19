import 'package:dart_validator/dart_validator.dart';
import 'package:test/test.dart';

void main() {
  group('PasswordStrength', () {
    test('label이 올바르게 반환된다', () {
      expect(PasswordStrength.weak.label, equals('약함'));
      expect(PasswordStrength.fair.label, equals('보통'));
      expect(PasswordStrength.strong.label, equals('강함'));
    });

    test('index 순서가 weak < fair < strong이다', () {
      expect(
        PasswordStrength.weak.index,
        lessThan(PasswordStrength.fair.index),
      );
      expect(
        PasswordStrength.fair.index,
        lessThan(PasswordStrength.strong.index),
      );
    });
  });
}
