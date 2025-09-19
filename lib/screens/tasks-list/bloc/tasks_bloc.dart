import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meta/meta.dart';
import 'package:task_tracker/data/tasks_list.dart';
import 'package:task_tracker/models/task.dart';
import 'package:equatable/equatable.dart';

part 'tasks_event.dart';
part 'tasks_state.dart';

class TasksBloc extends Bloc<TasksEvent, TasksState> {
  TasksBloc() : super(TasksState(tasksList: tasksList)) {
    on<TasksEvent>((event, emit) {
      // TODO: implement event handler
    });
    on<LoadTasks>((event, emit) {
      emit(TasksState(tasksList: tasksList));
    },);
  }
}
