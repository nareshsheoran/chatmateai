class Chat {
  final String? id;
  final String title;
  final String description;
  final bool isCompleted;

  Chat({
    required this.title,
    this.isCompleted = false,
    required this.description,
    this.id,
  });

  factory Chat.fromMap(Map<String, dynamic> map) =>
      Chat(id: map['id'], title: map['title'], description: map['description']);

  Map<String, dynamic> toMap() => {
    'id': id,
    'title': title,
    'description': description,
  };
}
