import 'package:flutter/material.dart';
import '../../../l10n/app_localizations.dart';

class NotesScreen extends StatelessWidget {
  const NotesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.notes),
      ),
      body: const Center(
        child: Text('Notes Screen'),
      ),
    );
  }
}