class Course {
  final String id;
  final String code;
  final String name;
  final String description;
  final int credits;
  final int capacity;
  final String teacherId;
  final List<String> prerequisites;
  final List<String> schedule;
  final String classroom;
  final DateTime createdAt;
  final DateTime updatedAt;

  Course({
    required this.id,
    required this.code,
    required this.name,
    required this.description,
    required this.credits,
    required this.capacity,
    required this.teacherId,
    required this.prerequisites,
    required this.schedule,
    required this.classroom,
    required this.createdAt,
    required this.updatedAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'code': code,
      'name': name,
      'description': description,
      'credits': credits,
      'capacity': capacity,
      'teacherId': teacherId,
      'prerequisites': prerequisites.join(','),
      'schedule': schedule.join(','),
      'classroom': classroom,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  factory Course.fromMap(Map<String, dynamic> map) {
    return Course(
      id: map['id'],
      code: map['code'],
      name: map['name'],
      description: map['description'],
      credits: map['credits'],
      capacity: map['capacity'],
      teacherId: map['teacherId'],
      prerequisites: map['prerequisites']?.split(',')?.where((s) => s.isNotEmpty)?.toList() ?? [],
      schedule: map['schedule']?.split(',')?.where((s) => s.isNotEmpty)?.toList() ?? [],
      classroom: map['classroom'],
      createdAt: DateTime.parse(map['createdAt']),
      updatedAt: DateTime.parse(map['updatedAt']),
    );
  }

  Course copyWith({
    String? id,
    String? code,
    String? name,
    String? description,
    int? credits,
    int? capacity,
    String? teacherId,
    List<String>? prerequisites,
    List<String>? schedule,
    String? classroom,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Course(
      id: id ?? this.id,
      code: code ?? this.code,
      name: name ?? this.name,
      description: description ?? this.description,
      credits: credits ?? this.credits,
      capacity: capacity ?? this.capacity,
      teacherId: teacherId ?? this.teacherId,
      prerequisites: prerequisites ?? this.prerequisites,
      schedule: schedule ?? this.schedule,
      classroom: classroom ?? this.classroom,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}