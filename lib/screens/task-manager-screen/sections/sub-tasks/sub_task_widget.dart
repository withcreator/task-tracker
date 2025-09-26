import 'package:flutter/cupertino.dart';
import 'package:task_tracker/models/sub_task.dart';

class SubTaskWidget extends StatelessWidget {
  final SubTask subTask;
  const SubTaskWidget({super.key, required this.subTask});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8,vertical: 4),
      margin: EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 240, 240, 245),
        borderRadius: BorderRadius.vertical(top: Radius.circular(16),bottom: Radius.circular(0)),
        border:Border.all(color: const Color.fromARGB(255, 240, 240, 245)),
         
      ),
      child: Row(
        children: [
          CupertinoCheckbox(
            value: subTask.isDone,
            semanticLabel: 'Work asdasds',
      
            tristate: true,
            onChanged: (value) {
              print('works');
            },
          ),
          Container(
            child: Expanded(
              child: Text(subTask.title, maxLines: 4, softWrap: true),
            ),
          ),
        ],
      ),
    );
  }
}
