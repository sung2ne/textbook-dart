import 'package:dart_frog/dart_frog.dart';

import '../lib/src/middleware/cors_middleware.dart';
import '../lib/src/middleware/error_middleware.dart';
import '../lib/src/middleware/logging_middleware.dart';

Handler middleware(Handler handler) {
  return handler
      .use(errorHandler())    // 가장 바깥: 에러 처리
      .use(requestLogging())  // 로깅
      .use(cors());           // CORS
}
