import 'package:dart_validator/dart_validator.dart';
import 'package:test/test.dart';

void main() {
  group('ValidatorChain', () {
    test('모든 검사를 통과하면 isValid가 true', () {
      final result = ValidatorChain('user@example.com')
          .isNotEmpty()
          .isEmail()
          .maxLength(100)
          .validate();

      expect(result.isValid, isTrue);
      expect(result.errors, isEmpty);
    });

    test('검사 실패 시 오류 메시지가 누적된다', () {
      final result = ValidatorChain('')
          .isNotEmpty()
          .isEmail()
          .validate();

      expect(result.isValid, isFalse);
      expect(result.errors.length, equals(2));
    });

    test('커스텀 오류 메시지를 사용할 수 있다', () {
      final result = ValidatorChain('invalid')
          .isEmail(message: '이메일을 올바르게 입력하세요.')
          .validate();

      expect(result.errors.first, equals('이메일을 올바르게 입력하세요.'));
    });

    test('비밀번호 강도 검사가 동작한다', () {
      final weakResult = ValidatorChain('weak')
          .hasPasswordStrength(PasswordStrength.strong)
          .validate();

      expect(weakResult.isValid, isFalse);

      final strongResult = ValidatorChain('Str0ng!pw')
          .hasPasswordStrength(PasswordStrength.strong)
          .validate();

      expect(strongResult.isValid, isTrue);
    });

    test('URL 검사가 동작한다', () {
      final result = ValidatorChain('https://dart.dev')
          .isUrl()
          .validate();

      expect(result.isValid, isTrue);
    });

    test('전화번호 검사가 동작한다', () {
      final result = ValidatorChain('010-1234-5678')
          .isPhone()
          .validate();

      expect(result.isValid, isTrue);
    });
  });
}
