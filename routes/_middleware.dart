import 'package:dart_frog/dart_frog.dart';

import '../lib/src/config.dart';
import '../lib/src/database.dart';
import '../lib/src/middleware/cors_middleware.dart';
import '../lib/src/middleware/error_middleware.dart';
import '../lib/src/middleware/logging_middleware.dart';
import '../lib/src/repositories/todo_repository.dart';
import '../lib/src/repositories/user_repository.dart';
import '../lib/src/services/auth_service.dart';

final _config = AppConfig.fromEnvironment();
final _db = Database.open(_config.dbPath);

Handler middleware(Handler handler) {
  return handler
      .use(errorHandler())
      .use(requestLogging())
      .use(cors())
      .use(provider<AppConfig>((_) => _config))
      .use(provider<Database>((_) => _db))
      .use(provider<UserRepository>(
        (context) => UserRepository(context.read<Database>()),
      ))
      .use(provider<TodoRepository>(
        (context) => TodoRepository(context.read<Database>()),
      ))
      .use(provider<AuthService>(
        (context) => AuthService(
          userRepository: context.read<UserRepository>(),
          jwtSecret: context.read<AppConfig>().jwtSecret,
        ),
      ));
}
