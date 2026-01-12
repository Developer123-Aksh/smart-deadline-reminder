import 'package:flutter/material.dart';
import '../../models/task_model.dart';

class TaskTile extends StatelessWidget {
  final Task task;
  final Color color;
  final String formattedDate;

  const TaskTile({
    super.key,
    required this.task,
    required this.color,
    required this.formattedDate,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: Colors.white,
        boxShadow: [
          BoxShadow(color: Colors.black12, blurRadius: 8, offset: Offset(0, 4)),
        ],
      ),
      child: Row(
        children: [
          // Left urgency bar
          Container(
            width: 6,
            height: 80,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(16),
            ),
          ),
          Expanded(
            child: ListTile(
              title: Text(
                task.title,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text("Due: $formattedDate"),
              trailing: Chip(
                label: Text(task.priority),
                backgroundColor: color.withOpacity(0.2),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
