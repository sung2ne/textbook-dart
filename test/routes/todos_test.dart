import 'dart:io';

import 'package:dart_frog/dart_frog.dart';
import 'package:dart_frog_test/dart_frog_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:test/test.dart';
import 'package:todo_server/src/models/todo.dart';
import 'package:todo_server/src/repositories/todo_repository.dart';

// routes/todos/index.dart의 onRequest 함수 직접 임포트
import '../../routes/todos/index.dart' as route;

class MockTodoRepository extends Mock implements TodoRepository {}

void main() {
  late MockTodoRepository mockRepo;

  setUp(() {
    mockRepo = MockTodoRepository();
  });

  Todo makeTodo({int id = 1, String title = '할 일', bool completed = false}) {
    return Todo(
      id: id,
      title: title,
      completed: completed,
      userId: 1,
      createdAt: DateTime(2024),
    );
  }

  RequestContext makeContext({
    HttpMethod method = HttpMethod.get,
    Map<String, String>? queryParams,
    dynamic body,
  }) {
    return buildRequestContext(
      uri: Uri.parse(
        'http://localhost/todos${_buildQuery(queryParams)}',
      ),
      method: method,
      body: body != null ? jsonEncode(body) : null,
      headers: body != null ? {'Content-Type': 'application/json'} : null,
    ).provide<TodoRepository>(() => mockRepo)
     .provide<int>(() => 1); // userId
  }

  group('GET /todos', () {
    test('빈 목록 반환', () async {
      when(() => mockRepo.findByUserId(any(),
            completed: any(named: 'completed'),
            limit: any(named: 'limit'),
            offset: any(named: 'offset')))
          .thenReturn([]);
      when(() => mockRepo.countByUserId(any(),
            completed: any(named: 'completed')))
          .thenReturn(0);

      final context = makeContext();
      final response = await route.onRequest(context);

      expect(response.statusCode, equals(200));
      final json = await response.json() as Map<String, dynamic>;
      expect(json['data'], isEmpty);
      expect(json['meta']['total'], equals(0));
    });

    test('할 일 목록 반환', () async {
      final todos = [makeTodo(id: 1), makeTodo(id: 2, title: '두 번째')];
      when(() => mockRepo.findByUserId(any(),
            completed: any(named: 'completed'),
            limit: any(named: 'limit'),
            offset: any(named: 'offset')))
          .thenReturn(todos);
      when(() => mockRepo.countByUserId(any(),
            completed: any(named: 'completed')))
          .thenReturn(2);

      final context = makeContext();
      final response = await route.onRequest(context);

      expect(response.statusCode, equals(200));
      final json = await response.json() as Map<String, dynamic>;
      expect((json['data'] as List), hasLength(2));
    });
  });

  group('POST /todos', () {
    test('할 일 생성 성공', () async {
      final newTodo = makeTodo(id: 3, title: '새 할 일');
      when(() => mockRepo.create(
            title: any(named: 'title'),
            userId: any(named: 'userId'),
          )).thenReturn(newTodo);

      final context = makeContext(
        method: HttpMethod.post,
        body: {'title': '새 할 일'},
      );
      final response = await route.onRequest(context);

      expect(response.statusCode, equals(201));
      final json = await response.json() as Map<String, dynamic>;
      expect(json['data']['title'], equals('새 할 일'));
    });

    test('빈 title → 422', () async {
      final context = makeContext(
        method: HttpMethod.post,
        body: {'title': ''},
      );

      // ValidationException은 errorHandler 미들웨어에서 처리
      // 핸들러 자체에서 예외를 던지는지 확인
      await expectLater(
        () => route.onRequest(context),
        throwsA(isA<ValidationException>()),
      );
    });
  });
}

String _buildQuery(Map<String, String>? params) {
  if (params == null || params.isEmpty) return '';
  final query = params.entries.map((e) => '${e.key}=${e.value}').join('&');
  return '?$query';
}
