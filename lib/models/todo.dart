// Group Member:
// Muhammad Umar Farooq (22K-4218)
// Mustafa Shahzad      (22K-4166)
// SM Abu Bakar Burhan  (22K-4184)

class Todo {
  String id;
  String title;
  String description;
  bool isDone;
  String createdAt;

  Todo({
    required this.id,
    required this.title,
    required this.description,
    required this.isDone,
    required this.createdAt,
  });

  factory Todo.fromJson(Map<String, dynamic> json) {
    return Todo(
      id: json['id'].toString(),
      title: json['title'],
      description: json['description'],
      isDone: json['isDone'] ?? false,
      createdAt: json['createdAt'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {"title": title, "description": description, "isDone": isDone};
  }
}
