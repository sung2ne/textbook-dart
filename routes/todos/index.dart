import 'package:dart_frog/dart_frog.dart';

Future<Response> onRequest(RequestContext context) async {
  return switch (context.request.method) {
    HttpMethod.get => _getTodos(context),
    HttpMethod.post => _createTodo(context),
    _ => Response(statusCode: 405),
  };
}

Future<Response> _getTodos(RequestContext context) async {
  // Ch 05에서 데이터베이스 연동 후 교체
  final todos = [
    {'id': 1, 'title': '첫 번째 할 일', 'completed': false},
    {'id': 2, 'title': '두 번째 할 일', 'completed': true},
  ];

  return Response.json(body: todos);
}

Future<Response> _createTodo(RequestContext context) async {
  final body = await context.request.json() as Map<String, dynamic>;
  final title = body['title'] as String?;

  if (title == null || title.isEmpty) {
    return Response.json(
      statusCode: 400,
      body: {'error': 'title은 필수입니다.'},
    );
  }

  // Ch 05에서 실제 저장 구현
  final newTodo = {
    'id': 3,
    'title': title,
    'completed': false,
  };

  return Response.json(statusCode: 201, body: newTodo);
}
