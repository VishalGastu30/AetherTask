class AIPrioritization {
  final FocusTask focusTask;
  final List<PrioritizedTask> priorityOrder;
  final String insight;

  AIPrioritization({
    required this.focusTask,
    required this.priorityOrder,
    required this.insight,
  });

  factory AIPrioritization.fromJson(Map<String, dynamic> json) {
    return AIPrioritization(
      focusTask: FocusTask.fromJson(json['focusTask'] ?? {}),
      priorityOrder: (json['priorityOrder'] as List<dynamic>? ?? [])
          .map((e) => PrioritizedTask.fromJson(e as Map<String, dynamic>))
          .toList(),
      insight: json['insight'] ?? 'Focus on what matters most.',
    );
  }
}

class FocusTask {
  final String title;
  final String reason;

  FocusTask({
    required this.title,
    required this.reason,
  });

  factory FocusTask.fromJson(Map<String, dynamic> json) {
    return FocusTask(
      title: json['title'] ?? 'No tasks found',
      reason: json['reason'] ?? 'Take a break or add new tasks.',
    );
  }
}

class PrioritizedTask {
  final String title;
  final String urgency;
  final String action;

  PrioritizedTask({
    required this.title,
    required this.urgency,
    required this.action,
  });

  factory PrioritizedTask.fromJson(Map<String, dynamic> json) {
    return PrioritizedTask(
      title: json['title'] ?? 'Unknown Task',
      urgency: json['urgency'] ?? 'low',
      action: json['action'] ?? 'Review this task',
    );
  }
}
