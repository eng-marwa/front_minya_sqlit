import 'package:front_minya_sqlit/db/db_constants.dart';

class ToDo {
  final int? id;
  final String title;
  final String content;
  final bool isCompleted;
  final String createdAt;

  ToDo({
    this.id,
    required this.title,
    required this.content,
    this.isCompleted = false,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() => {
    DbConstants.columnId: id,
    DbConstants.columnTitle: title,
    DbConstants.columnContent: content,
    DbConstants.columnIsCompleted: isCompleted ? 1 : 0,
    DbConstants.columnCreatedAt: createdAt,
  };

  factory ToDo.fromMap(Map<String, dynamic> map) => ToDo(
    id: map[DbConstants.columnId],
    title: map[DbConstants.columnTitle],
    content: map[DbConstants.columnContent],
    isCompleted: map[DbConstants.columnIsCompleted] == 1,
    createdAt: map[DbConstants.columnCreatedAt],
  );

  ToDo? copyWith({
    int? id,
    String? title,
    String? content,
    bool? isCompleted,
    String? createdAt,
  }) {
    return ToDo(
      id: id ?? this.id,
      title: title ?? this.title,
      content: content ?? this.content,
      createdAt: createdAt ?? this.createdAt,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }
}
