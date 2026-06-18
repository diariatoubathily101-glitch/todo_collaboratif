class Task {
  int? id;
  String title;
  String description;
  String dueDate;
  bool completed;

  Task({
    this.id,
    required this.title,
    required this.description,
    required this.dueDate,
    this.completed = false,
  });

  factory Task.fromJson(Map<String, dynamic> json) {
    return Task(
      id: json["id"],
      title: json["title"] ?? "",
      description: json["description"] ?? "",
      dueDate: json["dueDate"] ?? "",
      completed: json["completed"] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "title": title,
      "description": description,
      "dueDate": dueDate,
      "completed": completed,
    };
  }
}