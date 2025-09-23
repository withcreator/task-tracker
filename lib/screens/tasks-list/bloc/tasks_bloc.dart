import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meta/meta.dart';
import 'package:task_tracker/data/tasks_list.dart';
import 'package:task_tracker/models/task.dart';
import 'package:equatable/equatable.dart';

part 'tasks_event.dart';
part 'tasks_state.dart';

class TasksBloc extends Bloc<TasksEvent, TasksState> {
  TasksBloc() : super(TasksState(tasksList: tasksList)) {
    on<TasksEvent>((event, emit) {});
    on<LoadTasks>((event, emit) {
      emit(TasksState(tasksList: tasksList));
    });
    on<ToggleTaskStatus>((event, emit) {
      final Map<String, Task> updatedTasksList = Map.from(state.tasksList);
      Task currentTask = updatedTasksList[event.key]!;
      final Task changedTask = Task(
        id: currentTask.id,
        title: currentTask.title,
        isDone: !currentTask.isDone,
      );
      updatedTasksList[changedTask.id] = changedTask;
      emit(state.copyWith(tasks: updatedTasksList));
    });

    on<AddNewTask>((event, emit) {
      Map<String, Task> updatedTasksList = Map.from(state.tasksList);

      String newKey = '${event.title}-${DateTime.now().toIso8601String()}';
      Task newTask = Task(id: newKey, title: event.title);
      updatedTasksList[newKey] = newTask;
      print(newTask.title);
      emit(state.copyWith(tasks: updatedTasksList));
    });
  }
}
