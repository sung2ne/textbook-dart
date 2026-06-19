
/// 잘못된 사용법에 대한 예외.
class UsageException implements Exception {
  const UsageException(this.message, this.usage);

  final String message;
  final String usage;

  @override
  String toString() => 'UsageException: $message';
}
