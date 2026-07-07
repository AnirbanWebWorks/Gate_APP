import 'package:flutter/material.dart';

import '../utils/formatters.dart';
import 'glass_card.dart';

class MetricCard extends StatelessWidget {
  const MetricCard({
    super.key,
    required this.label,
    required this.value,
    required this.icon,
    this.caption,
  });

  final String label;
  final String value;
  final IconData icon;
  final String? caption;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            backgroundColor: scheme.primaryContainer,
            child: Icon(icon, color: scheme.onPrimaryContainer),
          ),
          const Spacer(),
          Text(value, style: textTheme.headlineSmall),
          const SizedBox(height: 4),
          Text(label, style: textTheme.titleMedium),
          if (caption != null) ...[
            const SizedBox(height: 4),
            Text(caption!, style: textTheme.bodySmall),
          ],
        ],
      ),
    );
  }
}
