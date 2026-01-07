import 'package:flutter/material.dart';
import 'package:task_tracker_flutter/screens/user_form_screen.dart';
import '../models/user.dart';
import '../models/task.dart';
import '../services/api_service.dart';
import 'task_list_screen.dart';

class UserListScreen extends StatefulWidget {
  const UserListScreen({super.key});

  @override
  State<UserListScreen> createState() => _UserListScreenState();
}

class _UserListScreenState extends State<UserListScreen> {
  late Future<List<User>> usersFuture;

  @override
  void initState() {
    super.initState();
    loadUsers();
  }

  void loadUsers() {
    usersFuture = ApiService.fetchUsers();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Select User")),
      body: FutureBuilder<List<User>>(
        future: usersFuture,
        builder: (_, snapshot) {
          // Renamed snap to snapshot for clarity
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          return ListView(
            children: snapshot.data!.map((user) {
              // Pass the user to a dedicated widget to handle its own task fetching and UI
              return UserCardWithTaskSummary(user: user, onRefresh: loadUsers);
            }).toList(),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.person_add),
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const UserFormScreen()),
          );
          if (result == true) setState(loadUsers);
        },
      ),
    );
  }
}

// A new Stateless Widget to handle the task count fetching and display
class UserCardWithTaskSummary extends StatelessWidget {
  final User user;
  final VoidCallback onRefresh;

  const UserCardWithTaskSummary({
    Key? key,
    required this.user,
    required this.onRefresh,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Task>>(
      future: ApiService.fetchTasks(user.id),
      builder: (_, taskSnap) {
        int pending = 0;
        int inProgress = 0;
        int done = 0;

        if (taskSnap.hasData) {
          for (var t in taskSnap.data!) {
            switch (t.status) {
              case "done":
                done++;
                break;
              case "in_progress":
                inProgress++;
                break;
              default:
                pending++;
            }
          }
        }

        // --- FIXED: The builder must return a widget! ---
        return Card(
          color: const Color(0xFFFFF6E5),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
          child: ListTile(
            title: Text(
              user.name,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(user.email),
                // Show loading indicator or the counts once loaded
                taskSnap.connectionState == ConnectionState.waiting
                    ? const Padding(
                        padding: EdgeInsets.only(top: 4.0),
                        child: SizedBox(
                          height: 10,
                          width: 10,
                          child: CircularProgressIndicator(strokeWidth: 2.0),
                        ),
                      )
                    : Text(
                        "Tasks: $pending pending, $inProgress in progress, $done done",
                      ),
              ],
            ),
            onTap: () async {
              final result = await Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => TaskListScreen(user: user)),
              );
              // If TaskListScreen returns true (meaning a change was made),
              // we call the passed onRefresh callback to reload the main user list and subsequently all task counts.
              if (result == true) {
                onRefresh();
              }
            },
          ),
        );
      },
    );
  }
}
