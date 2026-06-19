import 'package:dart_frog/dart_frog.dart';

import '../lib/src/database.dart';
import '../lib/src/middleware/cors_middleware.dart';
import '../lib/src/middleware/error_middleware.dart';
import '../lib/src/middleware/logging_middleware.dart';
import '../lib/src/repositories/todo_repository.dart';
import '../lib/src/repositories/user_repository.dart';

// 애플리케이션 수명 동안 단일 DB 인스턴스 유지
final _db = Database.open('todo.db');

Handler middleware(Handler handler) {
  return handler
      .use(errorHandler())
      .use(requestLogging())
      .use(cors())
      .use(provider<Database>((_) => _db))
      .use(provider<TodoRepository>(
        (context) => TodoRepository(context.read<Database>()),
      ))
      .use(provider<UserRepository>(
        (context) => UserRepository(context.read<Database>()),
      ));
}
