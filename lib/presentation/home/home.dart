import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:front_minya_sqlit/db/crud.dart';
import 'package:front_minya_sqlit/model/todo.dart';
import 'package:front_minya_sqlit/presentation/add_edit_todo.dart';
import 'package:front_minya_sqlit/presentation/home/widgets/home_app_bar.dart';
import 'package:front_minya_sqlit/presentation/home/widgets/section_widget.dart';
import 'package:front_minya_sqlit/presentation/home/widgets/today_tasks_widget.dart';
import 'package:front_minya_sqlit/presentation/home/widgets/upcoming_tasks_widget.dart';
import 'package:front_minya_sqlit/resources/app_colors.dart';
import 'package:front_minya_sqlit/resources/app_icons.dart';
import 'package:front_minya_sqlit/resources/app_text_styles.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<ToDo> todoList = [];

  @override
  void initState() {
    _getAllToDos();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      appBar: HomeAppBar(),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Align(
                alignment: Alignment.centerLeft,
                child: SectionWidget(sectionTitle: 'Today\'s Tasks'),
              ),
              TodayTasksWidget(),
              SizedBox(height: 32),
              Align(
                alignment: Alignment.centerLeft,
                child: SectionWidget(sectionTitle: 'Upcoming Tasks'),
              ),
              UpcomingTasksWidget(),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: AppColors.grey12Color,
        onPressed:
            () => Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => AddEditTodo()),
            ),
        isExtended: true,
        label: Text('Add New Task', style: AppTextStyles.white16Color14Medium),
        icon: SvgPicture.asset(AppIcons.add),
      ),
    );
  }

  void _getAllToDos() {
    Crud.instance.getAllToDos();
  }
}
