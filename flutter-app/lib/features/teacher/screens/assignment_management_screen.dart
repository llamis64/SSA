import 'package:flutter/material.dart';
import '../../../l10n/app_localizations.dart';

class AssignmentManagementScreen extends StatelessWidget {
  const AssignmentManagementScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.assignments),
      ),
      body: const Center(
        child: Text('Assignment Management Screen'),
      ),
    );
  }
}