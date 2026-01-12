import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import 'package:flutter/services.dart';

import '../../controllers/task_controller.dart';
import './add_task_screen.dart';
import '../widgets/task_tile.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Provider.of<TaskController>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Smart Deadline Reminder"),
        centerTitle: true,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.deepPurple, Colors.indigo],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),

      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () {
          HapticFeedback.lightImpact();
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AddTaskScreen()),
          );
        },
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: controller.tasks.isEmpty
            ? const Center(
                child: Text(
                  "No tasks yet 👀\nTap + to add one!",
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.grey),
                ),
              )
            : ListView.builder(
                itemCount: controller.tasks.length,
                itemBuilder: (context, index) {
                  final task = controller.tasks[index];
                  final color = controller.getTaskColor(task);
                  final formattedDate = DateFormat(
                    'dd-MM-yyyy  hh:mm a',
                  ).format(task.deadline);

                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: TaskTile(
                      task: task,
                      color: color,
                      formattedDate: formattedDate,
                    ),
                  );
                },
              ),
      ),
    );
  }
}
