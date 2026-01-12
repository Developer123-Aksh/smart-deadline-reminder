class Task {
  final String id;
  final String title;
  final DateTime deadline; // date + time
  final String priority;
  bool isCompleted;

  Task({
    required this.id,
    required this.title,
    required this.deadline,
    required this.priority,
    this.isCompleted = false,
  });
}
