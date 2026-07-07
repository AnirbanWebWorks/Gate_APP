import 'package:intl/intl.dart';

String formatDate(DateTime date) => DateFormat('dd MMM yyyy').format(date);

String formatShortDate(DateTime date) => DateFormat('dd MMM').format(date);

String formatTime(DateTime date) => DateFormat('hh:mm a').format(date);

String formatHours(double hours) => '${hours.toStringAsFixed(hours.truncateToDouble() == hours ? 0 : 1)} hrs';

String formatPercent(double value) => '${(value * 100).round()}%';
