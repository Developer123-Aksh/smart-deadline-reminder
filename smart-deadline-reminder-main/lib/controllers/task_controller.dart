import 'package:flutter/material.dart';
import '../models/task_model.dart';
import '../utils/deadline_rules.dart';

class TaskController extends ChangeNotifier {
  final List<Task> _tasks = [];

  List<Task> get tasks => _tasks;

  void addTask(Task task) {
    _tasks.add(task);
    notifyListeners();
  }

  Color getTaskColor(Task task) {
    if (DeadlineRules.isOverdue(task.deadline)) {
      return Colors.red;
    } else if (DeadlineRules.isDueToday(task.deadline)) {
      return Colors.orange;
    } else if (DeadlineRules.isDueTomorrow(task.deadline)) {
      return Colors.yellow;
    }
    return Colors.green;
  }
}
