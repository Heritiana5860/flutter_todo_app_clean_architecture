import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:todo_clean_architecture/features/todo/domain/entities/todo.dart';
import 'package:todo_clean_architecture/features/todo/presentation/providers/todo_providers.dart';

class TodoNotifier extends Notifier<List<Todo>> {
  @override
  List<Todo> build() {
    loadTodo();
    return [];
  }

  Future<void> loadTodo() async {
    final getTodos = ref.read(getTodosProvider);
    final todos = await getTodos();

    state = todos;
  }

  Future<void> addNewTodo(String title) async {
    final newTodo = ref.read(addTodoProvider);
    final data = Todo(title: title, isCompleted: false);
    await newTodo(data);
    await loadTodo();
  }
}
