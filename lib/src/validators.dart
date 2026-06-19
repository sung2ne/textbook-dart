
/// 다양한 유효성 검사 정적 메서드를 제공하는 클래스입니다.
class Validators {
  Validators._(); // 인스턴스 생성 방지

  static final RegExp _emailRegex = RegExp(
    r'^[a-zA-Z0-9._%+\-]+@[a-zA-Z0-9.\-]+\.[a-zA-Z]{2,}$',
  );

  static final RegExp _phoneKrRegex = RegExp(
    r'^0\d{1,2}[-\s]?\d{3,4}[-\s]?\d{4}$',
  );

  static final RegExp _urlRegex = RegExp(
    r'^https?://[^\s/$.?#].[^\s]*$',
    caseSensitive: false,
  );

  /// 이메일 형식인지 검사합니다.
  static bool isEmail(String value) => _emailRegex.hasMatch(value);

  /// 한국 전화번호 형식인지 검사합니다.
  static bool isPhone(String value) => _phoneKrRegex.hasMatch(value);

  /// URL 형식인지 검사합니다.
  static bool isUrl(String value) => _urlRegex.hasMatch(value);

  /// 값이 비어 있지 않은지 검사합니다.
  static bool isNotEmpty(String value) => value.trim().isNotEmpty;

  /// 최소 길이 조건을 만족하는지 검사합니다.
  static bool minLength(String value, int min) => value.length >= min;

  /// 최대 길이 조건을 만족하는지 검사합니다.
  static bool maxLength(String value, int max) => value.length <= max;

  /// 비밀번호 강도를 반환합니다.
  static PasswordStrength passwordStrength(String value) {
    if (value.length < 8) return PasswordStrength.weak;

    final hasUpper = value.contains(RegExp(r'[A-Z]'));
    final hasLower = value.contains(RegExp(r'[a-z]'));
    final hasDigit = value.contains(RegExp(r'\d'));
    final hasSpecial = value.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'));

    final score = [hasUpper, hasLower, hasDigit, hasSpecial]
        .where((e) => e)
        .length;

    if (score >= 4) return PasswordStrength.strong;
    if (score >= 2) return PasswordStrength.fair;
    return PasswordStrength.weak;
  }
}
