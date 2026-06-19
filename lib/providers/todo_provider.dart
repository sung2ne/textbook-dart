import 'package:flutter/foundation.dart';
import '../models/todo.dart';

enum LoadingState { idle, loading, success, error }

class TodoProvider extends ChangeNotifier {
  List<Todo> _todos = [];
  LoadingState _state = LoadingState.idle;
  String? _errorMessage;
  String? _token;

  List<Todo> get todos => List.unmodifiable(_todos);
  LoadingState get state => _state;
  String? get errorMessage => _errorMessage;
  bool get isLoggedIn => _token != null;
  String? get token => _token;

  void setToken(String token) {
    _token = token;
    notifyListeners();
  }

  void logout() {
    _token = null;
    _todos = [];
    notifyListeners();
  }

  void setTodos(List<Todo> todos) {
    _todos = todos;
    _state = LoadingState.success;
    notifyListeners();
  }

  void setLoading() {
    _state = LoadingState.loading;
    _errorMessage = null;
    notifyListeners();
  }

  void setError(String message) {
    _state = LoadingState.error;
    _errorMessage = message;
    notifyListeners();
  }

  void addTodo(Todo todo) {
    _todos = [..._todos, todo];
    notifyListeners();
  }

  void updateTodo(Todo updated) {
    _todos = _todos.map((t) => t.id == updated.id ? updated : t).toList();
    notifyListeners();
  }

  void removeTodo(int id) {
    _todos = _todos.where((t) => t.id != id).toList();
    notifyListeners();
  }
}
