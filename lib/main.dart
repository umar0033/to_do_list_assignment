// Group Member:
// Muhammad Umar Farooq (22K-4218)
// Mustafa Shahzad      (22K-4166)
// SM Abu Bakar Burhan  (22K-4184)

import 'package:flutter/material.dart';
import 'models/todo.dart';
import 'services/api_service.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Todo App',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const TodoScreen(),
    );
  }
}

class TodoScreen extends StatefulWidget {
  const TodoScreen({super.key});

  @override
  State<TodoScreen> createState() => _TodoScreenState();
}

class _TodoScreenState extends State<TodoScreen> {
  List<Todo> todos = [];
  int page = 1;
  bool isLoading = false;
  final ScrollController _controller = ScrollController();

  @override
  void initState() {
    super.initState();
    fetchTodos();

    _controller.addListener(() {
      if (_controller.position.pixels == _controller.position.maxScrollExtent) {
        fetchTodos();
      }
    });
  }

  Future<void> fetchTodos() async {
    if (isLoading) return;

    setState(() => isLoading = true);

    try {
      List<Todo> newTodos = await ApiService.fetchTodos(page);
      setState(() {
        todos.addAll(newTodos);
        page++;
      });
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Error: $e")));
    }

    setState(() => isLoading = false);
  }

  Future<void> refreshTodos() async {
    page = 1;
    todos.clear();
    await fetchTodos();
  }

  void addTodoDialog() {
    TextEditingController titleController = TextEditingController();
    TextEditingController descController = TextEditingController();

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Add Todo"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: titleController,
              decoration: const InputDecoration(hintText: "Title"),
            ),
            TextField(
              controller: descController,
              decoration: const InputDecoration(hintText: "Description"),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () async {
              String title = titleController.text.trim();
              String desc = descController.text.trim();

              if (title.isEmpty || desc.isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("All fields required")),
                );
                return;
              }

              Navigator.pop(context);

              Todo todo = Todo(
                id: '',
                title: title,
                description: desc,
                isDone: false,
                createdAt: '',
              );

              try {
                await ApiService.addTodo(todo);

                setState(() {
                  todos.insert(0, todo); // newest on top
                });
              } catch (e) {
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(SnackBar(content: Text("Error: $e")));
              }
            },
            child: const Text("Add"),
          ),
        ],
      ),
    );
  }

  void toggleTodo(Todo todo) async {
    todo.isDone = !todo.isDone;

    try {
      await ApiService.updateTodo(todo);
      setState(() {});
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Error: $e")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Todo List")),

      floatingActionButton: FloatingActionButton(
        onPressed: addTodoDialog,
        child: const Icon(Icons.add),
      ),

      body: RefreshIndicator(
        onRefresh: refreshTodos,
        child: ListView.builder(
          controller: _controller,
          itemCount: todos.length + 1,
          itemBuilder: (context, index) {
            if (index < todos.length) {
              final todo = todos[index];

              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                child: ListTile(
                  title: Text(
                    todo.title,
                    style: TextStyle(
                      decoration: todo.isDone
                          ? TextDecoration.lineThrough
                          : null,
                    ),
                  ),
                  subtitle: Text(todo.description),
                  trailing: Checkbox(
                    value: todo.isDone,
                    onChanged: (_) => toggleTodo(todo),
                  ),
                ),
              );
            } else {
              return isLoading
                  ? const Padding(
                      padding: EdgeInsets.all(10),
                      child: Center(child: CircularProgressIndicator()),
                    )
                  : const SizedBox();
            }
          },
        ),
      ),
    );
  }
}
