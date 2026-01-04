import 'package:flutter/material.dart';
import 'task.dart';

class AddTaskPage extends StatefulWidget {
  final Function(Task) onCreated;

  const AddTaskPage({super.key, required this.onCreated});

  @override
  State<AddTaskPage> createState() => _AddTaskPageState();
}

class _AddTaskPageState extends State<AddTaskPage> {
  final title = TextEditingController();
  final desc = TextEditingController();
  String priority = "Medium";
  DateTime? expected;

  Future pickTime() async {
    final d = await showDatePicker(
      context: context,
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
      initialDate: DateTime.now(),
    );
    if (d == null) return;

    final t = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (t == null) return;

    expected = DateTime(d.year, d.month, d.day, t.hour, t.minute);
    setState(() {});
  }

  void save() {
    if (title.text.trim().isEmpty || expected == null) return;

    widget.onCreated(Task(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: title.text.trim(),
      description: desc.text.trim().isEmpty ? null : desc.text.trim(),
      priority: priority,
      expected: expected!,
    ));

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext c) {
    return Scaffold(
      appBar: AppBar(title: const Text("Add Task")),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: title,
              decoration: const InputDecoration(
                labelText: "Title",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),

            TextField(
              controller: desc,
              decoration: const InputDecoration(
                labelText: "Description (optional)",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 10),
            Row(
              children: [
                const Text("Priority: "),
                const SizedBox(width: 12),
                DropdownButton<String>(
                  value: priority,
                  items: const [
                    DropdownMenuItem(value: "High", child: Text("High")),
                    DropdownMenuItem(value: "Medium", child: Text("Medium")),
                    DropdownMenuItem(value: "Low", child: Text("Low")),
                  ],
                  onChanged: (v) => setState(() => priority = v!),
                )
              ],
            ),

            const SizedBox(height: 10),
            ListTile(
              title: Text(
                  expected == null ? "Pick expected time" : expected.toString()),
              trailing: const Icon(Icons.access_time),
              onTap: pickTime,
            ),

            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: save,
              child: const Text("Save"),
            )
          ],
        ),
      ),
    );
  }
}
