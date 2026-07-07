import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/app_providers.dart';
import '../../../core/utils/formatters.dart';

class RevisionScreen extends ConsumerWidget {
  const RevisionScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(appControllerProvider).valueOrNull;
    if (state == null) {
      return const Center(child: CircularProgressIndicator());
    }
    return Scaffold(
      appBar: AppBar(title: const Text('Smart Revision')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text('Spaced repetition intervals: 1, 3, 7, 15, 30, 60, and 90 days.'),
          const SizedBox(height: 16),
          ...state.revisions.map(
            (item) => Card(
              child: ListTile(
                title: Text('${item.subject} • ${item.topic}'),
                subtitle: Text('Due ${formatShortDate(item.nextRevision)} • next interval ${item.intervalDays} days'),
                trailing: FilledButton(
                  onPressed: () => ref.read(appControllerProvider.notifier).completeRevision(item.id),
                  child: const Text('Done'),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
