import 'package:dart_frog/dart_frog.dart';

import '../../lib/src/dto/auth_dto.dart';
import '../../lib/src/services/auth_service.dart';
import '../../lib/src/utils/response_utils.dart';

Future<Response> onRequest(RequestContext context) async {
  if (context.request.method != HttpMethod.post) {
    return Response(statusCode: 405);
  }

  final json = await context.request.json() as Map<String, dynamic>;
  final request = AuthRequest.fromJson(json);

  final authService = context.read<AuthService>();
  final response = authService.register(request);

  return createdResponse(response.toJson());
}
