import 'package:args/command_runner.dart';

import 'commands/organize_command.dart';
import 'commands/rename_command.dart';
import 'commands/stats_command.dart';

/// CLI 애플리케이션의 진입점 역할을 하는 러너.
class FileOrganizerRunner {
  FileOrganizerRunner() {
    _runner = CommandRunner<void>(
      'file_organizer',
      '파일 정리 및 변환 CLI 도구.',
    )
      ..addCommand(OrganizeCommand())
      ..addCommand(StatsCommand())
      ..addCommand(RenameCommand());

    // 전역 옵션 추가
    _runner.argParser.addFlag(
      'verbose',
      abbr: 'v',
      negatable: false,
      help: '상세 출력을 활성화합니다.',
    );
  }

  late final CommandRunner<void> _runner;

  Future<void> run(List<String> arguments) async {
    await _runner.run(arguments);
  }
}
