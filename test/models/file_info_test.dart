import 'package:test/test.dart';
import 'package:file_organizer/src/models/file_info.dart';

void main() {
  // 테스트용 FileInfo 팩토리
  FileInfo makeFileInfo({
    String path = '/tmp/test.txt',
    String name = 'test.txt',
    String extension = '.txt',
    int sizeBytes = 0,
  }) {
    return FileInfo(
      path: path,
      name: name,
      extension: extension,
      sizeBytes: sizeBytes,
      modifiedAt: DateTime(2024, 1, 1),
    );
  }

  group('humanReadableSize', () {
    test('0 바이트', () {
      final info = makeFileInfo(sizeBytes: 0);
      expect(info.humanReadableSize, equals('0 B'));
    });

    test('1023 바이트는 B 단위', () {
      final info = makeFileInfo(sizeBytes: 1023);
      expect(info.humanReadableSize, equals('1023 B'));
    });

    test('1024 바이트는 1.0 KB', () {
      final info = makeFileInfo(sizeBytes: 1024);
      expect(info.humanReadableSize, equals('1.0 KB'));
    });

    test('1.5 KB', () {
      final info = makeFileInfo(sizeBytes: 1536);
      expect(info.humanReadableSize, equals('1.5 KB'));
    });

    test('정확히 1 MB', () {
      final info = makeFileInfo(sizeBytes: 1024 * 1024);
      expect(info.humanReadableSize, equals('1.0 MB'));
    });

    test('1 GB', () {
      final info = makeFileInfo(sizeBytes: 1024 * 1024 * 1024);
      expect(info.humanReadableSize, equals('1.0 GB'));
    });
  });

  group('toString', () {
    test('이름과 크기 포함', () {
      final info = makeFileInfo(name: 'hello.txt', sizeBytes: 512);
      expect(info.toString(), equals('FileInfo(hello.txt, 512 B)'));
    });
  });
}
