
/// 할 일 모델.
class Todo {
  const Todo({
    required this.id,
    required this.title,
    required this.completed,
    required this.userId,
    required this.createdAt,
    this.updatedAt,
  });

  final int id;
  final String title;
  final bool completed;
  final int userId;
  final DateTime createdAt;
  final DateTime? updatedAt;

  /// 데이터베이스 행 (Map)에서 [Todo]를 생성합니다.
  factory Todo.fromMap(Map<String, dynamic> map) {
    return Todo(
      id: map['id'] as int,
      title: map['title'] as String,
      completed: (map['completed'] as int) == 1,
      userId: map['user_id'] as int,
      createdAt: DateTime.parse(map['created_at'] as String),
      updatedAt: map['updated_at'] != null
          ? DateTime.parse(map['updated_at'] as String)
          : null,
    );
  }

  /// [Todo]를 JSON 응답 Map으로 변환합니다.
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'completed': completed,
      'userId': userId,
      'createdAt': createdAt.toIso8601String(),
      if (updatedAt != null) 'updatedAt': updatedAt!.toIso8601String(),
    };
  }

  /// 일부 필드를 변경한 새 [Todo]를 반환합니다.
  Todo copyWith({
    String? title,
    bool? completed,
    DateTime? updatedAt,
  }) {
    return Todo(
      id: id,
      title: title ?? this.title,
      completed: completed ?? this.completed,
      userId: userId,
      createdAt: createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
