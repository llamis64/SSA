import 'package:flutter/material.dart';
import '../../../l10n/app_localizations.dart';

class ScheduleScreen extends StatelessWidget {
  const ScheduleScreen({super.key});

  final List<Map<String, dynamic>> _schedules = const [
    {
      'id': 1,
      'course_id': 1,
      'teacher_id': 1,
      'day_of_week': 'Monday',
      'start_time': '09:00:00',
      'end_time': '10:00:00',
      'classroom': 'Room 101',
      'created_at': '2024-09-01 00:00:00',
      'updated_at': '2024-09-01 00:00:00',
      'course_code': 'CS101',
      'course_name': 'Introduction to Computer Science',
      'teacher_name': 'Dr. Sarah Johnson',
    },
    {
      'id': 2,
      'course_id': 1,
      'teacher_id': 1,
      'day_of_week': 'Wednesday',
      'start_time': '09:00:00',
      'end_time': '10:00:00',
      'classroom': 'Room 101',
      'created_at': '2024-09-01 00:00:00',
      'updated_at': '2024-09-01 00:00:00',
      'course_code': 'CS101',
      'course_name': 'Introduction to Computer Science',
      'teacher_name': 'Dr. Sarah Johnson',
    },
    {
      'id': 3,
      'course_id': 2,
      'teacher_id': 2,
      'day_of_week': 'Tuesday',
      'start_time': '14:00:00',
      'end_time': '16:00:00',
      'classroom': 'Room 205',
      'created_at': '2024-09-01 00:00:00',
      'updated_at': '2024-10-05 12:20:00',
      'course_code': 'MATH201',
      'course_name': 'Calculus II',
      'teacher_name': 'Prof. Michael Chen',
    },
    {
      'id': 4,
      'course_id': 2,
      'teacher_id': 2,
      'day_of_week': 'Thursday',
      'start_time': '14:00:00',
      'end_time': '16:00:00',
      'classroom': 'Room 205',
      'created_at': '2024-09-01 00:00:00',
      'updated_at': '2024-10-05 12:20:00',
      'course_code': 'MATH201',
      'course_name': 'Calculus II',
      'teacher_name': 'Prof. Michael Chen',
    },
    {
      'id': 5,
      'course_id': 3,
      'teacher_id': 3,
      'day_of_week': 'Monday',
      'start_time': '11:00:00',
      'end_time': '12:30:00',
      'classroom': 'Room 302',
      'created_at': '2024-09-01 00:00:00',
      'updated_at': '2024-09-01 00:00:00',
      'course_code': 'ENG102',
      'course_name': 'Academic Writing',
      'teacher_name': 'Dr. Emily Davis',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    // Group schedules by day
    final Map<String, List<Map<String, dynamic>>> schedulesByDay = {};
    final List<String> weekDays = ['Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday', 'Sunday'];

    for (final day in weekDays) {
      schedulesByDay[day] = [];
    }

    for (final schedule in _schedules) {
      final day = schedule['day_of_week'] as String;
      schedulesByDay[day]?.add(schedule);
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.schedule),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Weekly Schedule',
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.builder(
                itemCount: weekDays.length,
                itemBuilder: (context, index) {
                  final day = weekDays[index];
                  final daySchedules = schedulesByDay[day] ?? [];

                  return Card(
                    margin: const EdgeInsets.only(bottom: 12),
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            day,
                            style: theme.textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.w600,
                              color: theme.colorScheme.primary,
                            ),
                          ),
                          const SizedBox(height: 12),
                          if (daySchedules.isEmpty)
                            Padding(
                              padding: const EdgeInsets.symmetric(vertical: 8.0),
                              child: Text(
                                'No classes scheduled',
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  color: theme.colorScheme.onSurfaceVariant,
                                  fontStyle: FontStyle.italic,
                                ),
                              ),
                            )
                          else
                            ...daySchedules.map((schedule) {
                              final startTime = schedule['start_time'].substring(0, 5);
                              final endTime = schedule['end_time'].substring(0, 5);

                              return Container(
                                margin: const EdgeInsets.only(bottom: 8),
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: theme.colorScheme.primaryContainer.withOpacity(0.3),
                                  borderRadius: BorderRadius.circular(8),
                                  border: Border(
                                    left: BorderSide(
                                      width: 4,
                                      color: theme.colorScheme.primary,
                                    ),
                                  ),
                                ),
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            '${schedule['course_code']} - ${schedule['course_name']}',
                                            style: theme.textTheme.titleSmall?.copyWith(
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                          const SizedBox(height: 4),
                                          Text(
                                            schedule['teacher_name'],
                                            style: theme.textTheme.bodySmall?.copyWith(
                                              color: theme.colorScheme.onSurfaceVariant,
                                            ),
                                          ),
                                          const SizedBox(height: 4),
                                          Row(
                                            children: [
                                              Icon(
                                                Icons.location_on,
                                                size: 14,
                                                color: theme.colorScheme.onSurfaceVariant,
                                              ),
                                              const SizedBox(width: 4),
                                              Text(
                                                schedule['classroom'],
                                                style: theme.textTheme.bodySmall?.copyWith(
                                                  color: theme.colorScheme.onSurfaceVariant,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                    Column(
                                      children: [
                                        Icon(
                                          Icons.access_time,
                                          size: 16,
                                          color: theme.colorScheme.primary,
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          '$startTime - $endTime',
                                          style: theme.textTheme.bodySmall?.copyWith(
                                            fontWeight: FontWeight.w600,
                                            color: theme.colorScheme.primary,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              );
                            }).toList(),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}