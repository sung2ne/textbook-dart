import 'package:shared_preferences/shared_preferences.dart';

class TodoProvider extends ChangeNotifier {
  // ...

  static const _tokenKey = 'auth_token';

  Future<void> loadSavedToken() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getString(_tokenKey);
    if (saved != null) {
      _token = saved;
      _api.setToken(saved);
      notifyListeners();
    }
  }

  Future<bool> login(String username, String password) async {
    _setLoading();
    try {
      final token = await _api.login(username, password);
      _token = token;
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_tokenKey, token);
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

  void logout() {
    _api.clearToken();
    _token = null;
    _todos = [];
    _state = LoadingState.idle;
    SharedPreferences.getInstance().then(
      (prefs) => prefs.remove(_tokenKey),
    );
    notifyListeners();
  }
}
