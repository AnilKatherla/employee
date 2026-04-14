// ─────────────────────────────────────────────────────────────────────────────
//  MODEL
// ─────────────────────────────────────────────────────────────────────────────

enum TaskPriority { high, medium, low }
enum TaskStatus { pending, inProgress, delayed, completed }
enum TaskCategory { audit, retail, survey, finance }
enum TaskGroup { today, yesterday, thisWeek, thisMonth }

class TaskModel {
  final String id;
  final String title;
  final String storeName;
  final String address;
  final TaskCategory category;
  final TaskStatus status;
  final TaskPriority priority;
  final TaskGroup group;
  final double distanceKm;
  final int arrivalMins;

  const TaskModel({
    required this.id,
    required this.title,
    required this.storeName,
    required this.address,
    required this.category,
    required this.status,
    required this.priority,
    required this.group,
    required this.distanceKm,
    required this.arrivalMins,
  });

  String get categoryLabel {
    switch (category) {
      case TaskCategory.audit:   return 'AUDIT';
      case TaskCategory.retail:  return 'RETAIL';
      case TaskCategory.survey:  return 'SURVEY';
      case TaskCategory.finance: return 'FINANCE';
    }
  }

  String get statusLabel {
    switch (status) {
      case TaskStatus.pending:    return 'PENDING';
      case TaskStatus.inProgress: return 'IN PROGRESS';
      case TaskStatus.delayed:    return 'DELAYED';
      case TaskStatus.completed:  return 'COMPLETED';
    }
  }

  String get priorityLabel {
    switch (priority) {
      case TaskPriority.high:   return 'HIGH';
      case TaskPriority.medium: return 'MEDIUM';
      case TaskPriority.low:    return 'LOW';
    }
  }

  String get groupLabel {
    switch (group) {
      case TaskGroup.today:     return "TODAY'S MISSIONS";
      case TaskGroup.yesterday: return "YESTERDAY'S MISSIONS";
      case TaskGroup.thisWeek:  return "THIS WEEK'S MISSIONS";
      case TaskGroup.thisMonth: return "THIS MONTH'S MISSIONS";
    }
  }
}