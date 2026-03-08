import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:todo_clean_architecture/features/todo/domain/entities/todo.dart';
import 'package:todo_clean_architecture/features/todo/presentation/providers/todo_notifier.dart';

final todoNotifierProvider = NotifierProvider<TodoNotifier, List<Todo>>(
  TodoNotifier.new,
);
