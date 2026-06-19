import 'package:dart_frog/dart_frog.dart';

import '../../lib/src/exceptions.dart';
import '../../lib/src/services/auth_service.dart';

Handler middleware(Handler handler) {
  return handler.use(_jwtAuthMiddleware());
}

Middleware _jwtAuthMiddleware() {
  return (Handler handler) {
    return (RequestContext context) async {
      final authHeader = context.request.headers['Authorization'];

      if (authHeader == null || !authHeader.startsWith('Bearer ')) {
        throw const UnauthorizedException();
      }

      final token = authHeader.substring(7);
      final authService = context.read<AuthService>();

      // JWT 검증 및 userId 추출
      final userId = authService.verifyToken(token);

      // userId를 다운스트림 핸들러에 주입
      return handler(
        context.provide<int>(() => userId),
      );
    };
  };
}
