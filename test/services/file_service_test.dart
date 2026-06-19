import 'dart:io';

import 'package:mockito/mockito.dart';
import 'package:test/test.dart';
import 'package:file_organizer/src/models/file_info.dart';

import '../mocks/mocks.mocks.dart';

void main() {
  late MockFileService mockService;

  setUp(() {
    mockService = MockFileService();
  });

  group('MockFileService 기본 사용', () {
    test('collectFiles 스텁 설정', () async {
      // arrange: collectFiles가 반환할 값 지정
      final fakeFiles = [
        FileInfo(
          path: '/tmp/photo.jpg',
          name: 'photo.jpg',
          extension: '.jpg',
          sizeBytes: 1024,
          modifiedAt: DateTime(2024),
        ),
        FileInfo(
          path: '/tmp/doc.pdf',
          name: 'doc.pdf',
          extension: '.pdf',
          sizeBytes: 2048,
          modifiedAt: DateTime(2024),
        ),
      ];

      when(
        mockService.collectFiles(
          any,
          recursive: anyNamed('recursive'),
          extensions: anyNamed('extensions'),
        ),
      ).thenAnswer((_) async => fakeFiles);

      // act
      final result = await mockService.collectFiles(Directory('/tmp'));

      // assert
      expect(result, hasLength(2));
      expect(result.first.name, equals('photo.jpg'));
    });

    test('moveFile 호출 검증', () async {
      final source = File('/tmp/photo.jpg');
      when(mockService.moveFile(source, '/tmp/이미지'))
          .thenAnswer((_) async => '/tmp/이미지/photo.jpg');

      await mockService.moveFile(source, '/tmp/이미지');

      // moveFile이 정확히 한 번 호출됐는지 확인
      verify(mockService.moveFile(source, '/tmp/이미지')).called(1);
    });

    test('호출되지 않은 메서드 검증', () async {
      // 아무 메서드도 호출하지 않음
      verifyNever(mockService.moveFile(any, any));
    });
  });

  group('예외 처리', () {
    test('collectFiles 예외 발생 스텁', () async {
      when(mockService.collectFiles(any))
          .thenThrow(FileSystemException('권한 없음'));

      await expectLater(
        () => mockService.collectFiles(Directory('/protected')),
        throwsA(isA<FileSystemException>()),
      );
    });
  });
}
