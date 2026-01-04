import 'package:flutter/material.dart';
import 'add_task.dart';
import 'completed_tasks.dart';
import 'task.dart';
import 'task_card.dart';

import 'local_storage.dart';
import 'login_screen.dart';
import 'tasks_cloud_api.dart';

class HomePage extends StatefulWidget {
  final int userId;
  const HomePage({super.key, required this.userId});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<Task> _tasks = [];
  List<Task> _completed = [];

  void _snack(String msg) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }

  Future<void> _backup() async {
    try {
      final all = [..._tasks, ..._completed];
      if (all.isEmpty) {
        _snack('No tasks to backup');
        return;
      }
      await TasksCloudApi.backupTasks(userId: widget.userId, tasks: all);
      _snack('Backup ✅');
    } catch (e) {
      _snack('Backup error: ${e.toString().replaceFirst('Exception: ', '')}');
    }
  }

  Future<void> _restore() async {
    try {
      final restored = await TasksCloudApi.restoreTasks(userId: widget.userId);
      setState(() {
        _tasks = restored.where((t) => !t.isCompleted).toList();
        _completed = restored.where((t) => t.isCompleted).toList();
      });
      _snack('Restore ✅');
    } catch (e) {
      _snack('Restore error: ${e.toString().replaceFirst('Exception: ', '')}');
    }
  }

  Future<void> _logout() async {
    await LocalStorage.clear();
    if (!mounted) return;
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const LoginScreen()),
      (_) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final visible = _tasks;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Smart Planner"),
        actions: [
          IconButton(
            tooltip: 'Backup',
            icon: const Icon(Icons.cloud_upload),
            onPressed: _backup,
          ),
          IconButton(
            tooltip: 'Restore',
            icon: const Icon(Icons.cloud_download),
            onPressed: _restore,
          ),
          IconButton(
            icon: const Icon(Icons.check_circle),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => CompletedTasksPage(tasks: _completed),
                ),
              );
            },
          ),
          IconButton(
            tooltip: 'Logout',
            icon: const Icon(Icons.logout),
            onPressed: _logout,
          ),
        ],
      ),

      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Text(
                  "Tasks left: ${_tasks.length}",
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                const Spacer(),
                Text(
                  "Completed: ${_completed.length}",
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),

          Expanded(
            child: visible.isEmpty
                ? _emptyState()
                : ListView.builder(
              itemCount: visible.length,
              itemBuilder: (context, i) {
                final task = visible[i];

                return Dismissible(
                  key: ValueKey(task.id),
                  direction: DismissDirection.endToStart,
                  background: Container(
                    color: Colors.red,
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.only(right: 24),
                    child: const Icon(Icons.delete, color: Colors.white),
                  ),
                  onDismissed: (_) {
                    setState(() {
                      _tasks.remove(task);
                    });
                  },

                  child: TaskCard(
                    task: task,
                    onDone: () {
                      setState(() {
                        _tasks.remove(task);
                        task.isCompleted = true;
                        _completed.add(task);
                      });
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),

      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => AddTaskPage(
                onCreated: (task) {
                  setState(() {
                    _tasks.add(task);
                  });
                },
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _emptyState() {
    return const Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.inbox_outlined, size: 64, color: Colors.grey),
          SizedBox(height: 12),
          Text(
            "No tasks yet",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 6),
          Text(
            "Tap + to add your first task",
            style: TextStyle(color: Colors.grey),
          ),
        ],
      ),
    );
  }
}
