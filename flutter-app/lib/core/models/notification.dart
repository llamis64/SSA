enum NotificationType { assignment, exam, course, system, reminder }

class AppNotification {
  final String id;
  final String title;
  final String body;
  final NotificationType type;
  final String userId;
  final String? relatedId;
  final bool isRead;
  final DateTime scheduledAt;
  final DateTime createdAt;

  AppNotification({
    required this.id,
    required this.title,
    required this.body,
    required this.type,
    required this.userId,
    this.relatedId,
    required this.isRead,
    required this.scheduledAt,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'body': body,
      'type': type.name,
      'userId': userId,
      'relatedId': relatedId,
      'isRead': isRead ? 1 : 0,
      'scheduledAt': scheduledAt.toIso8601String(),
      'createdAt': createdAt.toIso8601String(),
    };
  }

  factory AppNotification.fromMap(Map<String, dynamic> map) {
    return AppNotification(
      id: map['id'],
      title: map['title'],
      body: map['body'],
      type: NotificationType.values.firstWhere((e) => e.name == map['type']),
      userId: map['userId'],
      relatedId: map['relatedId'],
      isRead: map['isRead'] == 1,
      scheduledAt: DateTime.parse(map['scheduledAt']),
      createdAt: DateTime.parse(map['createdAt']),
    );
  }

  AppNotification copyWith({
    String? id,
    String? title,
    String? body,
    NotificationType? type,
    String? userId,
    String? relatedId,
    bool? isRead,
    DateTime? scheduledAt,
    DateTime? createdAt,
  }) {
    return AppNotification(
      id: id ?? this.id,
      title: title ?? this.title,
      body: body ?? this.body,
      type: type ?? this.type,
      userId: userId ?? this.userId,
      relatedId: relatedId ?? this.relatedId,
      isRead: isRead ?? this.isRead,
      scheduledAt: scheduledAt ?? this.scheduledAt,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}