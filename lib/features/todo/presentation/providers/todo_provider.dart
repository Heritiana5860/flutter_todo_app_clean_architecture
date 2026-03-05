import 'package:flutter_riverpod/legacy.dart';
import 'package:todo_clean_architecture/features/todo/domain/entities/todo.dart';
import 'package:todo_clean_architecture/features/todo/presentation/providers/todo_notifier.dart';
import 'package:todo_clean_architecture/features/todo/presentation/providers/todo_usecase_providers.dart';

final todoProvider = StateNotifierProvider<TodoNotifier, List<Todo>>(
  (ref) => TodoNotifier(
    ref.read(getTodosProvider),
    ref.read(addTodoProvider),
    ref.read(deleteTodoProvider),
  ),
);
