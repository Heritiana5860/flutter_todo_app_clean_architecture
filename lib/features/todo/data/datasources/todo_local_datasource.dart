import 'package:sqflite/sqflite.dart';
import 'package:todo_clean_architecture/core/database/database_helper.dart';
import 'package:todo_clean_architecture/features/todo/data/models/todo_model.dart';
import 'package:todo_clean_architecture/features/todo/domain/entities/todo.dart';

class TodoLocalDatasource {
  final DatabaseHelper dbHelper;

  TodoLocalDatasource(this.dbHelper);

  Future<List<Todo>> getTodos() async {
    final db = await dbHelper.database;
    final data = await db.query(DatabaseHelper.tableTodo);

    return data.map((e) => TodoModel.fromMap(e)).toList();
  }

  Future<int> addTodo(TodoModel todo) async {
    final db = await dbHelper.database;
    final data = await db.insert(
      DatabaseHelper.tableTodo,
      todo.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );

    return data;
  }

  Future<void> deleteTodo(int id) async {
    final db = await dbHelper.database;
    await db.delete(DatabaseHelper.tableTodo, where: 'id = ?', whereArgs: [id]);
  }

  Future<void> updateTodo(TodoModel todo) async {
    final db = await dbHelper.database;
    await db.update(
      DatabaseHelper.tableTodo,
      todo.toMap(),
      where: 'id = ?',
      whereArgs: [todo.id],
    );
  }
}
