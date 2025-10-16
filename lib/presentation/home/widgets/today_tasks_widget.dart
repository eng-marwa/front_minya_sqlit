import 'package:flutter/material.dart';
import 'package:front_minya_sqlit/db/crud.dart';
import 'package:front_minya_sqlit/model/todo.dart';
import 'package:front_minya_sqlit/presentation/home/widgets/empty_widget.dart';
import 'package:front_minya_sqlit/presentation/home/widgets/task_item.dart';

class TodayTasksWidget extends StatefulWidget {
  const TodayTasksWidget({super.key});

  @override
  State<TodayTasksWidget> createState() => _TodayTasksWidgetState();
}

class _TodayTasksWidgetState extends State<TodayTasksWidget> {
  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<List<ToDo>>(
      valueListenable: Crud.instance.todosNotifier,
      builder:
          (context, toDoList, child) =>
              toDoList.isEmpty
                  ? EmptyWidget()
                  : ListView.separated(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: toDoList.length,
                    itemBuilder:
                        (context, index) => TaskItem(todo: toDoList[index]),
                    separatorBuilder: (context, index) => SizedBox(height: 12),
                  ),
    );
  }
}
