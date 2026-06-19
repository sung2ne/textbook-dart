
/// 비밀번호 강도를 나타내는 열거형입니다.
enum PasswordStrength {
  /// 8자 미만이거나 단순한 패턴의 비밀번호입니다.
  weak,

  /// 기본 조건을 충족하지만 개선이 필요한 비밀번호입니다.
  fair,

  /// 영문 대소문자, 숫자, 특수문자를 포함한 강력한 비밀번호입니다.
  strong;

  /// 강도를 사람이 읽기 좋은 한국어로 반환합니다.
  String get label {
    switch (this) {
      case PasswordStrength.weak:
        return '약함';
      case PasswordStrength.fair:
        return '보통';
      case PasswordStrength.strong:
        return '강함';
    }
  }
}
