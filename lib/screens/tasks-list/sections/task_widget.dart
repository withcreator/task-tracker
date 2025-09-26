import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task_tracker/models/task.dart';
import 'package:task_tracker/screens/task-manager-screen/view/task_manager.dart';
import 'package:task_tracker/screens/tasks-list/bloc/tasks_bloc.dart';

class TaskWidget extends StatelessWidget {
  final Task task;
  const TaskWidget({super.key, required this.task});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TasksBloc, TasksState>(
      // buildWhen: (previous, current) {
      //   return previous.tasksList[task.id]!.isDone !=
      //       current.tasksList[task.id]!.isDone;ё

      // },
      builder: (context, state) {
        return GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => TaskManager(task: task)),
            );
          },
          child: Container(
            height: 60,
            margin: EdgeInsets.fromLTRB(30, 20, 30, 0),
            padding: EdgeInsets.symmetric(horizontal: 10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              color: const Color.fromARGB(255, 209, 209, 213),
            ),
            child: Align(
              alignment: AlignmentGeometry.centerLeft,
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      task.title,
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),

                  task.subTasks.length < 2
                      ? CupertinoCheckbox(
                          value: task.isDone, //task.isDone,
                          onChanged: (value) {
                            context.read<TasksBloc>().add(
                              ToggleTaskStatus(key: task.id),
                            );
                          },
                        )
                      : Container(
                          margin: EdgeInsets.fromLTRB(0, 0, 8, 0),
                          child: Icon(
                            CupertinoIcons.chevron_right,
                            color: CupertinoColors.black,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
