import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/app_providers.dart';
import '../../../core/utils/formatters.dart';
import '../../../data/models/app_models.dart';

class SyllabusScreen extends ConsumerWidget {
  const SyllabusScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(appControllerProvider).valueOrNull;
    if (state == null) {
      return const Center(child: CircularProgressIndicator());
    }
    return Scaffold(
      appBar: AppBar(title: const Text('Complete GATE Syllabus')),
      body: ListView.separated(
        padding: const EdgeInsets.all(20),
        itemCount: state.subjects.length,
        separatorBuilder: (_, _) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final subject = state.subjects[index];
          return ExpansionTile(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            collapsedShape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            title: Text(subject.subject),
            subtitle: Text('${formatPercent(subject.completion)} complete • ${formatHours(subject.remainingHours)} remaining'),
            childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            children: [
              Wrap(spacing: 8, runSpacing: 8, children: subject.topics.map((topic) => Chip(label: Text(topic))).toList()),
              const SizedBox(height: 10),
              Wrap(spacing: 8, runSpacing: 8, children: subject.subtopics.map((topic) => Chip(label: Text(topic))).toList()),
              const SizedBox(height: 12),
              DropdownButtonFormField<SubjectStatus>(
                value: subject.status,
                items: SubjectStatus.values
                    .map((status) => DropdownMenuItem(value: status, child: Text(status.name)))
                    .toList(),
                onChanged: (value) {
                  if (value != null) {
                    ref.read(appControllerProvider.notifier).updateSubjectStatus(subject.subject, value);
                  }
                },
                decoration: const InputDecoration(labelText: 'Learning status'),
              ),
            ],
          );
        },
      ),
    );
  }
}
