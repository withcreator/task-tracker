import 'package:task_tracker/models/sub_task.dart';

class Task {
  String title;
  String description;
  List<SubTask> subTasks;

  Task({required this.title, this.description = '', this.subTasks = const []});
}
