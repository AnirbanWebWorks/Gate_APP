import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/app_providers.dart';
import '../../../core/utils/formatters.dart';

class MockTestsScreen extends ConsumerWidget {
  const MockTestsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(appControllerProvider).valueOrNull;
    if (state == null) {
      return const Center(child: CircularProgressIndicator());
    }
    return Scaffold(
      appBar: AppBar(title: const Text('Mock Test Module')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: state.mocks
            .map(
              (mock) => Card(
                child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(mock.title, style: Theme.of(context).textTheme.titleLarge),
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 10,
                        runSpacing: 10,
                        children: [
                          Chip(label: Text('Score ${mock.score.toStringAsFixed(1)}')),
                          Chip(label: Text('Accuracy ${formatPercent(mock.accuracy)}')),
                          Chip(label: Text('Negative ${mock.negativeMarks.toStringAsFixed(1)}')),
                          Chip(label: Text('Predicted AIR ${mock.rankPrediction}')),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Text(mock.timeAnalysis),
                      const SizedBox(height: 10),
                      Text('Weak areas: ${mock.weakAreas.join(', ')}'),
                      const SizedBox(height: 10),
                      const Text('Improvement suggestion: Review your mistake log within 24 hours and retest weak chapters inside the same week.'),
                    ],
                  ),
                ),
              ),
            )
            .toList(),
      ),
    );
  }
}
