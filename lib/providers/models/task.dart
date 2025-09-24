class Task {
  int? id;
  String title;
  String? description;
  bool done;

  Task({this.id, required this.title, this.description, this.done = false});

  Map<String, dynamic> toMap() => {
        'id': id,
        'title': title,
        'description': description,
        'done': done ? 1 : 0,
      };

  factory Task.fromMap(Map<String, dynamic> m) => Task(
        id: m['id'] as int?,
        title: m['title'] as String,
        description: m['description'] as String?,
        done: (m['done'] as int) == 1,
      );
}
