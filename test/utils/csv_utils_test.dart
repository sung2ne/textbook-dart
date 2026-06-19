import 'package:test/test.dart';
import 'package:file_organizer/src/utils/csv_utils.dart';

void main() {
  group('parseCsvLine', () {
    test('단순 CSV 파싱', () {
      final fields = parseCsvLine('a,b,c');
      expect(fields, equals(['a', 'b', 'c']));
    });

    test('빈 필드 포함', () {
      final fields = parseCsvLine('a,,c');
      expect(fields, equals(['a', '', 'c']));
    });

    test('큰따옴표 필드', () {
      final fields = parseCsvLine('"hello, world",b');
      expect(fields, equals(['hello, world', 'b']));
    });

    test('따옴표 이스케이프 ("" → ")', () {
      final fields = parseCsvLine('"say ""hello""",b');
      expect(fields, equals(['say "hello"', 'b']));
    });
  });

  group('parseCsv', () {
    test('헤더 포함 CSV 파싱', () {
      const csv = 'name,age\nAlice,30\nBob,25';
      final rows = parseCsv(csv);

      expect(rows, hasLength(2));
      expect(rows[0], equals({'name': 'Alice', 'age': '30'}));
      expect(rows[1], equals({'name': 'Bob', 'age': '25'}));
    });

    test('빈 문자열 처리', () {
      final rows = parseCsv('');
      expect(rows, isEmpty);
    });
  });
}
