import 'package:dart_validator/dart_validator.dart';
import 'package:test/test.dart';

void main() {
  group('ValidationResult', () {
    test('valid() 결과는 isValid가 true이고 errors가 비어 있다', () {
      final result = ValidationResult.valid();
      expect(result.isValid, isTrue);
      expect(result.errors, isEmpty);
    });

    test('invalid() 결과는 isValid가 false이고 errors를 가진다', () {
      final result = ValidationResult.invalid(['오류1', '오류2']);
      expect(result.isValid, isFalse);
      expect(result.errors, equals(['오류1', '오류2']));
    });

    test('errors 목록은 불변이다', () {
      final result = ValidationResult.invalid(['오류']);
      expect(() => result.errors.add('추가'), throwsUnsupportedError);
    });

    test('toString이 올바르게 동작한다', () {
      expect(ValidationResult.valid().toString(), contains('valid'));
      expect(
        ValidationResult.invalid(['e']).toString(),
        contains('invalid'),
      );
    });
  });
}
