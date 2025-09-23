import 'package:flutter/cupertino.dart';
import 'package:task_tracker/screens/tasks-list/sections/new_task_text_input.dart';
import 'package:task_tracker/screens/tasks-list/sections/tasks_list.dart';

class TasksScreenCupertino extends StatelessWidget {
  const TasksScreenCupertino({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      child: SafeArea(
        child: Stack(
          children: [
           
            TasksListWidget(),
             Align(
              alignment: AlignmentGeometry.bottomCenter,
              child: NewTaskTextInput(),
            ),
          ],
        ),
      ),
    );
  }
}
