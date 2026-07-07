import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/app_providers.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/glass_card.dart';
import '../../../core/widgets/metric_card.dart';
import '../../../core/widgets/section_header.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(appControllerProvider).valueOrNull;
    final metrics = ref.watch(dashboardMetricsProvider);
    if (state == null || metrics == null) {
      return const Center(child: CircularProgressIndicator());
    }

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          SectionHeader(
            title: 'Welcome back, ${state.profile.name}',
            subtitle: '${state.profile.branch} preparation for ${state.profile.targetYear} is on track.',
            action: FilledButton.icon(
              onPressed: () => Scaffold.of(context).openDrawer(),
              icon: const Icon(Icons.menu),
              label: const Text('Modules'),
            ),
          ),
          const SizedBox(height: 20),
          GridView.count(
            crossAxisCount: MediaQuery.sizeOf(context).width > 900 ? 4 : 2,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            childAspectRatio: 1.15,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            children: [
              MetricCard(label: 'Today\'s Study', value: formatHours(metrics.todayHours), icon: Icons.timer_outlined),
              MetricCard(label: 'Daily Goal', value: formatHours(metrics.todayGoal), icon: Icons.flag_outlined),
              MetricCard(label: 'Current Streak', value: '${metrics.streak} days', icon: Icons.local_fire_department_outlined),
              MetricCard(label: 'Overall Progress', value: formatPercent(metrics.progress), icon: Icons.trending_up_outlined),
            ],
          ),
          const SizedBox(height: 20),
          Wrap(
            spacing: 16,
            runSpacing: 16,
            children: [
              SizedBox(
                width: MediaQuery.sizeOf(context).width > 900 ? 620 : double.infinity,
                child: GlassCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SectionHeader(title: 'Weekly Progress', subtitle: 'Study hours across the last seven days'),
                      const SizedBox(height: 20),
                      SizedBox(
                        height: 220,
                        child: LineChart(
                          LineChartData(
                            gridData: const FlGridData(show: false),
                            titlesData: const FlTitlesData(show: false),
                            borderData: FlBorderData(show: false),
                            lineBarsData: [
                              LineChartBarData(
                                isCurved: true,
                                color: Theme.of(context).colorScheme.primary,
                                barWidth: 4,
                                belowBarData: BarAreaData(
                                  show: true,
                                  color: Theme.of(context).colorScheme.primary.withOpacity(0.16),
                                ),
                                spots: state.studyHoursWeek
                                    .asMap()
                                    .entries
                                    .map((entry) => FlSpot(entry.key.toDouble(), entry.value))
                                    .toList(),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(
                width: MediaQuery.sizeOf(context).width > 900 ? 320 : double.infinity,
                child: GlassCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SectionHeader(title: 'Exam Countdown', subtitle: 'Time remaining to your target'),
                      const SizedBox(height: 24),
                      Text('${metrics.examCountdown}', style: Theme.of(context).textTheme.displaySmall),
                      const Text('days left'),
                      const SizedBox(height: 16),
                      LinearProgressIndicator(value: metrics.progress),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Wrap(
            spacing: 16,
            runSpacing: 16,
            children: [
              SizedBox(
                width: MediaQuery.sizeOf(context).width > 900 ? 440 : double.infinity,
                child: GlassCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SectionHeader(title: 'Subject Completion', subtitle: 'Progress by subject'),
                      const SizedBox(height: 12),
                      ...state.subjects.map(
                        (subject) => Padding(
                          padding: const EdgeInsets.symmetric(vertical: 8),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Expanded(child: Text(subject.subject)),
                                  Text(formatPercent(subject.completion)),
                                ],
                              ),
                              const SizedBox(height: 8),
                              LinearProgressIndicator(value: subject.completion),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(
                width: MediaQuery.sizeOf(context).width > 900 ? 500 : double.infinity,
                child: GlassCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SectionHeader(
                        title: 'Today\'s Radar',
                        subtitle: '${metrics.pendingTasks} tasks and ${metrics.dueRevisions} revisions need attention.',
                      ),
                      const SizedBox(height: 12),
                      ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: const Icon(Icons.auto_awesome_outlined),
                        title: const Text('AI Suggestions'),
                        subtitle: Text(state.quote),
                      ),
                      ...state.activities.take(4).map(
                            (item) => ListTile(
                              contentPadding: EdgeInsets.zero,
                              leading: const Icon(Icons.bolt_outlined),
                              title: Text(item.title),
                              subtitle: Text(formatTime(item.time)),
                            ),
                          ),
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
