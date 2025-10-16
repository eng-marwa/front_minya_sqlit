import 'package:flutter/material.dart';
import 'package:front_minya_sqlit/db/crud.dart';
import 'package:front_minya_sqlit/model/todo.dart';
import 'package:front_minya_sqlit/presentation/add_edit_todo.dart';
import 'package:front_minya_sqlit/resources/app_colors.dart';

class TaskItem extends StatelessWidget {
  const TaskItem({super.key, required this.todo});

  final ToDo todo;

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: UniqueKey(),
      background: ListTile(tileColor: AppColors.redCColor),confirmDismiss: (direction) {
        if(direction == DismissDirection.startToEnd){
          _deleteToDo(todo.id!,context);
        }else{
          Navigator.push(context, MaterialPageRoute(builder: (context) => AddEditTodo(isEdit: true,todo: todo),));
        }
        return Future.value(true);
      },
      child: ListTile(title: Text(todo.title)),
    );
  }

  void _deleteToDo(int id,BuildContext context) {
    Crud.instance.deleteToDo(id).then((value) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Task deleted successfully')));
    },);
  }
}
