import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task_tracker/screens/tasks-list/bloc/tasks_bloc.dart';

class NewTaskTextInput extends StatefulWidget {
  const NewTaskTextInput({super.key});

  @override
  State<NewTaskTextInput> createState() => _NewTaskTextInputState();
}

class _NewTaskTextInputState extends State<NewTaskTextInput> {
  TextEditingController textController = TextEditingController();
  bool isActive = false;
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50,
      margin: EdgeInsets.fromLTRB(20, 0, 20, 20),
      child: Row(
        mainAxisSize: MainAxisSize.max,

        children: [
          Flexible(
            child: SizedBox(
              height: 50,
              child: CupertinoTextField(
                onTap: () {
                  setState(() {
                    isActive = true;
                  });
                },

                controller: textController,
                padding: EdgeInsetsGeometry.symmetric(horizontal: 10),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: CupertinoColors.lightBackgroundGray,
                ),
                style: TextStyle(
                  color: CupertinoColors.black,
                  fontWeight: FontWeight.bold,
                ),
                placeholder: 'New task',
                placeholderStyle: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: CupertinoColors.inactiveGray,
                ),
              ),
            ),
          ),
          Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: CupertinoColors.lightBackgroundGray,
            ),
            child: CupertinoButton(
              onPressed: () {
                if(textController.text.isNotEmpty){
                context.read<TasksBloc>().add(
                  AddNewTask(title: textController.text),
                );
                textController.text = '';
                }else{
                }
              },
              child: Icon(
                CupertinoIcons.add,
                color: CupertinoColors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
