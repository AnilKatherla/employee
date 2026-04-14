// Domain models for the employee dashboard (MVVM).

enum TargetPriority { low, medium, high, critical }

class NextTargetModel {
  final String name;
  final String zone;
  final int travelMins;
  final double distanceKm;
  final TargetPriority priority;

  const NextTargetModel({
    required this.name,
    required this.zone,
    required this.travelMins,
    required this.distanceKm,
    required this.priority,
  });

  String get priorityLabel {
    switch (priority) {
      case TargetPriority.critical:
        return 'CRITICAL PRIORITY';
      case TargetPriority.high:
        return 'HIGH PRIORITY';
      case TargetPriority.medium:
        return 'MEDIUM PRIORITY';
      case TargetPriority.low:
        return 'LOW PRIORITY';
    }
  }
}

class FieldMasteryModel {
  final double efficiency;
  final double reliability;
  final double speed;
  final double accuracy;
  final double engagement;

  const FieldMasteryModel({
    required this.efficiency,
    required this.reliability,
    required this.speed,
    required this.accuracy,
    required this.engagement,
  });

  List<double> get values =>
      [efficiency, reliability, speed, accuracy, engagement];
}

/// Single row in the operational / activity log (employee dashboard).
class DashboardActivityItem {
  final String type;
  final String title;
  final String subtitle;
  final String time;

  const DashboardActivityItem({
    required this.type,
    required this.title,
    required this.subtitle,
    required this.time,
  });
}

/// Snapshot returned by [EmployeeDashboardService] (API or mock).
class EmployeeDashboardData {
  final String employeeName;
  final String employeeRole;
  final String employeeId;
  final bool isCheckedIn;
  final String checkInTime;
  final String checkOutTime;
  final String totalHours;
  final int visitsToday;
  final int ordersToday;
  final double distanceCovered;
  final double revenueWeekly;
  final int visitTarget;
  final int tasksDone;
  final int tasksTotal;
  final List<double> weeklyRevenue;
  final NextTargetModel nextTarget;
  final FieldMasteryModel fieldMastery;
  final List<DashboardActivityItem> recentActivities;

  const EmployeeDashboardData({
    required this.employeeName,
    required this.employeeRole,
    required this.employeeId,
    required this.isCheckedIn,
    required this.checkInTime,
    required this.checkOutTime,
    required this.totalHours,
    required this.visitsToday,
    required this.ordersToday,
    required this.distanceCovered,
    required this.revenueWeekly,
    required this.visitTarget,
    required this.tasksDone,
    required this.tasksTotal,
    required this.weeklyRevenue,
    required this.nextTarget,
    required this.fieldMastery,
    required this.recentActivities,
  });
}
