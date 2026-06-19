import '../database.dart';
import '../models/user.dart';

class UserRepository {
  const UserRepository(this._db);

  final Database _db;

  User? findByEmail(String email) {
    final rows = _db.query(
      'SELECT * FROM users WHERE email = ?',
      [email],
    );
    if (rows.isEmpty) return null;
    return User.fromMap(rows.first);
  }

  User? findById(int id) {
    final rows = _db.query('SELECT * FROM users WHERE id = ?', [id]);
    if (rows.isEmpty) return null;
    return User.fromMap(rows.first);
  }

  User create({required String email, required String passwordHash}) {
    _db.execute(
      'INSERT INTO users (email, password_hash) VALUES (?, ?)',
      [email, passwordHash],
    );
    return findById(_db.lastInsertRowId)!;
  }
}
