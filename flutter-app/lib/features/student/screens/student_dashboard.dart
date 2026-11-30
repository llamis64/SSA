import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../l10n/app_localizations.dart';
import '../../../core/providers/auth_provider.dart';
import 'course_registration_screen.dart';
import 'schedule_screen.dart';
import 'notes_screen.dart';
import 'assignments_screen.dart';
import 'notifications_screen.dart';

class StudentDashboard extends StatefulWidget {
  const StudentDashboard({super.key});

  @override
  State<StudentDashboard> createState() => _StudentDashboardState();
}

class _StudentDashboardState extends State<StudentDashboard> {
  int _currentIndex = 0;
  bool _isRailExtended = false;

  final List<Widget> _screens = const [
    StudentHomeScreen(),
    CourseRegistrationScreen(),
    ScheduleScreen(),
    AssignmentsScreen(),
    NotesScreen(),
    NotificationsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final authProvider = Provider.of<AuthProvider>(context);
    final user = authProvider.currentUser!;

    return Scaffold(
      appBar: AppBar(
        title: Text('${l10n.dashboard} - ${user.fullName}'),
        leading: IconButton(
          icon: Icon(_isRailExtended ? Icons.close : Icons.menu),
          onPressed: () {
            setState(() {
              _isRailExtended = !_isRailExtended;
            });
          },
        ),
        actions: [
          PopupMenuButton(
            icon: const Icon(Icons.account_circle),
            itemBuilder: (context) => [
              PopupMenuItem(
                child: Text(l10n.profile),
                onTap: () {
                  // Navigate to profile
                },
              ),
              PopupMenuItem(
                child: Text(l10n.settings),
                onTap: () {
                  // Navigate to settings
                },
              ),
              PopupMenuItem(
                child: Text(l10n.logout),
                onTap: () {
                  authProvider.logout();
                },
              ),
            ],
          ),
        ],
      ),
      body: Stack(
        children: [
          IndexedStack(
            index: _currentIndex,
            children: _screens,
          ),
          if (_isRailExtended)
            Container(
              color: Colors.black54,
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    _isRailExtended = false;
                  });
                },
              ),
            ),
          if (_isRailExtended)
            Material(
              elevation: 16,
              child: Container(
                width: 280,
                color: Theme.of(context).colorScheme.surface,
                child: Column(
                  children: [
                    Container(
                      height: kToolbarHeight,
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.surfaceVariant,
                      ),
                      child: Row(
                        children: [
                          Text(
                            'Navigation',
                            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const Spacer(),
                          IconButton(
                            icon: const Icon(Icons.close),
                            onPressed: () {
                              setState(() {
                                _isRailExtended = false;
                              });
                            },
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: ListView(
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        children: [
                          _buildNavItem(
                            icon: Icons.home_outlined,
                            selectedIcon: Icons.home,
                            label: l10n.dashboard,
                            index: 0,
                            context: context,
                          ),
                          _buildNavItem(
                            icon: Icons.school_outlined,
                            selectedIcon: Icons.school,
                            label: l10n.courses,
                            index: 1,
                            context: context,
                          ),
                          _buildNavItem(
                            icon: Icons.schedule_outlined,
                            selectedIcon: Icons.schedule,
                            label: l10n.schedule,
                            index: 2,
                            context: context,
                          ),
                          _buildNavItem(
                            icon: Icons.assignment_outlined,
                            selectedIcon: Icons.assignment,
                            label: l10n.assignments,
                            index: 3,
                            context: context,
                          ),
                          _buildNavItem(
                            icon: Icons.note_outlined,
                            selectedIcon: Icons.note,
                            label: l10n.notes,
                            index: 4,
                            context: context,
                          ),
                          _buildNavItem(
                            icon: Icons.notifications_outlined,
                            selectedIcon: Icons.notifications,
                            label: l10n.notifications,
                            index: 5,
                            context: context,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildNavItem({
    required IconData icon,
    required IconData selectedIcon,
    required String label,
    required int index,
    required BuildContext context,
  }) {
    final isSelected = _currentIndex == index;
    final theme = Theme.of(context);

    return ListTile(
      leading: Icon(
        isSelected ? selectedIcon : icon,
        color: isSelected
            ? theme.colorScheme.primary
            : theme.colorScheme.onSurfaceVariant,
      ),
      title: Text(
        label,
        style: theme.textTheme.bodyMedium?.copyWith(
          color: isSelected
              ? theme.colorScheme.primary
              : theme.colorScheme.onSurface,
          fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
        ),
      ),
      selected: isSelected,
      selectedTileColor: theme.colorScheme.primaryContainer.withOpacity(0.3),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
      ),
      onTap: () {
        setState(() {
          _currentIndex = index;
          _isRailExtended = false;
        });
      },
    );
  }
}

class StudentHomeScreen extends StatelessWidget {
  const StudentHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final authProvider = Provider.of<AuthProvider>(context);
    final user = authProvider.currentUser!;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 30,
                        backgroundColor: theme.colorScheme.primary,
                        child: Text(
                          user.firstName[0].toUpperCase(),
                          style: theme.textTheme.headlineSmall?.copyWith(
                            color: theme.colorScheme.onPrimary,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Welcome, ${user.firstName}!',
                              style: theme.textTheme.headlineSmall?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              '${l10n.studentId}: ${user.studentId}',
                              style: theme.textTheme.bodyMedium?.copyWith(
                                color: theme.colorScheme.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Quick Actions',
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 2,
            crossAxisSpacing: 8,
            mainAxisSpacing: 8,
            children: [
              _buildQuickActionCard(
                context,
                icon: Icons.school,
                title: l10n.courseRegistration,
                onTap: () {
                  // Navigate to course registration
                },
              ),
              _buildQuickActionCard(
                context,
                icon: Icons.schedule,
                title: l10n.generateSchedule,
                onTap: () {
                  // Navigate to schedule generation
                },
              ),
              _buildQuickActionCard(
                context,
                icon: Icons.assignment,
                title: l10n.assignments,
                onTap: () {
                  // Navigate to assignments
                },
              ),
              _buildQuickActionCard(
                context,
                icon: Icons.note,
                title: l10n.notes,
                onTap: () {
                  // Navigate to notes
                },
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            'Recent Activity',
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  ListTile(
                    leading: Icon(
                      Icons.assignment,
                      color: theme.colorScheme.primary,
                    ),
                    title: const Text('Math Assignment Due Tomorrow'),
                    subtitle: const Text('Complete calculus problems 1-10'),
                    trailing: const Icon(Icons.arrow_forward_ios),
                  ),
                  const Divider(),
                  ListTile(
                    leading: Icon(
                      Icons.schedule,
                      color: theme.colorScheme.secondary,
                    ),
                    title: const Text('Schedule Generated'),
                    subtitle: const Text('Your AI-optimized schedule is ready'),
                    trailing: const Icon(Icons.arrow_forward_ios),
                  ),
                  const Divider(),
                  ListTile(
                    leading: Icon(
                      Icons.notification_important,
                      color: theme.colorScheme.tertiary,
                    ),
                    title: const Text('Exam Reminder'),
                    subtitle: const Text('Physics exam next week'),
                    trailing: const Icon(Icons.arrow_forward_ios),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActionCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    final theme = Theme.of(context);
    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 48,
                color: theme.colorScheme.primary,
              ),
              const SizedBox(height: 8),
              Text(
                title,
                textAlign: TextAlign.center,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}