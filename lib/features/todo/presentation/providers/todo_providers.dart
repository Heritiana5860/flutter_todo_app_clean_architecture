import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:todo_clean_architecture/core/database/database_helper.dart';
import 'package:todo_clean_architecture/features/todo/data/datasources/todo_local_datasource.dart';
import 'package:todo_clean_architecture/features/todo/data/repositories/todo_repository_impl.dart';
import 'package:todo_clean_architecture/features/todo/domain/usercases/add_todo.dart';
import 'package:todo_clean_architecture/features/todo/domain/usercases/get_todos.dart';

// Database Provider
final databaseHelperProvider = Provider((ref) {
  return DatabaseHelper.instance;
});

// Datasource Provider
final datasourceProvider = Provider((ref) {
  final db = ref.read(databaseHelperProvider);
  return TodoLocalDatasource(db);
});

// TodoRepositoryImpl Provider
final todoRepositoryImplProvider = Provider((ref) {
  final dataLocalSource = ref.read(datasourceProvider);
  return TodoRepositoryImpl(dataLocalSource);
});

// GetTodos Provider (UseCase provider)
final getTodosProvider = Provider((ref) {
  final repository = ref.read(todoRepositoryImplProvider);
  return GetTodos(repository);
});

// Provider add Todo
final addTodoProvider = Provider((ref) {
  final repository = ref.read(todoRepositoryImplProvider);
  return AddTodo(repository);
});
