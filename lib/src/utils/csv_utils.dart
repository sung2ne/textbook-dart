
/// CSV 한 줄을 필드 목록으로 파싱합니다.
///
/// RFC 4180 규격을 기본으로 지원합니다.
/// - 필드를 큰따옴표로 감쌀 수 있습니다.
/// - 큰따옴표 안의 쉼표는 구분자로 처리하지 않습니다.
/// - 큰따옴표를 이스케이프하려면 `""` 를 사용합니다.
List<String> parseCsvLine(String line) {
  final fields = <String>[];
  final buffer = StringBuffer();
  var inQuotes = false;

  for (var i = 0; i < line.length; i++) {
    final char = line[i];

    if (char == '"') {
      if (inQuotes && i + 1 < line.length && line[i + 1] == '"') {
        // 이스케이프된 따옴표 ("") → 따옴표 하나로 변환
        buffer.write('"');
        i++; // 다음 따옴표 건너뜀
      } else {
        inQuotes = !inQuotes;
      }
    } else if (char == ',' && !inQuotes) {
      fields.add(buffer.toString());
      buffer.clear();
    } else {
      buffer.write(char);
    }
  }

  fields.add(buffer.toString());
  return fields;
}

/// CSV 문자열 전체를 파싱합니다. 첫 줄은 헤더로 처리합니다.
///
/// 반환: 헤더 키를 키로 갖는 Map 목록.
List<Map<String, String>> parseCsv(String content) {
  final lines = content.split('\n').where((l) => l.trim().isNotEmpty).toList();

  if (lines.isEmpty) return [];

  final headers = parseCsvLine(lines.first);
  final result = <Map<String, String>>[];

  for (final line in lines.skip(1)) {
    final fields = parseCsvLine(line);
    final row = <String, String>{};
    for (var i = 0; i < headers.length; i++) {
      row[headers[i]] = i < fields.length ? fields[i] : '';
    }
    result.add(row);
  }

  return result;
}

/// CSV 파일에서 이름 변경 규칙을 읽습니다.
///
/// CSV 형식 (헤더 필수):
/// 
