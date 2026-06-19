
class User {
  const User({
    required this.id,
    required this.email,
    required this.passwordHash,
    required this.createdAt,
  });

  final int id;
  final String email;
  final String passwordHash;
  final DateTime createdAt;

  factory User.fromMap(Map<String, dynamic> map) {
    return User(
      id: map['id'] as int,
      email: map['email'] as String,
      passwordHash: map['password_hash'] as String,
      createdAt: DateTime.parse(map['created_at'] as String),
    );
  }

  /// 비밀번호 해시는 응답에 포함하지 않습니다.
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'createdAt': createdAt.toIso8601String(),
    };
  }
}
