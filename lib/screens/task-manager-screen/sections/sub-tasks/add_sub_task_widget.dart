import 'package:flutter/cupertino.dart';

class AddSubTaskWidget extends StatelessWidget {
  const AddSubTaskWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
        border: BoxBorder.fromLTRB(top: BorderSide(color: const Color.fromARGB(255, 224, 224, 224))),
      ),
      child: CupertinoButton(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(0),
          bottom: Radius.circular(16),
        ),
        onPressed: () {},
        color: const Color.fromARGB(255, 240, 240, 245),
        child: Text('Add sub task'),
      ),
    );
  }
}
