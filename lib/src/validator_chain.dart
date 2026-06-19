
class ValidatorChain {
  final String _value;

  /// 검사할 [value]로 체인을 시작합니다.
  ///
  /// [value] 파라미터는 다음 메이저 버전에서 [input]으로 변경됩니다.
  @Deprecated('Use ValidatorChain.fromInput instead. Will be removed in 1.0.0.')
  ValidatorChain(this._value);

  /// 검사할 [input]으로 체인을 시작합니다.
  ValidatorChain.fromInput(String input) : _value = input;
  // ... 나머지 메서드
}
