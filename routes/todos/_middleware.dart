import 'package:dart_frog/dart_frog.dart';

import '../../lib/src/exceptions.dart';

/// /todos 경로에 인증을 적용하는 미들웨어.
/// JWT 검증은 Ch 06에서 구현합니다.
Handler middleware(Handler handler) {
  return handler.use(_authMiddleware());
}

Middleware _authMiddleware() {
  return (Handler handler) {
    return (RequestContext context) async {
      final authHeader = context.request.headers['Authorization'];

      if (authHeader == null || !authHeader.startsWith('Bearer ')) {
        throw const UnauthorizedException();
      }

      // Ch 06에서 실제 JWT 검증으로 교체
      final token = authHeader.substring(7);
      if (token.isEmpty) {
        throw const UnauthorizedException('유효하지 않은 토큰입니다.');
      }

      return handler(context);
    };
  };
}
