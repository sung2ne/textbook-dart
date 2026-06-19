import 'dart:io';

class Config {
  static String get jwtSecret =>
      Platform.environment['JWT_SECRET'] ?? 'dev-secret-change-in-production';

  static String get dbPath =>
      Platform.environment['DB_PATH'] ?? 'todos.db';

  static int get port =>
      int.tryParse(Platform.environment['PORT'] ?? '8080') ?? 8080;
}
