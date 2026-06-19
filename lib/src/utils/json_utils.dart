import 'dart:convert';
import 'dart:io';

import '../models/rename_rule.dart';

/// JSON 파일에서 이름 변경 규칙 목록을 읽습니다.
Future<List<RenameRule>> loadRulesFromJson(String filePath) async {
  final file = File(filePath);
  if (!file.existsSync()) {
    throw FileSystemException('파일을 찾을 수 없습니다', filePath);
  }

  final content = await file.readAsString();
  final dynamic raw = jsonDecode(content);

  if (raw is! List) {
    throw FormatException('최상위 요소는 배열이어야 합니다: $filePath');
  }

  return raw
      .cast<Map<String, dynamic>>()
      .map(RenameRule.fromJson)
      .toList();
}

/// 이름 변경 규칙 목록을 JSON 파일로 저장합니다.
Future<void> saveRulesToJson(List<RenameRule> rules, String filePath) async {
  const encoder = JsonEncoder.withIndent('  ');
  final content = encoder.convert(rules.map((r) => r.toJson()).toList());
  await File(filePath).writeAsString(content);
}

/// JSON 규칙 파일의 예제를 생성합니다.
Future<void> createSampleRulesFile(String filePath) async {
  final sample = [
    RenameRule(
      pattern: r'^IMG_(\d+)',
      replacement: 'photo_\$1',
      description: 'iPhone 사진 파일명 변환',
    ),
    RenameRule(
      pattern: r'\s+',
      replacement: '_',
      description: '공백을 언더스코어로 변환',
    ),
  ];

  await saveRulesToJson(sample, filePath);
  print('예제 규칙 파일 생성: $filePath');
}
