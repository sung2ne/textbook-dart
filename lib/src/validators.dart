
  static final RegExp _krIdRegex = RegExp(
    r'^\d{6}-[1-4]\d{6}$',
  );

  /// 주민등록번호 형식인지 검사합니다.
  ///
  /// 형식(XXXXXX-XXXXXXX)만 검사하며 실제 유효성은 검사하지 않습니다.
  static bool isKrId(String value) => _krIdRegex.hasMatch(value);
