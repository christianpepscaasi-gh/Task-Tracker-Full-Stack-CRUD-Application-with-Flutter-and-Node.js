import 'package:flutter/material.dart';
import '../models/user.dart';
import '../models/task.dart';
import '../services/api_service.dart';
import '../widgets/confirm_delete_dialog.dart';

class AdminDashboard extends StatefulWidget {
  const AdminDashboard({super.key});

  @override
  State<AdminDashboard> createState() => _AdminDashboardState();
}

class _AdminDashboardState extends State<AdminDashboard> {
  late Future<List<User>> users;

  @override
  void initState() {
    super.initState();
    loadUsers();
  }

  void loadUsers() {
    users = ApiService.fetchUsers();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Admin Dashboard")),
      body: FutureBuilder<List<User>>(
        future: users,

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
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () async {
                      final confirmed = await showConfirmDeleteDialog(
                        context,
                        title: "Delete User",
                        message:
                            "Are you sure you want to delete this user?\nAll tasks will be lost.",
                      );

                      if (confirmed != true) return;

                      try {
                        await ApiService.deleteUser(u.id);
                        setState(loadUsers);
                      } catch (e) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text("Failed to delete user"),
                          ),
                        );
                      }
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
