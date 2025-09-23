import 'package:flutter/cupertino.dart';

import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:task_tracker/screens/tasks-list/bloc/tasks_bloc.dart';
import 'package:task_tracker/screens/tasks-list/sections/task_widget.dart';

class TasksListWidget extends StatefulWidget {
  const TasksListWidget({super.key});

  @override
  State<TasksListWidget> createState() => _TasksListWidgetState();
}

class _TasksListWidgetState extends State<TasksListWidget> {


  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TasksBloc, TasksState>(
      builder: (context, state) {
        List<String> keys = [];
        for (String key in state.tasksList.keys) {
          keys.add(key);
        }
        print(keys);
        return ListView(
          children: List.generate(state.tasksList.entries.length, (index) {
            return TaskWidget(task: state.tasksList[keys[index]]!);
          }),
        );
      },
    );
  }
}
