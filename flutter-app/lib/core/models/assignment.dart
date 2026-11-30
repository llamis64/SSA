enum AssignmentType { assignment, project, quiz, exam }

class Assignment {
  final String id;
  final String title;
  final String description;
  final AssignmentType type;
  final String courseId;
  final String teacherId;
  final DateTime dueDate;
  final int maxPoints;
  final List<String> attachments;
  final DateTime createdAt;
  final DateTime updatedAt;

  Assignment({
    required this.id,
    required this.title,
    required this.description,
    required this.type,
    required this.courseId,
    required this.teacherId,
    required this.dueDate,
    required this.maxPoints,
    required this.attachments,
    required this.createdAt,
    required this.updatedAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'type': type.name,
      'courseId': courseId,
      'teacherId': teacherId,
      'dueDate': dueDate.toIso8601String(),
      'maxPoints': maxPoints,
      'attachments': attachments.join(','),
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  factory Assignment.fromMap(Map<String, dynamic> map) {
    return Assignment(
      id: map['id'],
      title: map['title'],
      description: map['description'],
      type: AssignmentType.values.firstWhere((e) => e.name == map['type']),
      courseId: map['courseId'],
      teacherId: map['teacherId'],
      dueDate: DateTime.parse(map['dueDate']),
      maxPoints: map['maxPoints'],
      attachments: map['attachments']?.split(',')?.where((s) => s.isNotEmpty)?.toList() ?? [],
      createdAt: DateTime.parse(map['createdAt']),
      updatedAt: DateTime.parse(map['updatedAt']),
    );
  }

  Assignment copyWith({
    String? id,
    String? title,
    String? description,
    AssignmentType? type,
    String? courseId,
    String? teacherId,
    DateTime? dueDate,
    int? maxPoints,
    List<String>? attachments,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Assignment(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      type: type ?? this.type,
      courseId: courseId ?? this.courseId,
      teacherId: teacherId ?? this.teacherId,
      dueDate: dueDate ?? this.dueDate,
      maxPoints: maxPoints ?? this.maxPoints,
      attachments: attachments ?? this.attachments,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}