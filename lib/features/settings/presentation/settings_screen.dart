import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/app_providers.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(appControllerProvider).valueOrNull;
    if (state == null) {
      return const Center(child: CircularProgressIndicator());
    }
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const ListTile(title: Text('Backup'), subtitle: Text('Local persistence is active; connect cloud sync after Firebase setup.')),
          const ListTile(title: Text('Restore'), subtitle: Text('Restore from last local snapshot or attach remote restore later.')),
          const ListTile(title: Text('Export Data'), subtitle: Text('Export/import can be extended with file APIs in the next phase.')),
          const ListTile(title: Text('Language'), subtitle: Text('English ready; localization can be added via Flutter intl flow.')),
          const SizedBox(height: 16),
          SegmentedButton<ThemeMode>(
            segments: const [
              ButtonSegment(value: ThemeMode.system, label: Text('System')),
              ButtonSegment(value: ThemeMode.light, label: Text('Light')),
              ButtonSegment(value: ThemeMode.dark, label: Text('Dark')),
            ],
            selected: {state.themeMode},
            onSelectionChanged: (selection) => ref.read(appControllerProvider.notifier).updateTheme(selection.first),
          ),
          const SizedBox(height: 20),
          const ListTile(title: Text('Notifications'), subtitle: Text('Study, revision, mock, hydration, motivation, and sleep reminder hooks are planned in the notification service layer.')),
          const ListTile(title: Text('Privacy'), subtitle: Text('Keep AI keys out of the client and route live inference through a secure backend.')),
        ],
      ),
    );
  }
}
