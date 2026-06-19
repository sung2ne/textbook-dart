import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/todo.dart';

class ApiException implements Exception {
  final int statusCode;
  final String message;

  const ApiException(this.statusCode, this.message);

  @override
  String toString() => 'ApiException($statusCode): $message';
}

class ApiService {
  final String baseUrl;
  String? _token;

  ApiService({this.baseUrl = 'http://localhost:8080'});

  void setToken(String token) => _token = token;
  void clearToken() => _token = null;

  Map<String, String> get _headers {
    final headers = <String, String>{
      'Content-Type': 'application/json',
    };
    if (_token != null) {
      headers['Authorization'] = 'Bearer $_token';
    }
    return headers;
  }

  Future<Map<String, dynamic>> _handleResponse(http.Response response) async {
    final body = jsonDecode(response.body) as Map<String, dynamic>;

    if (response.statusCode >= 200 && response.statusCode < 300) {
      return body;
    }

    final message = body['message'] as String? ?? '알 수 없는 오류입니다.';
    throw ApiException(response.statusCode, message);
  }

  // 로그인
  Future<String> login(String username, String password) async {
    final response = await http.post(
      Uri.parse('$baseUrl/auth/login'),
      headers: _headers,
      body: jsonEncode({'email': username, 'password': password}),
    );

    final body = await _handleResponse(response);
    final data = body['data'] as Map<String, dynamic>;
    final token = data['token'] as String;
    setToken(token);
    return token;
  }

  // 할 일 목록 조회
  Future<List<Todo>> getTodos() async {
    final response = await http.get(
      Uri.parse('$baseUrl/todos'),
      headers: _headers,
    );

    final body = await _handleResponse(response);
    final data = body['data'] as List<dynamic>;
    return data
        .map((e) => Todo.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  // 할 일 생성
  Future<Todo> createTodo(String title) async {
    final response = await http.post(
      Uri.parse('$baseUrl/todos'),
      headers: _headers,
      body: jsonEncode({'title': title}),
    );

    final body = await _handleResponse(response);
    return Todo.fromJson(body);
  }

  // 할 일 수정 (완료 토글)
  Future<Todo> updateTodo(int id, {bool? completed, String? title}) async {
    final payload = <String, dynamic>{};
    if (completed != null) payload['completed'] = completed;
    if (title != null) payload['title'] = title;

    final response = await http.put(
      Uri.parse('$baseUrl/todos/$id'),
      headers: _headers,
      body: jsonEncode(payload),
    );

    final body = await _handleResponse(response);
    return Todo.fromJson(body);
  }

  // 할 일 삭제
  Future<void> deleteTodo(int id) async {
    final response = await http.delete(
      Uri.parse('$baseUrl/todos/$id'),
      headers: _headers,
    );

    if (response.statusCode != 204) {
      final body = jsonDecode(response.body) as Map<String, dynamic>;
      final message = body['message'] as String? ?? '삭제 실패';
      throw ApiException(response.statusCode, message);
    }
  }
}
