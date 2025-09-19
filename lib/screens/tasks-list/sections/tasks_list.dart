import 'package:flutter/cupertino.dart';

import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:task_tracker/screens/tasks-list/bloc/tasks_bloc.dart';
import 'package:task_tracker/screens/tasks-list/sections/task_widget.dart';

class TasksListWidget extends StatelessWidget {
  const TasksListWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TasksBloc, TasksState>(
      builder: (context, state) {
        return ListView(children: [TaskWidget()],);
      },
    );
  }
}
