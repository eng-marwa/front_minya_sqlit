import 'package:flutter/material.dart';
import 'package:front_minya_sqlit/db/crud.dart';
import 'package:front_minya_sqlit/model/todo.dart';
import 'package:front_minya_sqlit/presentation/home/widgets/app_text_field.dart';
import 'package:front_minya_sqlit/resources/app_button_styles.dart';
import 'package:front_minya_sqlit/resources/app_colors.dart';
import 'package:front_minya_sqlit/utils/date_time_manager.dart';

class AddEditTodo extends StatefulWidget {
  const AddEditTodo({super.key, this.isEdit = false, this.todo});

  final bool isEdit;
  final ToDo? todo;

  @override
  State<AddEditTodo> createState() => _AddEditTodoState();
}

class _AddEditTodoState extends State<AddEditTodo> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _taskController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    if(widget.isEdit){
      _titleController.text = widget.todo!.title;
      _taskController.text = widget.todo!.content;
    }
    super.initState();
  }

  @override
  void dispose() {
    _titleController.dispose();
    _taskController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 16.0, horizontal: 24),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                AppTextField(
                  label: 'Title',
                  hint: 'Your task title',
                  controller: _titleController,
                ),
                SizedBox(height: 16),
                AppTextField(
                  label: 'Task',
                  hint: 'Your task content',
                  controller: _taskController,
                ),
                Expanded(
                  child: Container(
                    margin: EdgeInsets.only(bottom: 50),
                    alignment: Alignment.bottomCenter,
                    child: ElevatedButton(
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          if (widget.isEdit) {
                            ToDo? updatedToDo = widget.todo?.copyWith(title: _titleController.text, content: _taskController.text);
                            if(updatedToDo!= null){
                              _updateTask(updatedToDo);
                            }
                          }
                          else {
                            String currentDateTime = DateTimeManager
                                .getCurrentDateTime();
                            ToDo newTask = ToDo(
                              title: _titleController.text,
                              content: _taskController.text,
                              createdAt: currentDateTime,
                            );
                            _saveTask(newTask);
                          }
                        }
                      },
                      style: AppButtonStyles.primaryButtonStyle,
                      child: Text(widget.isEdit ? 'Edit' : 'Add'),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _saveTask(ToDo newTask) {
    Crud.instance.addNewToDo(newTask).then((value) {
      _notifyAndPop();
    });
  }

  void _notifyAndPop() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(widget.isEdit ? 'Task edited' : 'Task added')),
    );
    Navigator.pop(context);
  }

  void _updateTask(ToDo updatedToDo) {
    Crud.instance.updateToDo(updatedToDo).then((value) {
      _notifyAndPop();
    });

  }
}
