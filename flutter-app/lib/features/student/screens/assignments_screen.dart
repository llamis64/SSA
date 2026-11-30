import 'package:flutter/material.dart';
import '../../../l10n/app_localizations.dart';

class AssignmentsScreen extends StatelessWidget {
  const AssignmentsScreen({super.key});

  final List<Map<String, dynamic>> _assignments = const [
    {
      'id': 1,
      'course_id': 1,
      'title': 'Programming Project 1',
      'description': 'Create a simple calculator application using basic programming concepts.',
      'due_date': '2024-10-15',
      'file_link': null,
      'created_at': '2024-10-01 09:00:00',
      'updated_at': '2024-10-01 09:00:00',
      'course_code': 'CS101',
      'points': 100,
      'submitted': false,
      'status': 'pending',
    },
    {
      'id': 2,
      'course_id': 3,
      'title': 'Essay: Academic Integrity',
      'description': 'Write a 1500-word essay on the importance of academic integrity in higher education.',
      'due_date': '2024-10-12',
      'file_link': 'https://example.com/essay-guidelines.pdf',
      'created_at': '2024-09-28 14:30:00',
      'updated_at': '2024-09-28 14:30:00',
      'course_code': 'ENG102',
      'points': 50,
      'submitted': false,
      'status': 'overdue',
    },
    {
      'id': 3,
      'course_id': 2,
      'title': 'Calculus Problem Set 3',
      'description': 'Complete problems 1-25 from Chapter 5: Integration Techniques.',
      'due_date': '2024-10-20',
      'file_link': 'https://example.com/calculus-problems.pdf',
      'created_at': '2024-10-02 11:15:00',
      'updated_at': '2024-10-02 11:15:00',
      'course_code': 'MATH201',
      'points': 75,
      'submitted': false,
      'status': 'pending',
    },
    {
      'id': 4,
      'course_id': 4,
      'title': 'Lab Report: Mechanics',
      'description': 'Submit a detailed lab report on the projectile motion experiment.',
      'due_date': '2024-10-08',
      'file_link': null,
      'created_at': '2024-09-25 16:00:00',
      'updated_at': '2024-10-08 23:59:00',
      'course_code': 'PHYS201',
      'points': 80,
      'submitted': true,
      'status': 'completed',
      'grade': 'A-',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.assignments),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'My Assignments',
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.builder(
                itemCount: _assignments.length,
                itemBuilder: (context, index) {
                  final assignment = _assignments[index];
                  final dueDate = DateTime.parse(assignment['due_date']);
                  final now = DateTime.now();
                  final isOverdue = dueDate.isBefore(now) && !assignment['submitted'];
                  final isCompleted = assignment['status'] == 'completed';

                  Color? statusColor;
                  IconData statusIcon;
                  if (isCompleted) {
                    statusColor = theme.colorScheme.primary;
                    statusIcon = Icons.check_circle;
                  } else if (isOverdue) {
                    statusColor = theme.colorScheme.error;
                    statusIcon = Icons.warning;
                  } else {
                    statusColor = theme.colorScheme.outline;
                    statusIcon = Icons.pending;
                  }

                  return Card(
                    margin: const EdgeInsets.only(bottom: 12),
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      assignment['title'],
                                      style: theme.textTheme.titleMedium?.copyWith(
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      assignment['course_code'],
                                      style: theme.textTheme.bodyMedium?.copyWith(
                                        color: theme.colorScheme.primary,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Icon(
                                statusIcon,
                                color: statusColor,
                                size: 24,
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          Text(
                            assignment['description'],
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Row(
                            children: [
                              Icon(
                                Icons.calendar_today,
                                size: 16,
                                color: theme.colorScheme.onSurfaceVariant,
                              ),
                              const SizedBox(width: 8),
                              Text(
                                'Due: ${assignment['due_date']}',
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: isOverdue ? theme.colorScheme.error : null,
                                ),
                              ),
                              const Spacer(),
                              if (assignment['points'] > 0) ...[
                                Icon(
                                  Icons.stars,
                                  size: 16,
                                  color: theme.colorScheme.onSurfaceVariant,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  '${assignment['points']} pts',
                                  style: theme.textTheme.bodySmall,
                                ),
                              ],
                            ],
                          ),
                          if (isCompleted && assignment['grade'] != null) ...[
                            const SizedBox(height: 8),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                              decoration: BoxDecoration(
                                color: theme.colorScheme.primaryContainer,
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: Text(
                                'Grade: ${assignment['grade']}',
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: theme.colorScheme.onPrimaryContainer,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ],
                          if (!isCompleted) ...[
                            const SizedBox(height: 12),
                            Row(
                              children: [
                                const Spacer(),
                                OutlinedButton(
                                  onPressed: () {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text('Opening ${assignment['title']}...'),
                                      ),
                                    );
                                  },
                                  child: const Text('View Details'),
                                ),
                                const SizedBox(width: 8),
                                ElevatedButton(
                                  onPressed: assignment['submitted'] ? null : () {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text('Submitting ${assignment['title']}...'),
                                      ),
                                    );
                                  },
                                  child: Text(assignment['submitted'] ? 'Submitted' : 'Submit'),
                                ),
                              ],
                            ),
                          ],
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