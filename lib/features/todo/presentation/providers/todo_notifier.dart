import 'package:flutter_riverpod/legacy.dart';
import 'package:todo_clean_architecture/features/todo/domain/entities/todo.dart';
import 'package:todo_clean_architecture/features/todo/domain/usercases/add_todo.dart';
import 'package:todo_clean_architecture/features/todo/domain/usercases/delete_todo.dart';
import 'package:todo_clean_architecture/features/todo/domain/usercases/get_todos.dart';

class TodoNotifier extends StateNotifier<List<Todo>> {

  final GetTodos getTodos;
  final AddTodo addTodo;
  final DeleteTodo deleteTodo;

  TodoNotifier(
    this.getTodos,
    this.addTodo,
    this.deleteTodo,
  ) : super([]);

  Future<void> loadTodos() async {
    state = await getTodos();
  }

  Future<void> addNewTodo(String title) async {
    final todo = Todo(title: title, isCompleted: false);

    await addTodo(todo);

    state = await getTodos();
  }

  Future<void> removeTodo(int id) async {
    await deleteTodo(id);

    state = await getTodos();
  }
}