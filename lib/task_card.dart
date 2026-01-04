import 'package:flutter/material.dart';
import 'task.dart';

class TaskCard extends StatelessWidget {
  final Task task;
  final VoidCallback onDone;

  const TaskCard({super.key, required this.task, required this.onDone});

  Color _priorityColor() {
    if (task.priority == "High") return Colors.red;
    if (task.priority == "Medium") return Colors.orange;
    return Colors.green;
  }

  @override
  Widget build(BuildContext context) {
    final diff = task.expected.difference(DateTime.now());
    final overdue = diff.isNegative;

    final remaining = overdue
        ? "Overdue"
        : "${diff.inHours}h ${diff.inMinutes % 60}m left";

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            blurRadius: 8,
            color: Colors.black.withOpacity(0.08),
          )
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 14,
            height: 14,
            decoration: BoxDecoration(
              color: _priorityColor(),
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(task.title,
                    style: const TextStyle(
                        fontSize: 17, fontWeight: FontWeight.bold)),
                if (task.description.trim().isNotEmpty)
                  Text(task.description,
                      maxLines: 2, overflow: TextOverflow.ellipsis),
                Text("Priority: ${task.priority}"),
                Text("Expected: ${task.expected}"),
                Text(
                  remaining,
                  style: TextStyle(
                      color: overdue ? Colors.red : Colors.blue,
                      fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),

          ElevatedButton(
            onPressed: onDone,
            child: const Text("Done"),
          ),
        ],
      ),
    );
  }
}
