import '../database.dart';
import '../exceptions.dart';
import '../models/todo.dart';

class TodoRepository {
  const TodoRepository(this._db);

  final Database _db;

  /// 사용자의 모든 할 일을 조회합니다.
  List<Todo> findByUserId(
    int userId, {
    bool? completed,
    int limit = 20,
    int offset = 0,
  }) {
    final buffer = StringBuffer(
      'SELECT * FROM todos WHERE user_id = ?',
    );
    final params = <Object?>[userId];

    if (completed != null) {
      buffer.write(' AND completed = ?');
      params.add(completed ? 1 : 0);
    }

    buffer.write(' ORDER BY created_at DESC LIMIT ? OFFSET ?');
    params.addAll([limit, offset]);

    final rows = _db.query(buffer.toString(), params);
    return rows.map(Todo.fromMap).toList();
  }

  /// 특정 할 일을 ID로 조회합니다.
  Todo? findById(int id) {
    final rows = _db.query('SELECT * FROM todos WHERE id = ?', [id]);
    if (rows.isEmpty) return null;
    return Todo.fromMap(rows.first);
  }

  /// 새 할 일을 생성합니다.
  Todo create({required String title, required int userId}) {
    _db.execute(
      'INSERT INTO todos (title, user_id) VALUES (?, ?)',
      [title, userId],
    );

    final id = _db.lastInsertRowId;
    return findById(id)!;
  }

  /// 할 일을 수정합니다.
  Todo update({
    required int id,
    String? title,
    bool? completed,
  }) {
    final existing = findById(id);
    if (existing == null) throw const NotFoundException('할 일을 찾을 수 없습니다.');

    final newTitle = title ?? existing.title;
    final newCompleted = completed ?? existing.completed;

    _db.execute(
      '''
      UPDATE todos
      SET title = ?, completed = ?, updated_at = datetime('now')
      WHERE id = ?
      ''',
      [newTitle, newCompleted ? 1 : 0, id],
    );

    return findById(id)!;
  }

  /// 할 일을 삭제합니다.
  void delete(int id) {
    _db.execute('DELETE FROM todos WHERE id = ?', [id]);
    if (_db.updatedRows == 0) {
      throw const NotFoundException('할 일을 찾을 수 없습니다.');
    }
  }

  /// 사용자의 할 일 수를 반환합니다.
  int countByUserId(int userId, {bool? completed}) {
    var sql = 'SELECT COUNT(*) as cnt FROM todos WHERE user_id = ?';
    final params = <Object?>[userId];

    if (completed != null) {
      sql += ' AND completed = ?';
      params.add(completed ? 1 : 0);
    }

    final rows = _db.query(sql, params);
    return rows.first['cnt'] as int;
  }
}
