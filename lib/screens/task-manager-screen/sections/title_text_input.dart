import 'package:flutter/cupertino.dart';

class TitleTextInput extends StatefulWidget {
  final String title;
  const TitleTextInput({super.key, required this.title});

  @override
  State<TitleTextInput> createState() => _TitleTextInputState();
}

class _TitleTextInputState extends State<TitleTextInput> {
  late TextEditingController textEditingController;
  @override
  void initState() {
    super.initState();
    textEditingController = TextEditingController(text: widget.title);
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoTextField(
      controller: textEditingController,
      maxLines: 3,
      style: TextStyle(fontSize: 24,fontWeight: FontWeight.bold),
      decoration: BoxDecoration(),
    );
  }
}
