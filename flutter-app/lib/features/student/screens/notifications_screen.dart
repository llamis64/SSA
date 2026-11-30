import 'package:flutter/material.dart';
import '../../../l10n/app_localizations.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  final List<Map<String, dynamic>> _notifications = const [
    {
      'id': 1,
      'user_id': 1,
      'content': 'New assignment "Programming Project 1" has been posted for CS101.',
      'created_at': '2024-10-01 09:00:00',
      'is_read': false,
    },
    {
      'id': 2,
      'user_id': 1,
      'content': 'Reminder: Essay "Academic Integrity" is due tomorrow in ENG102.',
      'created_at': '2024-10-11 08:30:00',
      'is_read': false,
    },
    {
      'id': 3,
      'user_id': 1,
      'content': 'Grade posted for Lab Report: Mechanics in PHYS201. You received an A-.',
      'created_at': '2024-10-09 15:45:00',
      'is_read': true,
    },
    {
      'id': 4,
      'user_id': 1,
      'content': 'Class schedule updated: MATH201 lecture moved to Room 205.',
      'created_at': '2024-10-05 12:20:00',
      'is_read': true,
    },
    {
      'id': 5,
      'user_id': 1,
      'content': 'Welcome to Smart Assistance! Your student account has been activated.',
      'created_at': '2024-09-20 10:00:00',
      'is_read': true,
    },
  ];

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.notifications),
        actions: [
          TextButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('All notifications marked as read')),
              );
            },
            child: const Text('Mark All Read'),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Recent Notifications',
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.builder(
                itemCount: _notifications.length,
                itemBuilder: (context, index) {
                  final notification = _notifications[index];
                  final isRead = notification['is_read'] as bool;
                  final createdAt = DateTime.parse(notification['created_at']);
                  final now = DateTime.now();
                  final difference = now.difference(createdAt);

                  String timeAgo;
                  if (difference.inDays > 0) {
                    timeAgo = '${difference.inDays}d ago';
                  } else if (difference.inHours > 0) {
                    timeAgo = '${difference.inHours}h ago';
                  } else if (difference.inMinutes > 0) {
                    timeAgo = '${difference.inMinutes}m ago';
                  } else {
                    timeAgo = 'Just now';
                  }

                  return Card(
                    margin: const EdgeInsets.only(bottom: 8),
                    color: isRead
                        ? null
                        : theme.colorScheme.primaryContainer.withOpacity(0.1),
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundColor: isRead
                            ? theme.colorScheme.outline
                            : theme.colorScheme.primary,
                        radius: 6,
                      ),
                      title: Text(
                        notification['content'],
                        style: theme.textTheme.bodyMedium?.copyWith(
                          fontWeight: isRead ? FontWeight.normal : FontWeight.w600,
                        ),
                      ),
                      subtitle: Text(
                        timeAgo,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                      trailing: !isRead
                          ? Container(
                              width: 8,
                              height: 8,
                              decoration: BoxDecoration(
                                color: theme.colorScheme.primary,
                                shape: BoxShape.circle,
                              ),
                            )
                          : null,
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('Notification ${notification['id']} opened'),
                          ),
                        );
                      },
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