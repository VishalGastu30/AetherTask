import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:intl/intl.dart';
import 'package:go_router/go_router.dart';
import '../models/task_model.dart';
import '../theme/app_colors.dart';
import 'status_chip.dart';

class TaskCard extends StatelessWidget {
  final Task task;
  final VoidCallback? onTap;
  final VoidCallback? onCompleteTap;
  final VoidCallback? onDeleteTap;

  const TaskCard({
    super.key,
    required this.task,
    this.onTap,
    this.onCompleteTap,
    this.onDeleteTap,
  });

  Color _getPriorityColor() {
    switch (task.priority) {
      case 'High':
        return AppColors.priorityHigh;
      case 'Low':
        return AppColors.priorityLow;
      case 'Mid':
      default:
        return AppColors.accentCopper;
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool isCompleted = task.status == 'Completed';

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        gradient: AppColors.cardGradient,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.borderSubtle, width: 1),
        boxShadow: const [
          BoxShadow(
            color: Colors.black38,
            blurRadius: 12,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap ?? () => context.push('/task-detail', extra: task),
          borderRadius: BorderRadius.circular(20),
          child: IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(
                  width: 3,
                  decoration: BoxDecoration(
                    color: _getPriorityColor(),
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(20),
                      bottomLeft: Radius.circular(20),
                    ),
                  ),
                ).animate().shimmer(duration: 1000.ms, color: Colors.white24),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        GestureDetector(
                          onTap: onCompleteTap,
                          child: Container(
                            width: 22,
                            height: 22,
                            margin: const EdgeInsets.only(right: 16, top: 2),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: isCompleted ? AppColors.accentCopper : Colors.transparent,
                              border: Border.all(
                                color: isCompleted ? AppColors.accentCopper : AppColors.borderSubtle,
                                width: 1.5,
                              ),
                            ),
                            child: isCompleted
                                ? const Icon(Icons.check, size: 14, color: AppColors.bgDeep)
                                    .animate().scale(duration: 200.ms, curve: Curves.easeOutBack)
                                : null,
                          ),
                        ),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                task.title,
                                style: TextStyle(
                                  color: AppColors.textPrimary.withValues(alpha: isCompleted ? 0.35 : 1.0),
                                  fontSize: 16,
                                  fontWeight: FontWeight.w500,
                                  decoration: isCompleted ? TextDecoration.lineThrough : null,
                                ),
                              ),
                              if (task.description.isNotEmpty) ...[
                                const SizedBox(height: 4),
                                Text(
                                  task.description,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    color: AppColors.textSecondary.withValues(alpha: isCompleted ? 0.35 : 1.0),
                                    fontSize: 13,
                                  ),
                                ),
                              ],
                              const SizedBox(height: 12),
                              Row(
                                children: [
                                  const Icon(Icons.calendar_today, size: 12, color: AppColors.textTertiary),
                                  const SizedBox(width: 6),
                                  Text(
                                    DateFormat('MMM dd, yyyy').format(task.date),
                                    style: const TextStyle(
                                      color: AppColors.textTertiary,
                                      fontSize: 12,
                                    ),
                                  ),
                                  const Spacer(),
                                  StatusChip(label: task.status),
                                ],
                              ),
                            ],
                          ),
                        ),
                        PopupMenuButton<String>(
                          icon: const Icon(Icons.more_vert, color: AppColors.textTertiary),
                          color: AppColors.bgCardAlt,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          onSelected: (value) {
                            if (value == 'edit') {
                              context.push('/edit-task', extra: task);
                            } else if (value == 'delete') {
                              onDeleteTap?.call();
                            }
                          },
                          itemBuilder: (context) => [
                            const PopupMenuItem(
                              value: 'edit',
                              child: Text('Edit', style: TextStyle(color: AppColors.textPrimary)),
                            ),
                            const PopupMenuItem(
                              value: 'delete',
                              child: Text('Delete', style: TextStyle(color: AppColors.priorityHigh)),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    ).animate().scale(begin: const Offset(0.98, 0.98), duration: 200.ms, curve: Curves.easeOut);
  }
}
