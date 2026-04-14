import 'package:saas/models/employee_dashboard_model.dart';

/// Loads employee dashboard data. Replace mock implementation with API calls.
class EmployeeDashboardService {
  Future<EmployeeDashboardData> fetchDashboard() async {
    await Future.delayed(const Duration(milliseconds: 800));

    return EmployeeDashboardData(
      employeeName: 'ReatchAll Employee',
      employeeRole: 'Employee',
      employeeId: 'EMP-001',
      isCheckedIn: false,
      checkInTime: '--:--',
      checkOutTime: '--:--',
      totalHours: '0h 0m',
      visitsToday: 0,
      ordersToday: 0,
      distanceCovered: 0.0,
      revenueWeekly: 84200,
      visitTarget: 15,
      tasksDone: 8,
      tasksTotal: 10,
      weeklyRevenue: [52000, 61000, 55000, 70000, 64000, 78000, 84200],
      nextTarget: const NextTargetModel(
        name: 'Global Tech Solutions HQ',
        zone: 'Sector 4, North Zone',
        travelMins: 18,
        distanceKm: 4.2,
        priority: TargetPriority.critical,
      ),
      fieldMastery: const FieldMasteryModel(
        efficiency: 0.85,
        reliability: 0.70,
        speed: 0.75,
        accuracy: 0.65,
        engagement: 0.80,
      ),
      recentActivities: const [
        DashboardActivityItem(
          type: 'checkin',
          title: 'Visit Start',
          subtitle: 'Started visit at ReatchAll Partner Store A',
          time: '02:01 PM',
        ),
        DashboardActivityItem(
          type: 'order',
          title: 'Order Placed',
          subtitle: 'New order #ORD-2847 submitted',
          time: '11:30 AM',
        ),
        DashboardActivityItem(
          type: 'visit',
          title: 'Store Visited',
          subtitle: 'Completed visit at Banjara Hills outlet',
          time: '10:15 AM',
        ),
      ],
    );
  }
}
