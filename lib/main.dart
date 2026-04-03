import 'task_form_screen.dart';
import 'package:flutter/material.dart';

void main() {
  runApp( TaskApp());
}

class TaskApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String searchQuery = "";
  String selectedFilter = "All";
  List<Map<String, dynamic>> tasks = [];
  void addTask(Map<String, dynamic> task) {
    setState(() {
      tasks.add(task);
    });
  }

  @override
  Widget build(BuildContext context) {
    List<Map<String, dynamic>> filteredTasks = tasks.where((task) {
      final matchesSearch = task["title"]
          .toLowerCase()
          .contains(searchQuery.toLowerCase());

      final matchesFilter = selectedFilter == "All" ||
          task["status"] == selectedFilter;

      return matchesSearch && matchesFilter;
    }).toList();
    return Scaffold(
        appBar: AppBar(
          title: const Text("Task Manager"),
          centerTitle: true,
        ),

      body: Column(
        children: [
          // 🔍 SEARCH BAR
          Padding(
            padding: const EdgeInsets.all(8),
            child: TextField(
              decoration: const InputDecoration(
                hintText: "Search tasks...",
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
              onChanged: (value) {
                setState(() {
                  searchQuery = value;
                });
              },
            ),
          ),

          // 🎯 FILTER
          DropdownButton<String>(
            value: selectedFilter,
            onChanged: (value) {
              setState(() {
                selectedFilter = value!;
              });
            },
            items: ["All", "To-Do", "In Progress", "Done"]
                .map((e) => DropdownMenuItem(
              value: e,
              child: Text(e),
            ))
                .toList(),
          ),

          // 📋 TASK LIST
          Expanded(
            child: filteredTasks.isEmpty
                ? const Center(child: Text("No Tasks Found"))
                : ListView.builder(
              itemCount: filteredTasks.length,
              itemBuilder: (context, index) {
                final task = filteredTasks[index];

                return Card(
                  color: task["blockedBy"] != null &&
                      tasks.any((t) =>
                      t["title"] == task["blockedBy"] &&
                          t["status"] != "Done")
                      ? Colors.grey[300]
                      : Colors.white,
                  child: ListTile(
                    title: Text(task["title"] ?? ""),
                    subtitle: Text(
                      "${task["desc"] ?? ""}\nDue: ${task["date"] ?? ""}",
                    ),
                    trailing: Text(task["status"] ?? ""),
                  ),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => TaskFormScreen(tasks: tasks),
            ),
          );

          if (result != null) {
            addTask(result);
          }
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}