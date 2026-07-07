import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/app_providers.dart';
import '../../../core/utils/formatters.dart';
import '../../../data/models/app_models.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(appControllerProvider).valueOrNull;
    if (state == null) {
      return const Center(child: CircularProgressIndicator());
    }
    final profile = state.profile;
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(profile.name, style: Theme.of(context).textTheme.headlineSmall),
                  Text(profile.email),
                  const SizedBox(height: 12),
                  Text('Branch: ${profile.branch}'),
                  Text('Target year: ${profile.targetYear}'),
                  Text('Daily goal: ${profile.dailyStudyGoal} hours'),
                  Text('Study window: ${profile.wakeUpTime} - ${profile.sleepTime}'),
                  Text('Preferred study hours: ${profile.preferredStudyHours}'),
                  Text('Exam date: ${formatDate(profile.examDate)}'),
                  const SizedBox(height: 16),
                  FilledButton(
                    onPressed: () => _showEditProfile(context, ref, profile),
                    child: const Text('Edit Profile'),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          OutlinedButton.icon(
            onPressed: () => ref.read(appControllerProvider.notifier).logout(),
            icon: const Icon(Icons.logout),
            label: const Text('Logout'),
          ),
        ],
      ),
    );
  }

  Future<void> _showEditProfile(BuildContext context, WidgetRef ref, UserProfile profile) async {
    final name = TextEditingController(text: profile.name);
    final goal = TextEditingController(text: profile.dailyStudyGoal.toString());
    await showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Edit profile'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: name, decoration: const InputDecoration(labelText: 'Name')),
            const SizedBox(height: 12),
            TextField(controller: goal, decoration: const InputDecoration(labelText: 'Daily study goal')),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          FilledButton(
            onPressed: () async {
              await ref.read(appControllerProvider.notifier).updateProfile(
                    profile.copyWith(
                      name: name.text.trim(),
                      dailyStudyGoal: double.tryParse(goal.text.trim()) ?? profile.dailyStudyGoal,
                    ),
                  );
              if (context.mounted) {
                Navigator.pop(context);
              }
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }
}
