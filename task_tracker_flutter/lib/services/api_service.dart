import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/user.dart';
import '../models/task.dart';
import '../utils/constants.dart';

class ApiService {
  static String get baseUrl => AppConfig.baseUrl;

  /* ================= USERS ================= */

  static Future<List<User>> fetchUsers() async {
    final res = await http.get(Uri.parse("$baseUrl/users"));

    if (res.statusCode != 200) {
      throw Exception("Failed to load users");
    }

    final List data = json.decode(res.body);
    return data.map((e) => User.fromJson(e)).toList();
  }

  static Future<void> deleteUser(String userId) async {
    final res = await http
        .delete(Uri.parse("$baseUrl/users/$userId"))
        .timeout(const Duration(seconds: 10));

    if (res.statusCode != 200 && res.statusCode != 204) {
      throw Exception("Delete user failed");
    }
  }

  /* ========================================= */
  static Future<void> createUser(Map<String, dynamic> body) async {
    print("📤 CREATE USER BODY: $body");

    final res = await http
        .post(
          Uri.parse("$baseUrl/users"),
          headers: {"Content-Type": "application/json"},
          body: jsonEncode(body),
        )
        .timeout(const Duration(seconds: 10));

    print("📥 RESPONSE ${res.statusCode}: ${res.body}");

    if (res.statusCode != 201 && res.statusCode != 200) {
      throw Exception("Create user failed");
    }
  }

  /* ================= TASKS ================= */

  static Future<List<Task>> fetchTasks(String userId) async {
    final res = await http.get(Uri.parse("$baseUrl/tasks?userId=$userId"));

    if (res.statusCode != 200) {
      throw Exception("Failed to load tasks");
    }

    final List data = json.decode(res.body);
    return data.map((e) => Task.fromJson(e)).toList();
  }

  static Future<void> createTask(Map<String, dynamic> body) async {
    final res = await http.post(
      Uri.parse("$baseUrl/tasks"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(body),
    );

    if (res.statusCode != 201 && res.statusCode != 200) {
      throw Exception("Create failed: ${res.statusCode} ${res.body}");
    }
  }

  static Future<void> updateTask(
    String taskId,
    Map<String, dynamic> body,
  ) async {
    final res = await http.put(
      Uri.parse("$baseUrl/tasks/$taskId"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(body),
    );

    if (res.statusCode != 200 && res.statusCode != 204) {
      throw Exception("Update failed: ${res.statusCode} ${res.body}");
    }
  }

  static Future<void> deleteTask(String taskId) async {
    final res = await http
        .delete(Uri.parse("$baseUrl/tasks/$taskId"))
        .timeout(const Duration(seconds: 10));

    if (res.statusCode != 200 && res.statusCode != 204) {
      throw Exception("Delete failed");
    }
  }
}
