import 'package:flutter/cupertino.dart';

class NewTaskTextInput extends StatelessWidget {
  const NewTaskTextInput({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50,
      margin: EdgeInsets.fromLTRB(40,0,40,20),
      child: CupertinoTextField(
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
    );
  }
}
