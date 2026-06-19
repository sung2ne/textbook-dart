import 'package:dart_validator/dart_validator.dart';
import 'package:test/test.dart';

void main() {
  group('Validators.isEmail', () {
    test('유효한 이메일을 허용한다', () {
      expect(Validators.isEmail('user@example.com'), isTrue);
      expect(Validators.isEmail('user.name+tag@sub.domain.co.kr'), isTrue);
      expect(Validators.isEmail('user123@example.org'), isTrue);
    });

    test('유효하지 않은 이메일을 거부한다', () {
      expect(Validators.isEmail('not-an-email'), isFalse);
      expect(Validators.isEmail('@example.com'), isFalse);
      expect(Validators.isEmail('user@'), isFalse);
      expect(Validators.isEmail('user @example.com'), isFalse);
      expect(Validators.isEmail(''), isFalse);
    });
  });

  group('Validators.isPhone', () {
    test('유효한 한국 전화번호를 허용한다', () {
      expect(Validators.isPhone('010-1234-5678'), isTrue);
      expect(Validators.isPhone('01012345678'), isTrue);
      expect(Validators.isPhone('010 1234 5678'), isTrue);
      expect(Validators.isPhone('02-123-4567'), isTrue);
    });

    test('유효하지 않은 전화번호를 거부한다', () {
      expect(Validators.isPhone('123-456-7890'), isFalse);
      expect(Validators.isPhone('phone'), isFalse);
      expect(Validators.isPhone(''), isFalse);
    });
  });

  group('Validators.isUrl', () {
    test('유효한 URL을 허용한다', () {
      expect(Validators.isUrl('https://dart.dev'), isTrue);
      expect(Validators.isUrl('http://example.com/path?q=1'), isTrue);
      expect(Validators.isUrl('HTTPS://EXAMPLE.COM'), isTrue);
    });

    test('유효하지 않은 URL을 거부한다', () {
      expect(Validators.isUrl('ftp://example.com'), isFalse);
      expect(Validators.isUrl('not-a-url'), isFalse);
      expect(Validators.isUrl(''), isFalse);
    });
  });

  group('Validators.isNotEmpty', () {
    test('내용이 있으면 true를 반환한다', () {
      expect(Validators.isNotEmpty('hello'), isTrue);
      expect(Validators.isNotEmpty(' a '), isTrue);
    });

    test('빈 문자열과 공백만 있으면 false를 반환한다', () {
      expect(Validators.isNotEmpty(''), isFalse);
      expect(Validators.isNotEmpty('   '), isFalse);
      expect(Validators.isNotEmpty('\t\n'), isFalse);
    });
  });

  group('Validators.minLength / maxLength', () {
    test('minLength: 길이가 최솟값 이상이면 true', () {
      expect(Validators.minLength('hello', 5), isTrue);
      expect(Validators.minLength('hi', 5), isFalse);
    });

    test('maxLength: 길이가 최댓값 이하이면 true', () {
      expect(Validators.maxLength('hello', 10), isTrue);
      expect(Validators.maxLength('hello world', 5), isFalse);
    });
  });

  group('Validators.passwordStrength', () {
    test('8자 미만은 weak', () {
      expect(Validators.passwordStrength('Ab1!'), PasswordStrength.weak);
    });

    test('단일 문자 유형은 weak', () {
      expect(Validators.passwordStrength('alllower'), PasswordStrength.weak);
    });

    test('두 가지 이상 포함하면 fair 이상', () {
      final result = Validators.passwordStrength('password1');
      expect(result.index, greaterThanOrEqualTo(PasswordStrength.fair.index));
    });

    test('대소문자+숫자+특수문자 모두 포함하면 strong', () {
      expect(
        Validators.passwordStrength('Password1!'),
        PasswordStrength.strong,
      );
    });
  });
}
