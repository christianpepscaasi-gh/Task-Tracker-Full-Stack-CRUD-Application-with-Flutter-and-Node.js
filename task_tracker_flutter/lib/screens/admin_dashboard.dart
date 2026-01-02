import 'package:flutter/material.dart';
import '../models/user.dart';
import '../models/task.dart';
import '../services/api_service.dart';

class AdminDashboard extends StatelessWidget {
  const AdminDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Admin Dashboard")),
      body: FutureBuilder<List<User>>(
        future: ApiService.fetchUsers(),
        builder: (_, snap) {
          if (!snap.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          return ListView(
            children: snap.data!.map((u) {
              return Card(
                color: const Color(0xFFFFF6E5),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                margin: const EdgeInsets.all(8),
                child: ExpansionTile(
                  title: Text(
                    u.name,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(u.email),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete),
                    onPressed: () async {
                      await ApiService.deleteUser(u.id);
                    },
                  ),
                  children: [
                    FutureBuilder<List<Task>>(
                      future: ApiService.fetchTasks(u.id),
                      builder: (_, tSnap) {
                        if (!tSnap.hasData) {
                          return const Padding(
                            padding: EdgeInsets.all(8),
                            child: CircularProgressIndicator(),
                          );
                        }

                        if (tSnap.data!.isEmpty) {
                          return const ListTile(title: Text("No tasks"));
                        }

                        return Column(
                          children: tSnap.data!.map((t) {
                            return ListTile(
                              title: Text(t.title),
                              subtitle: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text("Status: ${t.status}"),
                                  if (t.description.isNotEmpty)
                                    Text(
                                      t.description,
                                      style: const TextStyle(
                                        color: Colors.grey,
                                      ),
                                    ),
                                ],
                              ),
                            );
                          }).toList(),
                        );
                      },
                    ),
                  ],
                ),
              );
            }).toList(),
          );
        },
      ),
    );
  }
}
