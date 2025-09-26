import 'package:flutter/cupertino.dart';
import 'package:task_tracker/models/sub_task.dart';
import 'package:task_tracker/models/task.dart';
import 'package:task_tracker/screens/task-manager-screen/sections/sub-tasks/add_sub_task_widget.dart';
import 'package:task_tracker/screens/task-manager-screen/sections/sub-tasks/sub_task_widget.dart';
import 'package:task_tracker/screens/task-manager-screen/sections/title_text_input.dart';

class TaskManager extends StatelessWidget {
  final Task task;
  const TaskManager({super.key, required this.task});

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      child: ListView(
        children: [
          Align(
            alignment: AlignmentGeometry.centerLeft,
            child: CupertinoNavigationBarBackButton(
              previousPageTitle: 'Back',
              
              onPressed: () {
                Navigator.pop(context);
              },
            ),
          ),
          SizedBox(height: 50),
          TitleTextInput(title: task.title),
          SizedBox(height: 10,),
          Text('  Sub tasks',style: TextStyle(fontWeight: FontWeight.w500),),
          SizedBox(height: 10,),
          SubTaskWidget(subTask: SubTask(title: task.title,isDone: task.isDone),),
          AddSubTaskWidget()
        ],
      ),
    );
  }
}
