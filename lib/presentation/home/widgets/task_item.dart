import 'dart:math';

import 'package:flutter/material.dart';
import 'package:front_minya_sqlit/db/crud.dart';
import 'package:front_minya_sqlit/model/todo.dart';
import 'package:front_minya_sqlit/presentation/add_edit_todo.dart';
import 'package:front_minya_sqlit/presentation/home/widgets/app_ui_constants.dart';
import 'package:front_minya_sqlit/resources/app_colors.dart';
import 'package:front_minya_sqlit/resources/app_text_styles.dart';

class TaskItem extends StatefulWidget {
  const TaskItem({super.key, required this.todo});

  final ToDo todo;

  @override
  State<TaskItem> createState() => _TaskItemState();
}

class _TaskItemState extends State<TaskItem> {
  final isDone = false;
  bool isUpdated = false;

  @override
  Widget build(BuildContext context) {
    return Dismissible(secondaryBackground: ListTile(
      tileColor:  AppColors.greenColor,
      title: Icon( Icons.edit ,color: AppColors.whiteColor,),
    ),
      key: UniqueKey(),
      background: ListTile(
        tileColor:  AppColors.redCColor,
        title: Icon(Icons.delete,color: AppColors.whiteColor,),
      ),
      confirmDismiss: (direction) {
        if (direction == DismissDirection.startToEnd) {
          _deleteToDo(widget.todo.id!, context);
        } else {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder:
                  (context) => AddEditTodo(isEdit: true, todo: widget.todo),
            ),
          );
        }
        return Future.value(true);
      },
      child: ListTile(
        tileColor:
            AppUiConstants.colors[Random().nextInt(
              AppUiConstants.colors.length,
            )],
        title: Text(
          widget.todo.title,
          style: AppTextStyles.purple9CColor16SemiBold,
        ),
        subtitle: Text(
          widget.todo.content,
          style: AppTextStyles.grey49Color14Medium,
        ),
      ),
    );
  }

  void _deleteToDo(int id, BuildContext context) {
    Crud.instance.deleteToDo(id).then((value) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Task deleted successfully')));
    });
  }
}
