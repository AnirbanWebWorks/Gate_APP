import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:table_calendar/table_calendar.dart';

import '../../../app/app_providers.dart';

class CalendarScreen extends ConsumerWidget {
  const CalendarScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(appControllerProvider).valueOrNull;
    final today = DateTime.now();
    if (state == null) {
      return const Center(child: CircularProgressIndicator());
    }
    final events = <DateTime, List<String>>{};
    for (final task in state.tasks) {
      final key = DateTime(task.deadline.year, task.deadline.month, task.deadline.day);
      events[key] = [...(events[key] ?? []), task.title];
    }
    for (final revision in state.revisions) {
      final key = DateTime(revision.nextRevision.year, revision.nextRevision.month, revision.nextRevision.day);
      events[key] = [...(events[key] ?? []), 'Revision: ${revision.topic}'];
    }
    return Scaffold(
      appBar: AppBar(title: const Text('Calendar')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          TableCalendar<String>(
            firstDay: DateTime(today.year - 1),
            lastDay: DateTime(today.year + 2),
            focusedDay: today,
            eventLoader: (day) => events[DateTime(day.year, day.month, day.day)] ?? const [],
            calendarStyle: const CalendarStyle(markersMaxCount: 2),
          ),
          const SizedBox(height: 16),
          ...events.entries.take(6).map(
                (entry) => Card(
                  child: ListTile(
                    title: Text('${entry.key.day}/${entry.key.month}/${entry.key.year}'),
                    subtitle: Text(entry.value.join(' • ')),
                  ),
                ),
              ),
        ],
      ),
    );
  }
}
