part of 'tasks_bloc.dart';

@immutable
sealed class TasksEvent {}


class LoadTasks extends TasksEvent{}

class ToggleTaskStatus extends TasksEvent{
  final String key;
  ToggleTaskStatus({required this.key});
}

class AddNewTask extends TasksEvent{
  final String title;
  AddNewTask({required this.title});
}