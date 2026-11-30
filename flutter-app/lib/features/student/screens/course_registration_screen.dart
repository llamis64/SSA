import 'package:flutter/material.dart';
import '../../../l10n/app_localizations.dart';

class CourseRegistrationScreen extends StatelessWidget {
  const CourseRegistrationScreen({super.key});

  final List<Map<String, dynamic>> _availableCourses = const [
    {
      'id': 1,
      'code': 'CS101',
      'name': 'Introduction to Computer Science',
      'credit_hours': 3,
      'prerequisite_id': null,
      'instructor': 'Dr. Sarah Johnson',
      'schedule': 'Mon, Wed, Fri 09:00-10:00',
      'enrolled': 25,
      'capacity': 30,
    },
    {
      'id': 2,
      'code': 'MATH201',
      'name': 'Calculus II',
      'credit_hours': 4,
      'prerequisite_id': null,
      'instructor': 'Prof. Michael Chen',
      'schedule': 'Tue, Thu 14:00-16:00',
      'enrolled': 18,
      'capacity': 25,
    },
    {
      'id': 3,
      'code': 'ENG102',
      'name': 'Academic Writing',
      'credit_hours': 3,
      'prerequisite_id': null,
      'instructor': 'Dr. Emily Davis',
      'schedule': 'Mon, Wed 11:00-12:30',
      'enrolled': 22,
      'capacity': 25,
    },
    {
      'id': 4,
      'code': 'PHYS201',
      'name': 'Physics for Engineers',
      'credit_hours': 4,
      'prerequisite_id': 2,
      'instructor': 'Dr. Robert Wilson',
      'schedule': 'Tue, Thu 10:00-12:00',
      'enrolled': 15,
      'capacity': 20,
    },
  ];

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.courseRegistration),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Available Courses',
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.builder(
                itemCount: _availableCourses.length,
                itemBuilder: (context, index) {
                  final course = _availableCourses[index];
                  final isAlmostFull = (course['enrolled'] / course['capacity']) > 0.8;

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
                                      '${course['code']} - ${course['name']}',
                                      style: theme.textTheme.titleMedium?.copyWith(
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      course['instructor'],
                                      style: theme.textTheme.bodyMedium?.copyWith(
                                        color: theme.colorScheme.onSurfaceVariant,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Chip(
                                label: Text('${course['credit_hours']} Credits'),
                                backgroundColor: theme.colorScheme.primaryContainer,
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          Row(
                            children: [
                              Icon(
                                Icons.schedule,
                                size: 16,
                                color: theme.colorScheme.onSurfaceVariant,
                              ),
                              const SizedBox(width: 8),
                              Text(
                                course['schedule'],
                                style: theme.textTheme.bodySmall,
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              Icon(
                                Icons.people,
                                size: 16,
                                color: theme.colorScheme.onSurfaceVariant,
                              ),
                              const SizedBox(width: 8),
                              Text(
                                '${course['enrolled']}/${course['capacity']} enrolled',
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: isAlmostFull ? theme.colorScheme.error : null,
                                ),
                              ),
                              const Spacer(),
                              ElevatedButton(
                                onPressed: isAlmostFull ? null : () {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text('Enrolled in ${course['code']}!'),
                                    ),
                                  );
                                },
                                child: Text(isAlmostFull ? 'Full' : 'Enroll'),
                              ),
                            ],
                          ),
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