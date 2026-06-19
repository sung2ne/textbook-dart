
/// 유효성 검사 결과를 담는 불변 클래스입니다.
class ValidationResult {
  /// 검사 통과 여부입니다.
  final bool isValid;

  /// 검사 실패 시 오류 메시지 목록입니다.
  final List<String> errors;

  const ValidationResult._({
    required this.isValid,
    required this.errors,
  });

  /// 검사를 통과한 결과를 만듭니다.
  factory ValidationResult.valid() {
    return const ValidationResult._(isValid: true, errors: []);
  }

  /// 검사를 실패한 결과를 만듭니다.
  factory ValidationResult.invalid(List<String> errors) {
    return ValidationResult._(isValid: false, errors: List.unmodifiable(errors));
  }

  @override
  String toString() {
    if (isValid) return 'ValidationResult(valid)';
    return 'ValidationResult(invalid: ${errors.join(', ')})';
  }
}
