import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/app_providers.dart';
import '../../../data/models/app_models.dart';

class TasksScreen extends ConsumerWidget {
  const TasksScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(appControllerProvider).valueOrNull;
    if (state == null) {
      return const Center(child: CircularProgressIndicator());
    }

    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        floatingActionButton: FloatingActionButton.extended(
          onPressed: () => _showAddTaskDialog(context, ref),
          label: const Text('Add Task'),
          icon: const Icon(Icons.add),
        ),
        body: ReorderableListView.builder(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 96),
          itemCount: state.tasks.length,
          onReorder: (oldIndex, newIndex) => ref.read(appControllerProvider.notifier).reorderTasks(oldIndex, newIndex),
          itemBuilder: (context, index) {
            final task = state.tasks[index];
            return Card(
              key: ValueKey(task.id),
              child: CheckboxListTile(
                value: task.completed,
                onChanged: (_) => ref.read(appControllerProvider.notifier).toggleTask(task.id),
                title: Text(task.title),
                subtitle: Text('${task.category} • ${task.priority.name.toUpperCase()}${task.recurring ? ' • Recurring' : ''}'),
                secondary: const Icon(Icons.drag_indicator),
              ),
            );
          },
        ),
      ),
    );
  }

  Future<void> _showAddTaskDialog(BuildContext context, WidgetRef ref) async {
    final controller = TextEditingController();
    TaskPriority priority = TaskPriority.medium;
    await showDialog<void>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('New Task'),
          content: StatefulBuilder(
            builder: (context, setState) => Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(controller: controller, decoration: const InputDecoration(labelText: 'Task title')),
                const SizedBox(height: 12),
                DropdownButtonFormField<TaskPriority>(
                  value: priority,
                  items: TaskPriority.values
                      .map((item) => DropdownMenuItem(value: item, child: Text(item.name.toUpperCase())))
                      .toList(),
                  onChanged: (value) => setState(() => priority = value ?? TaskPriority.medium),
                  decoration: const InputDecoration(labelText: 'Priority'),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
            FilledButton(
              onPressed: () async {
                if (controller.text.trim().isEmpty) {
                  return;
                }
                await ref.read(appControllerProvider.notifier).addTask(controller.text.trim(), priority);
                if (context.mounted) {
                  Navigator.pop(context);
                }
              },
              child: const Text('Save'),
            ),
          ],
        );
      },
    );
  }
}
