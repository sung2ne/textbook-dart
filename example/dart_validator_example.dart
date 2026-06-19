
import 'package:dart_validator/dart_validator.dart';

void main() {
  print('=== dart_validator 예제 ===\n');

  // 정적 메서드 사용
  print('-- 이메일 검사 --');
  final emails = ['user@example.com', 'invalid-email', ''];
  for (final email in emails) {
    final result = Validators.isEmail(email);
    print('  "$email" → ${result ? "유효" : "유효하지 않음"}');
  }

  print('\n-- 비밀번호 강도 --');
  final passwords = ['weak', 'Password1', 'Str0ng!pw'];
  for (final pw in passwords) {
    final strength = Validators.passwordStrength(pw);
    print('  "$pw" → ${strength.label}');
  }

  print('\n-- 체인 검사 --');
  final formData = {
    'email': 'user@example.com',
    'phone': '010-1234-5678',
    'password': 'Weak',
  };

  final emailResult = ValidatorChain(formData['email']!)
      .isNotEmpty()
      .isEmail()
      .maxLength(100)
      .validate();

  final phoneResult = ValidatorChain(formData['phone']!)
      .isNotEmpty()
      .isPhone()
      .validate();

  final passwordResult = ValidatorChain(formData['password']!)
      .isNotEmpty()
      .minLength(8)
      .hasPasswordStrength(PasswordStrength.fair)
      .validate();

  print('  이메일: ${emailResult.isValid ? "통과" : emailResult.errors.join(", ")}');
  print('  전화번호: ${phoneResult.isValid ? "통과" : phoneResult.errors.join(", ")}');
  print('  비밀번호: ${passwordResult.isValid ? "통과" : passwordResult.errors.join(", ")}');
}
