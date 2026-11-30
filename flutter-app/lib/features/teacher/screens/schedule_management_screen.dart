import 'package:flutter/material.dart';
import '../../../l10n/app_localizations.dart';

class ScheduleManagementScreen extends StatelessWidget {
  const ScheduleManagementScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.schedule),
      ),
      body: const Center(
        child: Text('Schedule Management Screen'),
      ),
    );
  }
}