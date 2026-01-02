import 'package:flutter/material.dart';
import '../models/user.dart';
import '../models/task.dart';
import '../services/api_service.dart';
import 'task_form_screen.dart';

class TaskListScreen extends StatefulWidget {
  final User user;
  const TaskListScreen({super.key, required this.user});

  @override
  State<TaskListScreen> createState() => _TaskListScreenState();
}

class _TaskListScreenState extends State<TaskListScreen> {
  late Future<List<Task>> tasks;

  @override
  void initState() {
    super.initState();
    loadTasks();
  }

  void loadTasks() {
    tasks = ApiService.fetchTasks(widget.user.id);
  }

  Color statusColor(String status) {
    switch (status) {
      case "done":
        return Colors.green;
      case "in_progress":
        return Colors.blue;
      default:
        return Colors.orange;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.user.name)),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => TaskFormScreen(userId: widget.user.id),
            ),
          );
          if (result == true) setState(loadTasks);
        },
        child: const Icon(Icons.add),
      ),
      body: FutureBuilder<List<Task>>(
        future: tasks,
        builder: (_, snap) {
          if (!snap.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          return ListView(
            padding: const EdgeInsets.all(12),
            children: snap.data!.map((t) {
              return Card(
                color: const Color(0xFFFFF6E5),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                margin: const EdgeInsets.only(bottom: 12),
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // TITLE + DESCRIPTION
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              t.title,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                            if (t.description.isNotEmpty)
                              Padding(
                                padding: const EdgeInsets.only(top: 4),
                                child: Text(
                                  t.description,
                                  style: const TextStyle(color: Colors.black54),
                                ),
                              ),
                          ],
                        ),
                      ),

                      // STATUS DROPDOWN
                      DropdownButton<String>(
                        value: t.status,
                        underline: const SizedBox(),
                        items: const [
                          DropdownMenuItem(
                            value: "pending",
                            child: Text("Pending"),
                          ),
                          DropdownMenuItem(
                            value: "in_progress",
                            child: Text("In Progress"),
                          ),
                          DropdownMenuItem(value: "done", child: Text("Done")),
                        ],
                        onChanged: (value) async {
                          await ApiService.updateTask(t.id, {
                            "status": value,
                            "userId": widget.user.id,
                          });
                          setState(loadTasks);
                        },
                      ),

                      // EDIT / DELETE
                      IconButton(
                        icon: const Icon(Icons.edit),
                        onPressed: () async {
                          final result = await Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => TaskFormScreen(
                                userId: widget.user.id,
                                task: t,
                              ),
                            ),
                          );
                          if (result == true) setState(loadTasks);
                        },
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete),
                        onPressed: () async {
                          await ApiService.deleteTask(t.id);
                          setState(loadTasks);
                        },
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),
          );
        },
      ),
    );
  }
}
