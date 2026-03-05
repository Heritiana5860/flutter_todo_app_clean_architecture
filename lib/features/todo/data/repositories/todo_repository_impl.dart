import 'package:todo_clean_architecture/features/todo/data/datasources/todo_local_datasource.dart';
import 'package:todo_clean_architecture/features/todo/data/models/todo_model.dart';
import 'package:todo_clean_architecture/features/todo/domain/entities/todo.dart';
import 'package:todo_clean_architecture/features/todo/domain/respositories/todo_repository.dart';

class TodoRepositoryImpl implements TodoRepository {
  final TodoLocalDatasource localDatasource;

  TodoRepositoryImpl(this.localDatasource);

  @override
  Future<List<Todo>> getTodos() {
    return localDatasource.getTodos();
  }

  @override
  Future<void> addTodo(Todo todo) {
    return localDatasource.addTodo(
      TodoModel(id: todo.id, title: todo.title, isCompleted: todo.isCompleted),
    );
  }

  @override
  Future<void> deleteTodo(int id) {
    return localDatasource.deleteTodo(id);
  }

  @override
  Future<void> toggleTodo(Todo todo) {
    return localDatasource.updateTodo(
      TodoModel(id: todo.id, title: todo.title, isCompleted: todo.isCompleted),
    );
  }
}
