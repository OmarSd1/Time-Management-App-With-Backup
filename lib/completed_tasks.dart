import 'package:flutter/material.dart';
import 'task.dart';

class CompletedTasksPage extends StatelessWidget {
  final List<Task> tasks;

  const CompletedTasksPage({super.key, required this.tasks});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Completed Tasks")),
      body: tasks.isEmpty
          ? const Center(child: Text("No completed tasks"))
          : ListView(
        children: tasks
            .map(
              (t) => ListTile(
            leading: const Icon(Icons.done, color: Colors.green),
            title: Text(t.title),
            subtitle: t.description.trim().isEmpty ? null : Text(t.description),
          ),
        )
            .toList(),
      ),
    );
  }
}
