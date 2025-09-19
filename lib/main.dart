import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task_tracker/screens/tasks-list/bloc/tasks_bloc.dart';
import 'package:task_tracker/screens/tasks-list/view/tasks_screen_cupertino.dart';

void main() {
  runApp(
    MultiBlocProvider(
      providers: [BlocProvider(create: (context) => TasksBloc())],
      child: TaskTracker(),
    ),
  );
}

class TaskTracker extends StatelessWidget {
  const TaskTracker({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoApp(home: TasksScreenCupertino());
  }
}
