import 'dart:convert';
import 'api_service.dart';
import 'task.dart';

class TasksCloudApi {
  static Future<int> backupTasks({
    required int userId,
    required List<Task> tasks,
  }) async {
    final payload = {
      "type": "smart_planner_tasks",
      "version": 1,
      "saved_at": DateTime.now().toIso8601String(),
      "tasks": tasks.map((t) => t.toJson()).toList(),
    };

    return await ApiService.backup(userId: userId, backupData: payload);
  }

  static Future<List<Task>> restoreTasks({
    required int userId,
  }) async {
    final data = await ApiService.restore(userId: userId);

    Map<String, dynamic> obj;
    if (data is Map<String, dynamic>) {
      obj = data;
    } else if (data is String) {
      obj = jsonDecode(data) as Map<String, dynamic>;
    } else {
      throw Exception("Invalid backup format");
    }

    final list = (obj["tasks"] as List?) ?? [];
    return list
        .whereType<Map>()
        .map((m) => Task.fromJson(Map<String, dynamic>.from(m)))
        .toList();
  }
}
