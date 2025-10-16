import 'dart:async';

import 'package:flutter/material.dart';
import 'package:front_minya_sqlit/db/db_constants.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DbHelper {
  DbHelper._();

  static final DbHelper instance = DbHelper._();

  //get db path
  Future<String> _getDbPath() async {
    String path = await getDatabasesPath();
    String dbPath = join(path, DbConstants.dbName);
    return dbPath;
  }

  //get db instance
  Future<Database> getDbInstance() async {
    String path = await _getDbPath();
    return await openDatabase(
      path,
      version: DbConstants.dbVersion,
      onCreate: _onCreate,
      onUpgrade: _onUpgrade,
      onDowngrade: _onDowngrade,
      onConfigure: _onConfigure,
      onOpen: _onOpen,
      singleInstance: true,
    );
  }

  Future<void> _onCreate(Database db, int version) async {
    try {
      String sql =
          'create table ${DbConstants.tableName} (${DbConstants.columnId} integer primary key autoincrement, ${DbConstants.columnTitle} text not null, ${DbConstants.columnContent} text not null, ${DbConstants.columnIsCompleted} integer not null, ${DbConstants.columnCreatedAt} text not null)';
      await db.execute(sql);
    } on DatabaseException catch (e) {
      debugPrint('DatabaseException: $e');
    }
    debugPrint('Database created with version $version');
  }

  FutureOr<void> _onUpgrade(Database db, int oldVersion, int newVersion) {
    debugPrint('Database upgraded from version $oldVersion to $newVersion');
  }

  FutureOr<void> _onDowngrade(Database db, int oldVersion, int newVersion) {
    debugPrint('Database downgraded from version $oldVersion to $newVersion');
  }

  FutureOr<void> _onConfigure(Database db) {
    debugPrint('Database configured');
  }

  FutureOr<void> _onOpen(Database db) {
    debugPrint('Database opened');
  }
}
