import 'package:flutter/material.dart';
import 'package:front_minya_sqlit/db/crud.dart';
import 'package:front_minya_sqlit/model/todo.dart';
import 'package:front_minya_sqlit/presentation/home/widgets/task_item.dart';

import 'empty_widget.dart';

class UpcomingTasksWidget extends StatefulWidget {
  const UpcomingTasksWidget({super.key});

  @override
  State<UpcomingTasksWidget> createState() => _UpcomingTasksWidgetState();
}

class _UpcomingTasksWidgetState extends State<UpcomingTasksWidget> {
  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<List<ToDo>>(
      valueListenable: Crud.instance.todosNotifier,
      builder:
          (context, tasks, child) =>
              tasks.isEmpty
                  ? EmptyWidget()
                  : ListView.separated(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: tasks.length,
                    itemBuilder:
                        (context, index) => TaskItem(todo: tasks[index]),
                    separatorBuilder: (context, index) => SizedBox(height: 12),
                  ),
    );
  }
}
