import '../entities/todo.dart';
import '../respositories/todo_repository.dart';

class ToggleTodo {
  final TodoRepository repository;

  ToggleTodo(this.repository);

  Future<void> call(Todo todo) {
    return repository.toggleTodo(todo);
  }
}
