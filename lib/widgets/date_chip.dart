import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

/// "Today", "Yesterday" or the date, shown between days.
class DateChip extends StatelessWidget {
  const DateChip({super.key, required this.date});

  final DateTime date;

  String get _label {
    final now = DateTime.now();
    if (DateUtils.isSameDay(date, now)) return 'Today';
    if (DateUtils.isSameDay(date, DateTime(now.year, now.month, now.day - 1))) {
      return 'Yesterday';
    }
    return DateFormat('d MMM yyyy').format(date);
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 10),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        decoration: BoxDecoration(
          color: const Color(0xFFE8E0EB),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(_label, style: Theme.of(context).textTheme.labelSmall),
      ),
    );
  }
}
