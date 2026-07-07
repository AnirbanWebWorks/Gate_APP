import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/app_providers.dart';
import '../../../core/widgets/glass_card.dart';
import '../../../core/widgets/section_header.dart';

class PlannerScreen extends ConsumerStatefulWidget {
  const PlannerScreen({super.key});

  @override
  ConsumerState<PlannerScreen> createState() => _PlannerScreenState();
}

class _PlannerScreenState extends ConsumerState<PlannerScreen> {
  bool _reschedule = false;

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(appControllerProvider).valueOrNull;
    if (state == null) {
      return const Center(child: CircularProgressIndicator());
    }
    final plan = ref.watch(aiPlannerProvider).generatePlan(state, rescheduleMissedDay: _reschedule);
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Row(
            children: [
              Expanded(
                child: SectionHeader(
                  title: 'AI Study Planner',
                  subtitle: 'Daily, weekly, monthly, revision, and mock-test planning.',
                ),
              ),
              FilterChip(
                selected: _reschedule,
                label: const Text('Reschedule missed day'),
                onSelected: (value) => setState(() => _reschedule = value),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Wrap(
            spacing: 16,
            runSpacing: 16,
            children: [
              _PlanCard(title: 'Daily Plan', points: plan.daily),
              _PlanCard(title: 'Weekly Plan', points: plan.weekly),
              _PlanCard(title: 'Monthly Plan', points: plan.monthly),
              _PlanCard(title: 'Revision Plan', points: plan.revision),
              _PlanCard(title: 'Mock Test Schedule', points: plan.mockStrategy),
              _PlanCard(title: 'AI Suggestions', points: plan.suggestions),
            ],
          ),
        ],
      ),
    );
  }
}

class _PlanCard extends StatelessWidget {
  const _PlanCard({
    required this.title,
    required this.points,
  });

  final String title;
  final List<String> points;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: MediaQuery.sizeOf(context).width > 900 ? 420 : double.infinity,
      child: GlassCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 12),
            ...points.map((point) => Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Padding(
                        padding: EdgeInsets.only(top: 4),
                        child: Icon(Icons.circle, size: 8),
                      ),
                      const SizedBox(width: 10),
                      Expanded(child: Text(point)),
                    ],
                  ),
                )),
          ],
        ),
      ),
    );
  }
}
