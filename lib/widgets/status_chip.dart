import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class StatusChip extends StatelessWidget {
  final String label;
  final bool isPriority;

  const StatusChip({
    super.key,
    required this.label,
    this.isPriority = false,
  });

  Color _getColor() {
    if (isPriority) {
      switch (label) {
        case 'High':
          return AppColors.priorityHigh;
        case 'Mid':
          return AppColors.priorityMid;
        case 'Low':
        default:
          return AppColors.priorityLow;
      }
    } else {
      switch (label) {
        case 'Pending':
          return AppColors.statusPending;
        case 'In Progress':
          return AppColors.statusInProgress;
        case 'Completed':
        default:
          return AppColors.statusCompleted;
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final color = _getColor();
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color, width: 1),
      ),
      child: Text(
        label.toUpperCase(),
        style: TextStyle(
          color: color,
          fontSize: 11,
          fontWeight: FontWeight.bold,
          letterSpacing: 0.5,
        ),
      ),
    );
  }
}
