part of 'tasks_bloc.dart';

//TODO: Make Map<String,Task> from List to get better control of tasks

@immutable
class TasksState extends Equatable {
  final Map<String, Task> tasksList;
  const TasksState({required this.tasksList});

  TasksState copyWith({Map<String, Task>? tasks}) {
    return TasksState(tasksList: tasks ?? tasksList);
  }

  @override
  List<Object> get props => [tasksList];
}
