
/// 파일 이름에 규칙 목록을 순서대로 적용합니다.
String applyRenameRules(
  String fileName,
  List<({String pattern, String replacement})> rules,
) {
  var result = fileName;
  for (final rule in rules) {
    final regex = RegExp(rule.pattern);
    result = result.replaceAll(regex, rule.replacement);
  }
  return result;
}
