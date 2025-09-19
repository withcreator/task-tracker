part of 'tasks_bloc.dart';

@immutable
class TasksState extends Equatable{
  final List<Task> tasksList;
  const TasksState({required this.tasksList});

  @override
  List<Object> get props => [tasksList];
}

