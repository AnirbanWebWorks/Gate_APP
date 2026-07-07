import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/app_providers.dart';

class PomodoroScreen extends ConsumerStatefulWidget {
  const PomodoroScreen({super.key});

  @override
  ConsumerState<PomodoroScreen> createState() => _PomodoroScreenState();
}

class _PomodoroScreenState extends ConsumerState<PomodoroScreen> {
  int _secondsLeft = 25 * 60;
  Timer? _timer;
  String _label = 'Sprint';

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _start() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) async {
      if (_secondsLeft <= 1) {
        timer.cancel();
        await ref.read(appControllerProvider.notifier).completePomodoro(_label);
        setState(() => _secondsLeft = 0);
        return;
      }
      setState(() => _secondsLeft -= 1);
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(appControllerProvider).valueOrNull;
    if (state == null) {
      return const Center(child: CircularProgressIndicator());
    }
    final minutes = (_secondsLeft ~/ 60).toString().padLeft(2, '0');
    final seconds = (_secondsLeft % 60).toString().padLeft(2, '0');
    return Scaffold(
      appBar: AppBar(title: const Text('Pomodoro Timer')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text('$minutes:$seconds', style: Theme.of(context).textTheme.displayMedium, textAlign: TextAlign.center),
          const SizedBox(height: 18),
          Wrap(
            spacing: 10,
            children: [
              _presetChip('Sprint', 25),
              _presetChip('Focus', 50),
              _presetChip('Mock', 90),
            ],
          ),
          const SizedBox(height: 16),
          FilledButton(onPressed: _start, child: const Text('Start Session')),
          const SizedBox(height: 16),
          const ListTile(title: Text('Break reminder'), subtitle: Text('Take a 5-10 minute reset after each deep work block.')),
          const ListTile(title: Text('Focus music'), subtitle: Text('Connect a study playlist or white-noise provider.')),
          const SizedBox(height: 16),
          ...state.focusSessions.map(
            (session) => Card(
              child: ListTile(
                title: Text('${session.label} • ${session.minutes} min'),
                subtitle: Text('Completed ${session.completedCount} times'),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _presetChip(String label, int minutes) {
    return ChoiceChip(
      selected: _label == label,
      label: Text('$label • $minutes min'),
      onSelected: (_) {
        setState(() {
          _label = label;
          _secondsLeft = minutes * 60;
        });
      },
    );
  }
}
