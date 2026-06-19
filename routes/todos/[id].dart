import 'package:dart_frog/dart_frog.dart';

Future<Response> onRequest(RequestContext context, String id) async {
  final todoId = int.tryParse(id);
  if (todoId == null) {
    return Response.json(
      statusCode: 400,
      body: {'error': '유효하지 않은 ID입니다.'},
    );
  }

  return switch (context.request.method) {
    HttpMethod.get => _getTodo(context, todoId),
    HttpMethod.put => _updateTodo(context, todoId),
    HttpMethod.delete => _deleteTodo(context, todoId),
    _ => Response(statusCode: 405),
  };
}

Future<Response> _getTodo(RequestContext context, int id) async {
  // Ch 05에서 DB 조회로 교체
  if (id > 2) {
    return Response.json(
      statusCode: 404,
      body: {'error': '할 일을 찾을 수 없습니다.'},
    );
  }
  return Response.json(body: {'id': id, 'title': '할 일 $id', 'completed': false});
}

Future<Response> _updateTodo(RequestContext context, int id) async {
  final body = await context.request.json() as Map<String, dynamic>;
  return Response.json(body: {'id': id, ...body});
}

Future<Response> _deleteTodo(RequestContext context, int id) async {
  return Response(statusCode: 204);
}
