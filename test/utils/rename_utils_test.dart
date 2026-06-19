import 'package:test/test.dart';
import 'package:file_organizer/src/utils/rename_utils.dart';

void main() {
  group('applyRenameRules', () {
    test('규칙 없으면 원본 반환', () {
      expect(applyRenameRules('photo.jpg', []), equals('photo.jpg'));
    });

    test('단일 규칙 적용', () {
      final rules = [(pattern: r'\s+', replacement: '_')];
      expect(
        applyRenameRules('my photo.jpg', rules),
        equals('my_photo.jpg'),
      );
    });

    test('여러 규칙 순서대로 적용', () {
      final rules = [
        (pattern: r'^IMG_', replacement: 'photo_'),
        (pattern: r'\.jpeg$', replacement: '.jpg'),
      ];
      expect(
        applyRenameRules('IMG_001.jpeg', rules),
        equals('photo_001.jpg'),
      );
    });

    test('일치하지 않으면 원본 유지', () {
      final rules = [(pattern: r'^VIDEO_', replacement: 'clip_')];
      expect(
        applyRenameRules('IMG_001.jpg', rules),
        equals('IMG_001.jpg'),
      );
    });

    test('캡처 그룹 활용', () {
      final rules = [
        (pattern: r'^(\d{4})(\d{2})(\d{2})_', replacement: r'$1-$2-$3_'),
      ];
      expect(
        applyRenameRules('20241231_photo.jpg', rules),
        equals('2024-12-31_photo.jpg'),
      );
    });

    test('전체 매치 replaceAll', () {
      final rules = [(pattern: ' ', replacement: '_')];
      expect(
        applyRenameRules('my old file.txt', rules),
        equals('my_old_file.txt'),
      );
    });
  });
}
