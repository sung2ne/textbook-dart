import 'package:flutter/foundation.dart';
import '../models/todo.dart';
import '../services/api_service.dart';

enum LoadingState { idle, loading, success, error }

class TodoProvider extends ChangeNotifier {
  final ApiService _api;

  TodoProvider({ApiService? api})
      : _api = api ?? ApiService();

  List<Todo> _todos = [];
  LoadingState _state = LoadingState.idle;
  String? _errorMessage;
  String? _token;

  List<Todo> get todos => List.unmodifiable(_todos);
  LoadingState get state => _state;
  String? get errorMessage => _errorMessage;
  bool get isLoggedIn => _token != null;

  void _setLoading() {
    _state = LoadingState.loading;
    _errorMessage = null;
    notifyListeners();
  }

  void _setError(String message) {
    _state = LoadingState.error;
    _errorMessage = message;
    notifyListeners();
  }

  Future<bool> login(String username, String password) async {
    _setLoading();
    try {
      final token = await _api.login(username, password);
      _token = token;
      _state = LoadingState.idle;
      notifyListeners();
      return true;
    } on ApiException catch (e) {
      _setError(e.message);
      return false;
    } catch (e) {
      _setError('서버에 연결할 수 없습니다.');
      return false;
    }
  }

  Future<void> loadTodos() async {
    _setLoading();
    try {
      final todos = await _api.getTodos();
      _todos = todos;
      _state = LoadingState.success;
      notifyListeners();
    } on ApiException catch (e) {
      _setError(e.message);
    } catch (e) {
      _setError('할 일 목록을 불러오지 못했습니다.');
    }
  }

  Future<void> createTodo(String title) async {
    try {
      final todo = await _api.createTodo(title);
      _todos = [..._todos, todo];
      notifyListeners();
    } on ApiException catch (e) {
      _setError(e.message);
    }
  }

  Future<void> toggleTodo(Todo todo) async {
    final updated = await _api.updateTodo(
      todo.id,
      completed: !todo.completed,
    );
    _todos = _todos.map((t) => t.id == updated.id ? updated : t).toList();
    notifyListeners();
  }

  Future<void> deleteTodo(int id) async {
    try {
      await _api.deleteTodo(id);
      _todos = _todos.where((t) => t.id != id).toList();
      notifyListeners();
    } on ApiException catch (e) {
      _setError(e.message);
    }
  }

  void logout() {
    _api.clearToken();
    _token = null;
    _todos = [];
    _state = LoadingState.idle;
    notifyListeners();
  }
}
