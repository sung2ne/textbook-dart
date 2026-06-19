import 'package:dart_frog/dart_frog.dart';

import '../../lib/src/dto/todo_dto.dart';
import '../../lib/src/utils/response_utils.dart';

Future<Response> onRequest(RequestContext context) async {
  return switch (context.request.method) {
    HttpMethod.get => _getTodos(context),
    HttpMethod.post => _createTodo(context),
    _ => Response(statusCode: 405),
  };
}

Future<Response> _getTodos(RequestContext context) async {
  final queryParams = context.request.uri.queryParameters;
  final completed = queryParams['completed'];
  final limit = int.tryParse(queryParams['limit'] ?? '20') ?? 20;
  final offset = int.tryParse(queryParams['offset'] ?? '0') ?? 0;

  // Ch 05에서 DB 연동
  final todos = <Map<String, dynamic>>[
    {'id': 1, 'title': '할 일 1', 'completed': false},
    {'id': 2, 'title': '할 일 2', 'completed': true},
  ];

  final filtered = completed != null
      ? todos.where((t) => t['completed'] == (completed == 'true')).toList()
      : todos;

  return listResponse(
    filtered,
    total: filtered.length,
    page: offset ~/ limit + 1,
    limit: limit,
  );
}

Future<Response> _createTodo(RequestContext context) async {
  final json = await context.request.json() as Map<String, dynamic>;
  final request = CreateTodoRequest.fromJson(json);

  // Ch 05에서 DB 저장
  final newTodo = {
    'id': 3,
    'title': request.title,
    'completed': false,
    'createdAt': DateTime.now().toIso8601String(),
  };

  return createdResponse(newTodo);
}
