import 'package:flutter/material.dart';

class TaskFormScreen extends StatefulWidget {
  final List<Map<String, dynamic>> tasks;

  const TaskFormScreen({super.key, required this.tasks});

  @override
  State<TaskFormScreen> createState() => _TaskFormScreenState();
}

class _TaskFormScreenState extends State<TaskFormScreen> {
  TextEditingController titleController = TextEditingController();
  TextEditingController descController = TextEditingController();
  String? blockedBy;
  // ✅ FIXED: moved here
  String status = "To-Do";
  DateTime? selectedDate;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Add Task"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: titleController,
              decoration: const InputDecoration(labelText: "Title"),
            ),
            TextField(
              controller: descController,
              decoration: const InputDecoration(labelText: "Description"),
            ),

            // ✅ STATUS
            DropdownButton<String>(
              value: status,
              onChanged: (value) {
                setState(() {
                  status = value!;
                });
              },
              items: ["To-Do", "In Progress", "Done"]
                  .map((e) => DropdownMenuItem(
                value: e,
                child: Text(e),
              ))
                  .toList(),
            ),
            DropdownButton<String>(
              hint: const Text("Blocked By (Optional)"),
              value: blockedBy,
              onChanged: (value) {
                setState(() {
                  blockedBy = value;
                });
              },
              items: widget.tasks
                  .map<DropdownMenuItem<String>>((task) {
                return DropdownMenuItem<String>(
                  value: task["title"] as String,
                  child: Text(task["title"]),
                );
              })
                  .toList(),
            ),

            const SizedBox(height: 20),

            // ✅ DATE PICKER
            ElevatedButton(
              onPressed: () async {
                DateTime? picked = await showDatePicker(
                  context: context,
                  initialDate: DateTime.now(),
                  firstDate: DateTime(2020),
                  lastDate: DateTime(2100),
                );

                if (picked != null) {
                  setState(() {
                    selectedDate = picked;
                  });
                }
              },
              child: Text(
                selectedDate == null
                    ? "Select Due Date"
                    : selectedDate.toString().split(" ")[0],
              ),
            ),

            const SizedBox(height: 20),

            // ✅ SAVE
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context, {
                  "title": titleController.text,
                  "desc": descController.text,
                  "status": status,
                  "date": selectedDate != null
                      ? selectedDate.toString().split(" ")[0]
                      : "",
                      "blockedBy": blockedBy
                });
              },
              child: const Text("Save"),
            )
          ],
        ),
      ),
    );
  }
}