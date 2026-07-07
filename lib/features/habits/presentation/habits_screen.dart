import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/app_providers.dart';

class HabitsScreen extends ConsumerWidget {
  const HabitsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(appControllerProvider).valueOrNull;
    if (state == null) {
      return const Center(child: CircularProgressIndicator());
    }
    return Scaffold(
      appBar: AppBar(title: const Text('Habit Tracker')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: state.habits
            .map(
              (habit) => Card(
                child: ListTile(
                  title: Text(habit.name),
                  subtitle: Text('${habit.progress}/${habit.target} ${habit.unit}'),
                  trailing: IconButton(
                    onPressed: () => ref.read(appControllerProvider.notifier).updateHabit(habit.name, habit.progress + 0.5),
                    icon: const Icon(Icons.add_circle_outline),
                  ),
                ),
              ),
            )
            .toList(),
      ),
    );
  }
}
