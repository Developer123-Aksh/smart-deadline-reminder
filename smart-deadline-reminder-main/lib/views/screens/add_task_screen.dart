import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter/services.dart';

import '../../controllers/task_controller.dart';
import '../../models/task_model.dart';
import '../../services/notification_service.dart';

class AddTaskScreen extends StatefulWidget {
  const AddTaskScreen({super.key});

  @override
  State<AddTaskScreen> createState() => _AddTaskScreenState();
}

class _AddTaskScreenState extends State<AddTaskScreen> {
  final TextEditingController titleController = TextEditingController();

  DateTime selectedDate = DateTime.now();
  TimeOfDay selectedTime = TimeOfDay.now();
  String selectedPriority = "Medium";

  @override
  Widget build(BuildContext context) {
    final controller = Provider.of<TaskController>(context, listen: false);

    return Scaffold(
      appBar: AppBar(title: const Text("Add Task"), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            /// 📝 Task Title
            TextField(
              controller: titleController,
              decoration: InputDecoration(
                labelText: "Task Title",
                filled: true,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),

            const SizedBox(height: 16),

            /// 🔥 Priority
            DropdownButtonFormField<String>(
              initialValue: selectedPriority,
              items: const [
                "High",
                "Medium",
                "Low",
              ].map((p) => DropdownMenuItem(value: p, child: Text(p))).toList(),
              onChanged: (value) {
                setState(() => selectedPriority = value!);
              },
              decoration: InputDecoration(
                labelText: "Priority",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),

            const SizedBox(height: 16),

            /// 📅 Pick Date
            ElevatedButton.icon(
              icon: const Icon(Icons.calendar_today),
              label: Text(
                "Pick Date : ${selectedDate.day}-${selectedDate.month}-${selectedDate.year}",
              ),
              onPressed: () async {
                final date = await showDatePicker(
                  context: context,
                  initialDate: selectedDate,
                  firstDate: DateTime.now(),
                  lastDate: DateTime(2100),
                );
                if (date != null) setState(() => selectedDate = date);
              },
            ),

            /// ⏰ Pick Time
            ElevatedButton.icon(
              icon: const Icon(Icons.access_time),
              label: Text("Pick Time : ${selectedTime.format(context)}"),
              onPressed: () async {
                final time = await showTimePicker(
                  context: context,
                  initialTime: selectedTime,
                );
                if (time != null) setState(() => selectedTime = time);
              },
            ),

            const Spacer(),

            /// ✅ Save Button
            ElevatedButton(
              onPressed: () async {
                if (titleController.text.trim().isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Task title cannot be empty")),
                  );
                  return;
                }

                final deadline = DateTime(
                  selectedDate.year,
                  selectedDate.month,
                  selectedDate.day,
                  selectedTime.hour,
                  selectedTime.minute,
                );

                if (deadline.isBefore(DateTime.now())) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Please select a future time ⏰"),
                    ),
                  );
                  return;
                }

                // ✅ SAFE 32-bit notification ID
                final int baseId =
                    DateTime.now().millisecondsSinceEpoch % 2147483647;

                // Add task
                controller.addTask(
                  Task(
                    id: baseId.toString(),
                    title: titleController.text.trim(),
                    deadline: deadline,
                    priority: selectedPriority,
                  ),
                );

                // Schedule reminder first
                await NotificationService.scheduleFiveMinReminder(
                  id: baseId + 1,
                  taskTitle: titleController.text.trim(),
                  deadline: deadline,
                );

                // Navigate back to Home
                Navigator.of(context).popUntil((route) => route.isFirst);

                // Show success notification AFTER navigation
                NotificationService.showTaskAdded(
                  id: baseId + 2,
                  taskTitle: titleController.text.trim(),
                );

                HapticFeedback.mediumImpact();
              },
              child: const Text("Save Task"),
            ),
          ],
        ),
      ),
    );
  }
}
