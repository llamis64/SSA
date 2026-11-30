enum NoteType { note, summary }

class Note {
  final String id;
  final String title;
  final String content;
  final NoteType type;
  final String userId;
  final String? courseId;
  final List<String> tags;
  final DateTime createdAt;
  final DateTime updatedAt;

  Note({
    required this.id,
    required this.title,
    required this.content,
    required this.type,
    required this.userId,
    this.courseId,
    required this.tags,
    required this.createdAt,
    required this.updatedAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'content': content,
      'type': type.name,
      'userId': userId,
      'courseId': courseId,
      'tags': tags.join(','),
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  factory Note.fromMap(Map<String, dynamic> map) {
    return Note(
      id: map['id'],
      title: map['title'],
      content: map['content'],
      type: NoteType.values.firstWhere((e) => e.name == map['type']),
      userId: map['userId'],
      courseId: map['courseId'],
      tags: map['tags']?.split(',')?.where((s) => s.isNotEmpty)?.toList() ?? [],
      createdAt: DateTime.parse(map['createdAt']),
      updatedAt: DateTime.parse(map['updatedAt']),
    );
  }

  Note copyWith({
    String? id,
    String? title,
    String? content,
    NoteType? type,
    String? userId,
    String? courseId,
    List<String>? tags,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Note(
      id: id ?? this.id,
      title: title ?? this.title,
      content: content ?? this.content,
      type: type ?? this.type,
      userId: userId ?? this.userId,
      courseId: courseId ?? this.courseId,
      tags: tags ?? this.tags,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}