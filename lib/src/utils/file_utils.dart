import 'dart:io';

import 'package:path/path.dart' as p;

import '../models/file_info.dart';

/// 디렉토리에서 파일 목록을 수집합니다.
///
/// [recursive]가 true이면 하위 디렉토리까지 탐색합니다.
/// [extensions]이 지정되면 해당 확장자 파일만 반환합니다.
Future<List<FileInfo>> collectFiles(
  Directory dir, {
  bool recursive = false,
  Set<String>? extensions,
}) async {
  final result = <FileInfo>[];

  await for (final entity in dir.list(recursive: recursive)) {
    if (entity is! File) continue;

    final ext = p.extension(entity.path).toLowerCase();

    if (extensions != null && !extensions.contains(ext)) continue;

    result.add(await FileInfo.fromFile(entity));
  }

  // 이름 기준 정렬
  result.sort((a, b) => a.name.compareTo(b.name));
  return result;
}

/// 확장자를 카테고리 이름으로 변환합니다.
String extensionToCategory(String ext) {
  const categories = {
    // 이미지
    '.jpg': '이미지',
    '.jpeg': '이미지',
    '.png': '이미지',
    '.gif': '이미지',
    '.webp': '이미지',
    '.svg': '이미지',
    // 동영상
    '.mp4': '동영상',
    '.mov': '동영상',
    '.avi': '동영상',
    '.mkv': '동영상',
    // 문서
    '.pdf': '문서',
    '.doc': '문서',
    '.docx': '문서',
    '.txt': '문서',
    '.md': '문서',
    // 코드
    '.dart': '코드',
    '.py': '코드',
    '.js': '코드',
    '.ts': '코드',
    '.java': '코드',
    // 압축
    '.zip': '압축',
    '.tar': '압축',
    '.gz': '압축',
    '.rar': '압축',
  };

  return categories[ext] ?? '기타';
}

/// 디렉토리를 재귀적으로 생성합니다. 이미 존재하면 무시합니다.
Future<Directory> ensureDirectory(String path) async {
  final dir = Directory(path);
  if (!dir.existsSync()) {
    await dir.create(recursive: true);
  }
  return dir;
}

/// 파일을 안전하게 이동합니다.
///
/// 대상 경로에 파일이 이미 존재하면 번호를 붙여 이름 충돌을 피합니다.
Future<String> moveFileSafely(File source, String destDir) async {
  await ensureDirectory(destDir);

  final fileName = p.basename(source.path);
  var destPath = p.join(destDir, fileName);

  // 이름 충돌 처리
  var counter = 1;
  while (File(destPath).existsSync()) {
    final nameWithoutExt = p.basenameWithoutExtension(fileName);
    final ext = p.extension(fileName);
    destPath = p.join(destDir, '${nameWithoutExt}_$counter$ext');
    counter++;
  }

  await source.rename(destPath);
  return destPath;
}
