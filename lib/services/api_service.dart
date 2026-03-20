// Group Member:
// Muhammad Umar Farooq (22K-4218)
// Mustafa Shahzad      (22K-4166)
// SM Abu Bakar Burhan  (22K-4184)

import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/todo.dart';

class ApiService {
  static const String baseUrl = "https://apimocker.com/todos";

  static Future<List<Todo>> fetchTodos(int page) async {
    try {
      final response = await http.get(
        Uri.parse("$baseUrl?page=$page&limit=10"),
      );

      if (response.statusCode == 200) {
        final decoded = jsonDecode(response.body);

        List data;

        if (decoded is List) {
          data = decoded;
        } else if (decoded is Map && decoded.containsKey('data')) {
          data = decoded['data'];
        } else {
          throw Exception("Unexpected API format");
        }

        return data.map((e) => Todo.fromJson(e)).toList();
      } else {
        throw Exception("Failed to load todos");
      }
    } catch (e) {
      throw Exception("Fetch error: $e");
    }
  }

  static Future<bool> addTodo(Todo todo) async {
    try {
      final response = await http.post(
        Uri.parse(baseUrl),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "title": todo.title,
          "description": todo.description,
          "isDone": todo.isDone,
        }),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return true;
      } else {
        return false;
      }
    } catch (e) {
      print("Add Todo Error: $e");
      return false;
    }
  }

  static Future<bool> updateTodo(Todo todo) async {
    try {
      final response = await http.put(
        Uri.parse("$baseUrl/${todo.id}"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "title": todo.title,
          "description": todo.description,
          "isDone": todo.isDone,
        }),
      );

      if (response.statusCode == 200) {
        return true;
      } else {
        final patchResponse = await http.patch(
          Uri.parse("$baseUrl/${todo.id}"),
          headers: {"Content-Type": "application/json"},
          body: jsonEncode({"isDone": todo.isDone}),
        );

        return patchResponse.statusCode == 200;
      }
    } catch (e) {
      print("Update Todo Error: $e");
      return false;
    }
  }
}
