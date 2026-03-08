import 'package:todo_clean_architecture/features/todo/domain/entities/todo.dart';

class TodoModel extends Todo {
  TodoModel({super.id, required super.title, required super.isCompleted});

  Map<String, dynamic> toMap() => {
    'id': id,
    'title': title,
    'isCompleted': isCompleted ? 1 : 0,
  };

  factory TodoModel.fromMap(Map<String, dynamic> map) {
    return TodoModel(
      id: map['id'],
      title: map['title'],
      isCompleted: map['isCompleted'] == 1,
    );
  }
}
