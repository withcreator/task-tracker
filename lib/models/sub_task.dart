class SubTask {
  String title;
  String description;
  bool isDone;

  SubTask({
    required this.title,
    this.description = '',
    this.isDone = false,
  });
}
