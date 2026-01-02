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

  static Future<void> deleteUser(String id) async {
    final res = await http.delete(Uri.parse("$baseUrl/users/$id"));

    if (res.statusCode != 200 && res.statusCode != 204) {
      throw Exception("Failed to delete user");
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
    final res = await http.delete(Uri.parse("$baseUrl/tasks/$taskId"));

    if (res.statusCode != 200 && res.statusCode != 204) {
      throw Exception("Delete failed");
    }
  }
}
