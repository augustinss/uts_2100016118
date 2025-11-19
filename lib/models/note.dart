class Note {
  final String id;
  final String title;
  final String content;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String userId;

  Note({
    required this.id,
    required this.title,
    required this.content,
    required this.createdAt,
    required this.updatedAt,
    required this.userId,
  });

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'content': content,
      'createdAt': createdAt.toUtc(),
      'updatedAt': updatedAt.toUtc(),
      'userId': userId,
    };
  }

  factory Note.fromFirestore(String id, Map<String, dynamic> data) {
    return Note(
      id: id,
      title: data['title'] ?? '',
      content: data['content'] ?? '',
      createdAt: (data['createdAt'] as dynamic) is DateTime
          ? data['createdAt'] as DateTime
          : (data['createdAt'] as dynamic).toDate(),
      updatedAt: (data['updatedAt'] as dynamic) is DateTime
          ? data['updatedAt'] as DateTime
          : (data['updatedAt'] as dynamic).toDate(),
      userId: data['userId'] ?? '',
    );
  }
}
