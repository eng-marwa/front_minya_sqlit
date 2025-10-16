import 'package:flutter/material.dart';
import 'package:front_minya_sqlit/db/db_constants.dart';
import 'package:front_minya_sqlit/db/db_helper.dart';
import 'package:front_minya_sqlit/model/todo.dart';
import 'package:sqflite/sqflite.dart';

class Crud {
  Database? db;

  Crud._() {
    init();
  }

  Future<void> init() async {
    db = await DbHelper.instance.getDbInstance();
    if (db != null) {
      debugPrint('Database initialized in Crud class');
    } else {
      debugPrint('Failed to initialize database in Crud class');
    }
  }

  static final Crud instance = Crud._();

  //----------------------------------------------------
  final ValueNotifier<List<ToDo>> todosNotifier = ValueNotifier([]);

  //----------------------------------------------------
  //insert todo
  Future<void> addNewToDo(ToDo todo) async {
    if (db == null) {
      await init();
    }
    int? row = await db?.insert(
      DbConstants.tableName,
      todo.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
    debugPrint('Insert operation result: $row');
    if (row != null && row > 0) {
      getAllToDos();
      debugPrint('New ToDo added with id: $row');
    } else {
      debugPrint('Failed to add new ToDo');
    }
  }

  //select all todos
  void getAllToDos() async {
    if (db == null) {
      await init();
    }
    List<Map<String, dynamic>>? result = await db?.query(
      DbConstants.tableName,
      distinct: true,
      orderBy: '${DbConstants.columnCreatedAt} DESC',
    );
    if (result != null) {
      debugPrint('All ToDos: $result');
      todosNotifier.value = result.map((e) => ToDo.fromMap(e)).toList();
    } else {
      debugPrint('Failed to get all ToDos');
    }
  }

  //update todo
  Future<int> updateToDo(ToDo todo) async {
    if (db == null) {
      await init();
    }
    int? row = await db?.update(
      DbConstants.tableName,
      todo.toMap(),
      where: '${DbConstants.columnId}=?',
      whereArgs: [todo.id],
    );
    if (row != null && row > 0) {
      getAllToDos();
      debugPrint('ToDo updated with id: ${todo.id}');
    } else {
      debugPrint('Failed to update ToDo with id: ${todo.id}');
    }
    return row ?? 0;
  }

  //delete todo
  Future<int> deleteToDo(int id) async {
    if (db == null) {
      await init();
    }
    int? row = await db?.delete(
      DbConstants.tableName,
      where: '${DbConstants.columnId}=?',
      whereArgs: [id],
    );
    if (row != null && row > 0) {
      getAllToDos();
      debugPrint('ToDo deleted with id: $id');
    } else {
      debugPrint('Failed to delete ToDo with id: $id');
    }
    return row ?? 0;
  }
}
