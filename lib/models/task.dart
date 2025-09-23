import 'package:task_tracker/models/sub_task.dart';

class Task {
  String id;
  String title;
  String description;
  bool isDone;
  List<SubTask> subTasks;

  Task({
    required this.id,
    required this.title,
    this.description = '',
    this.isDone = false,
    this.subTasks = const [],
  });

}
