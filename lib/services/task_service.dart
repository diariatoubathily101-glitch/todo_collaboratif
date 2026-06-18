import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/task.dart';

class TaskService {
  static const String baseUrl =
      "http://localhost:8080/api/tasks";

  Future<List<Task>> getTasks() async {
    final response = await http.get(
      Uri.parse(baseUrl),
    );

    if (response.statusCode == 200) {
      List data = jsonDecode(response.body);

      return data
          .map((e) => Task.fromJson(e))
          .toList();
    }

    throw Exception("Erreur chargement");
  }

  Future<void> addTask(Task task) async {
    await http.post(
      Uri.parse(baseUrl),
      headers: {
        "Content-Type": "application/json",
      },
      body: jsonEncode(task.toJson()),
    );
  }

  Future<void> updateTask(Task task) async {
    await http.put(
      Uri.parse("$baseUrl/${task.id}"),
      headers: {
        "Content-Type": "application/json",
      },
      body: jsonEncode(task.toJson()),
    );
  }

  Future<void> deleteTask(int id) async {
    await http.delete(
      Uri.parse("$baseUrl/$id"),
    );
  }
}