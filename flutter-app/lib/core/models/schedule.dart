enum DayOfWeek { monday, tuesday, wednesday, thursday, friday, saturday, sunday }

class TimeSlot {
  final DayOfWeek day;
  final int startHour;
  final int startMinute;
  final int endHour;
  final int endMinute;

  TimeSlot({
    required this.day,
    required this.startHour,
    required this.startMinute,
    required this.endHour,
    required this.endMinute,
  });

  String get startTime => '${startHour.toString().padLeft(2, '0')}:${startMinute.toString().padLeft(2, '0')}';
  String get endTime => '${endHour.toString().padLeft(2, '0')}:${endMinute.toString().padLeft(2, '0')}';
  String get timeRange => '$startTime - $endTime';

  Map<String, dynamic> toMap() {
    return {
      'day': day.name,
      'startHour': startHour,
      'startMinute': startMinute,
      'endHour': endHour,
      'endMinute': endMinute,
    };
  }

  factory TimeSlot.fromMap(Map<String, dynamic> map) {
    return TimeSlot(
      day: DayOfWeek.values.firstWhere((e) => e.name == map['day']),
      startHour: map['startHour'],
      startMinute: map['startMinute'],
      endHour: map['endHour'],
      endMinute: map['endMinute'],
    );
  }

  bool conflictsWith(TimeSlot other) {
    if (day != other.day) return false;

    final thisStart = startHour * 60 + startMinute;
    final thisEnd = endHour * 60 + endMinute;
    final otherStart = other.startHour * 60 + other.startMinute;
    final otherEnd = other.endHour * 60 + other.endMinute;

    return !(thisEnd <= otherStart || otherEnd <= thisStart);
  }
}

class ScheduleItem {
  final String id;
  final String courseId;
  final String courseName;
  final String courseCode;
  final String classroom;
  final TimeSlot timeSlot;
  final String? teacherId;
  final DateTime createdAt;

  ScheduleItem({
    required this.id,
    required this.courseId,
    required this.courseName,
    required this.courseCode,
    required this.classroom,
    required this.timeSlot,
    this.teacherId,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'courseId': courseId,
      'courseName': courseName,
      'courseCode': courseCode,
      'classroom': classroom,
      'timeSlot': timeSlot.toMap(),
      'teacherId': teacherId,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  factory ScheduleItem.fromMap(Map<String, dynamic> map) {
    return ScheduleItem(
      id: map['id'],
      courseId: map['courseId'],
      courseName: map['courseName'],
      courseCode: map['courseCode'],
      classroom: map['classroom'],
      timeSlot: TimeSlot.fromMap(map['timeSlot']),
      teacherId: map['teacherId'],
      createdAt: DateTime.parse(map['createdAt']),
    );
  }
}

class Schedule {
  final String id;
  final String userId;
  final List<ScheduleItem> items;
  final bool isGenerated;
  final DateTime createdAt;
  final DateTime updatedAt;

  Schedule({
    required this.id,
    required this.userId,
    required this.items,
    required this.isGenerated,
    required this.createdAt,
    required this.updatedAt,
  });

  bool hasConflicts() {
    for (int i = 0; i < items.length; i++) {
      for (int j = i + 1; j < items.length; j++) {
        if (items[i].timeSlot.conflictsWith(items[j].timeSlot)) {
          return true;
        }
      }
    }
    return false;
  }

  List<ScheduleItem> getItemsForDay(DayOfWeek day) {
    return items.where((item) => item.timeSlot.day == day).toList()
      ..sort((a, b) {
        final aStart = a.timeSlot.startHour * 60 + a.timeSlot.startMinute;
        final bStart = b.timeSlot.startHour * 60 + b.timeSlot.startMinute;
        return aStart.compareTo(bStart);
      });
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'userId': userId,
      'items': items.map((item) => item.toMap()).toList(),
      'isGenerated': isGenerated ? 1 : 0,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  factory Schedule.fromMap(Map<String, dynamic> map) {
    return Schedule(
      id: map['id'],
      userId: map['userId'],
      items: (map['items'] as List?)?.map((item) => ScheduleItem.fromMap(item)).toList() ?? [],
      isGenerated: map['isGenerated'] == 1,
      createdAt: DateTime.parse(map['createdAt']),
      updatedAt: DateTime.parse(map['updatedAt']),
    );
  }
}