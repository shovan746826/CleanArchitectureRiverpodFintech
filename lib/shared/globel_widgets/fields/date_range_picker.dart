import 'package:flutter/material.dart';
import 'package:new_clean_architecture_riverpod_fintech/core/theme/theme.dart';

class DateRangePicker extends StatelessWidget {
  final DateTime? fromDate;
  final DateTime? toDate;
  final VoidCallback onTapFromDate;
  final VoidCallback onTapToDate;
  final String fromLabel;
  final String toLabel;

  const DateRangePicker({
    super.key,
    required this.fromDate,
    required this.toDate,
    required this.onTapFromDate,
    required this.onTapToDate,
    this.fromLabel = 'From Date',
    this.toLabel = 'To Date',
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: DateField(
            label: fromLabel,
            value: fromDate,
            onTap: onTapFromDate,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: DateField(
            label: toLabel,
            value: toDate,
            onTap: onTapToDate,
          ),
        ),
      ],
    );
  }
}

class DateField extends StatelessWidget {
  final String label;
  final DateTime? value;
  final VoidCallback onTap;

  const DateField({
    super.key,
    required this.label,
    required this.value,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: theme.textTheme.bodySmall?.copyWith(
            color: AppColors.activeText,
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 6),
        InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(6),
          child: Container(
            height: 36,
            padding: const EdgeInsets.symmetric(horizontal: 10),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(6),
              border: Border.all(color: AppColors.borderColor),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.calendar_today_outlined,
                  size: 14,
                  color: AppColors.deactiveText,
                ),
                const SizedBox(width: 7),
                Text(
                  _formatDate(value),
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: AppColors.activeText,
                    fontWeight: FontWeight.w500,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  String _formatDate(DateTime? date) {
    if (date == null) return '--/--/----';
    final d = date.day.toString().padLeft(2, '0');
    final m = date.month.toString().padLeft(2, '0');
    final y = date.year.toString();
    return '$d/$m/$y';
  }
}
