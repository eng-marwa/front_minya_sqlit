import 'package:flutter/material.dart';
import 'package:front_minya_sqlit/db/db_helper.dart';
import 'package:front_minya_sqlit/todo_app.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  DbHelper.instance.getDbInstance();
  runApp(const TodoApp());
}
