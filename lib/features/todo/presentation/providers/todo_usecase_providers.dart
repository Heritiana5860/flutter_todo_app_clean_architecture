import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:todo_clean_architecture/core/database/database_helper.dart';
import 'package:todo_clean_architecture/features/todo/data/datasources/todo_local_datasource.dart';
import 'package:todo_clean_architecture/features/todo/data/repositories/todo_repository_impl.dart';
import 'package:todo_clean_architecture/features/todo/domain/respositories/todo_repository.dart';
import 'package:todo_clean_architecture/features/todo/domain/usercases/add_todo.dart';
import 'package:todo_clean_architecture/features/todo/domain/usercases/delete_todo.dart';
import 'package:todo_clean_architecture/features/todo/domain/usercases/get_todos.dart';

final getTodosProvider = Provider<GetTodos>((ref) {
  final repository = ref.read(todoRepositoryProvider);
  return GetTodos(repository);
});

final addTodoProvider = Provider<AddTodo>((ref) {
  final repository = ref.read(todoRepositoryProvider);
  return AddTodo(repository);
});

final deleteTodoProvider = Provider<DeleteTodo>((ref) {
  final repository = ref.read(todoRepositoryProvider);
  return DeleteTodo(repository);
});

final todoRepositoryProvider = Provider<TodoRepository>((ref) {
  final datasource = ref.read(todoLocalDataSourceProvider);
  return TodoRepositoryImpl(datasource);
});

final todoLocalDataSourceProvider = Provider<TodoLocalDatasource>((ref) {
  final db = ref.read(databaseProvider);
  return TodoLocalDatasource(db);
});

final databaseProvider = Provider<DatabaseHelper>((ref) {
  return DatabaseHelper.instance;
});
