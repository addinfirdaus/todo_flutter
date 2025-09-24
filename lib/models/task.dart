class Task {
  String title;
  bool isDone;

  Task({required this.title, this.isDone = false});

  // Convert ke Map untuk simpan
  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'isDone': isDone,
    };
  }

  // Buat Task dari Map
  factory Task.fromJson(Map<String, dynamic> json) {
    return Task(
      title: json['title'],
      isDone: json['isDone'],
    );
  }
}
