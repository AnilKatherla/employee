import 'package:flutter/material.dart';

class TenantDashboardViewModel extends ChangeNotifier {
  bool isLoading = false;
  bool isCheckedIn = false;
  String checkInTime = '--:--';
  String checkOutTime = '--:--';
  String totalHours = '0h 0m';
  int visitsToday = 0;
  int ordersToday = 0;
  double distanceCovered = 0.0;
  String employeeName = 'Field Agent';
  String employeeRole = 'Employee';
  List<Map<String, dynamic>> recentActivities = [];

  // TODO: Replace with real API call
  Future<void> fetchDashboardData(BuildContext context) async {
    isLoading = true;
    notifyListeners();

    await Future.delayed(const Duration(milliseconds: 800)); // simulate API

    // Mock data — remove when API is ready
    employeeName = 'Dartin Raj';
    employeeRole = 'Field Agent';
    isCheckedIn = false;
    checkInTime = '09:15 AM';
    checkOutTime = '--:--';
    totalHours = '4h 32m';
    visitsToday = 3;
    ordersToday = 5;
    distanceCovered = 12.4;
    recentActivities = [
      {
        'type': 'visit',
        'title': 'Store Visit — Reliance Fresh',
        'subtitle': 'Completed at 11:30 AM',
        'icon': 'store',
        'time': '11:30 AM',
      },
      {
        'type': 'order',
        'title': 'Order Placed — #ORD1042',
        'subtitle': '3 items · ₹2,450',
        'icon': 'order',
        'time': '10:45 AM',
      },
      {
        'type': 'visit',
        'title': 'Store Visit — D-Mart',
        'subtitle': 'Completed at 10:10 AM',
        'icon': 'store',
        'time': '10:10 AM',
      },
      {
        'type': 'checkin',
        'title': 'Checked In',
        'subtitle': 'Day started at 09:15 AM',
        'icon': 'checkin',
        'time': '09:15 AM',
      },
    ];

    isLoading = false;
    notifyListeners();
  }

  // TODO: Connect to GPS background service
  Future<void> toggleCheckIn() async {
    isCheckedIn = !isCheckedIn;
    if (isCheckedIn) {
      final now = TimeOfDay.now();
      checkInTime =
          '${now.hourOfPeriod.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')} ${now.period.name.toUpperCase()}';
    } else {
      final now = TimeOfDay.now();
      checkOutTime =
          '${now.hourOfPeriod.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')} ${now.period.name.toUpperCase()}';
    }
    notifyListeners();
  }
}