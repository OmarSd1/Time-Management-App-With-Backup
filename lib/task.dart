class Task {
  final String id;
  final String title;
  final String description; // ✅ non-null
  final String priority;    // Low / Medium / High
  final DateTime expected;
  bool isCompleted;

  Task({
    required this.id,
    required this.title,
    String? description,
    required this.priority,
    required this.expected,
    this.isCompleted = false,
  }) : description = description ?? "";

  Map<String, dynamic> toJson() => {
    "id": id,
    "title": title,
    "description": description,
    "priority": priority,
    "expected": expected.toIso8601String(),
    "is_completed": isCompleted ? 1 : 0,
  };

  factory Task.fromJson(Map<String, dynamic> json) {
    return Task(
      id: json["id"].toString(),
      title: (json["title"] ?? "").toString(),
      description: (json["description"] ?? "").toString(),
      priority: (json["priority"] ?? "Low").toString(),
      expected: DateTime.parse(json["expected"].toString()),
      isCompleted: (json["is_completed"].toString() == "1" ||
          json["is_completed"].toString().toLowerCase() == "true"),
    );
  }
}
