import 'dart:io';

import '../models/file_info.dart';
import '../utils/file_utils.dart';
import 'file_service.dart';

/// 파일 정리 비즈니스 로직.
class OrganizeService {
  const OrganizeService(this._fileService);

  final FileService _fileService;

  /// 디렉토리를 정리하고 이동된 파일 목록을 반환합니다.
  Future<OrganizeResult> organize(
    Directory sourceDir,
    String destBasePath, {
    bool dryRun = false,
    bool recursive = false,
  }) async {
    final files = await _fileService.collectFiles(
      sourceDir,
      recursive: recursive,
    );

    final moves = <FileMoveResult>[];

    for (final fileInfo in files) {
      final category = extensionToCategory(fileInfo.extension);
      final targetDir = '$destBasePath/$category';

      if (!dryRun) {
        try {
          final movedPath = await _fileService.moveFile(
            File(fileInfo.path),
            targetDir,
          );
          moves.add(FileMoveResult(
            source: fileInfo,
            destPath: movedPath,
            success: true,
          ));
        } catch (e) {
          moves.add(FileMoveResult(
            source: fileInfo,
            destPath: targetDir,
            success: false,
            error: e.toString(),
          ));
        }
      } else {
        moves.add(FileMoveResult(
          source: fileInfo,
          destPath: '$targetDir/${fileInfo.name}',
          success: true,
          dryRun: true,
        ));
      }
    }

    return OrganizeResult(moves: moves, dryRun: dryRun);
  }
}

/// 파일 이동 결과.
class FileMoveResult {
  const FileMoveResult({
    required this.source,
    required this.destPath,
    required this.success,
    this.error,
    this.dryRun = false,
  });

  final FileInfo source;
  final String destPath;
  final bool success;
  final String? error;
  final bool dryRun;
}

/// 정리 작업 전체 결과.
class OrganizeResult {
  const OrganizeResult({required this.moves, required this.dryRun});

  final List<FileMoveResult> moves;
  final bool dryRun;

  int get successCount => moves.where((m) => m.success).length;
  int get failureCount => moves.where((m) => !m.success).length;
}
