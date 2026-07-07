import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/app_providers.dart';
import '../../../core/widgets/glass_card.dart';
import '../../../core/widgets/section_header.dart';

class AnalyticsScreen extends ConsumerWidget {
  const AnalyticsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(appControllerProvider).valueOrNull;
    if (state == null) {
      return const Center(child: CircularProgressIndicator());
    }
    final expectedScore = (state.mockScores.reduce((a, b) => a + b) / state.mockScores.length) + 8;
    final projectedAir = (1800 - (expectedScore * 14)).clamp(120, 1800).round();
    final weak = state.subjects.where((item) => item.completion < 0.5).map((item) => item.subject).join(', ');
    final strong = state.subjects.where((item) => item.completion >= 0.5).map((item) => item.subject).join(', ');

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const SectionHeader(title: 'Performance Analytics', subtitle: 'Daily to yearly trend tracking with prediction'),
          const SizedBox(height: 20),
          Wrap(
            spacing: 16,
            runSpacing: 16,
            children: [
              SizedBox(
                width: MediaQuery.sizeOf(context).width > 900 ? 500 : double.infinity,
                child: GlassCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Mock Score Trend'),
                      const SizedBox(height: 14),
                      SizedBox(
                        height: 220,
                        child: BarChart(
                          BarChartData(
                            gridData: const FlGridData(show: false),
                            titlesData: const FlTitlesData(show: false),
                            borderData: FlBorderData(show: false),
                            barGroups: state.mockScores
                                .asMap()
                                .entries
                                .map(
                                  (entry) => BarChartGroupData(
                                    x: entry.key,
                                    barRods: [
                                      BarChartRodData(
                                        toY: entry.value,
                                        width: 18,
                                        borderRadius: BorderRadius.circular(12),
                                        color: Theme.of(context).colorScheme.primary,
                                      ),
                                    ],
                                  ),
                                )
                                .toList(),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(
                width: MediaQuery.sizeOf(context).width > 900 ? 360 : double.infinity,
                child: GlassCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('AI Performance Predictor'),
                      const SizedBox(height: 14),
                      Text('Expected score: ${expectedScore.toStringAsFixed(1)}', style: Theme.of(context).textTheme.titleLarge),
                      Text('Estimated AIR: $projectedAir'),
                      const SizedBox(height: 10),
                      Text('Strong subjects: ${strong.isEmpty ? 'Developing' : strong}'),
                      Text('Weak subjects: ${weak.isEmpty ? 'None flagged' : weak}'),
                      const SizedBox(height: 10),
                      const Text('Probability of target score: 71%'),
                      const SizedBox(height: 10),
                      const Text('Weekly improvement suggestion: Increase timed practice in the weakest subject and reduce passive rereading.'),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
