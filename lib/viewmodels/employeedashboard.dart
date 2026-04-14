import 'package:flutter/material.dart';
import 'package:saas/models/employee_dashboard_model.dart';
import 'package:saas/services/employee_dashboard_service.dart';

/// ViewModel for the employee dashboard (MVVM + Provider).
class EmployeeDashboardViewModel extends ChangeNotifier {
  EmployeeDashboardViewModel({EmployeeDashboardService? service})
      : _service = service ?? EmployeeDashboardService();

  final EmployeeDashboardService _service;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String _employeeName = '';
  String _employeeRole = 'Employee';
  String _employeeId = '';
  String get employeeName => _employeeName;
  String get employeeRole => _employeeRole;
  String get employeeId => _employeeId;

  bool _isCheckedIn = false;
  String _checkInTime = '--:--';
  String _checkOutTime = '--:--';
  String _totalHours = '0h 0m';
  bool get isCheckedIn => _isCheckedIn;
  String get checkInTime => _checkInTime;
  String get checkOutTime => _checkOutTime;
  String get totalHours => _totalHours;

  int _visitsToday = 0;
  int _ordersToday = 0;
  double _distanceCovered = 0.0;
  double _revenueWeekly = 84200;
  int _visitTarget = 15;
  int _tasksDone = 8;
  int _tasksTotal = 10;

  int get visitsToday => _visitsToday;
  int get ordersToday => _ordersToday;
  double get distanceCovered => _distanceCovered;
  double get revenueWeekly => _revenueWeekly;
  int get visitTarget => _visitTarget;
  int get tasksDone => _tasksDone;
  int get tasksTotal => _tasksTotal;

  NextTargetModel _nextTarget = const NextTargetModel(
    name: 'Global Tech Solutions HQ',
    zone: 'Sector 4, North Zone',
    travelMins: 18,
    distanceKm: 4.2,
    priority: TargetPriority.critical,
  );
  NextTargetModel get nextTarget => _nextTarget;

  List<DashboardActivityItem> _recentActivities = [];
  List<DashboardActivityItem> get recentActivities => _recentActivities;

  List<double> _weeklyRevenue = [];
  List<double> get weeklyRevenue => _weeklyRevenue;

  FieldMasteryModel _fieldMastery = const FieldMasteryModel(
    efficiency: 0.85,
    reliability: 0.70,
    speed: 0.75,
    accuracy: 0.65,
    engagement: 0.80,
  );
  FieldMasteryModel get fieldMastery => _fieldMastery;

  Future<void> fetchDashboardData(BuildContext context) async {
    _isLoading = true;
    notifyListeners();

    final data = await _service.fetchDashboard();
    _applyData(data);

    _isLoading = false;
    notifyListeners();
  }

  void _applyData(EmployeeDashboardData data) {
    _employeeName = data.employeeName;
    _employeeRole = data.employeeRole;
    _employeeId = data.employeeId;
    _isCheckedIn = data.isCheckedIn;
    _checkInTime = data.checkInTime;
    _checkOutTime = data.checkOutTime;
    _totalHours = data.totalHours;
    _visitsToday = data.visitsToday;
    _ordersToday = data.ordersToday;
    _distanceCovered = data.distanceCovered;
    _revenueWeekly = data.revenueWeekly;
    _visitTarget = data.visitTarget;
    _tasksDone = data.tasksDone;
    _tasksTotal = data.tasksTotal;
    _weeklyRevenue = List<double>.from(data.weeklyRevenue);
    _nextTarget = data.nextTarget;
    _fieldMastery = data.fieldMastery;
    _recentActivities = List<DashboardActivityItem>.from(data.recentActivities);
  }

  Future<void> toggleCheckIn() async {
    final now = TimeOfDay.now();
    final timeStr =
        '${now.hourOfPeriod.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')} ${now.period.name.toUpperCase()}';

    if (!_isCheckedIn) {
      _isCheckedIn = true;
      _checkInTime = timeStr;
      _checkOutTime = '--:--';
      _recentActivities = [
        DashboardActivityItem(
          type: 'checkin',
          title: 'Checked In',
          subtitle: 'GPS tracking started',
          time: timeStr,
        ),
        ..._recentActivities,
      ];
    } else {
      _isCheckedIn = false;
      _checkOutTime = timeStr;
      _recentActivities = [
        DashboardActivityItem(
          type: 'checkin',
          title: 'Checked Out',
          subtitle: 'GPS tracking stopped',
          time: timeStr,
        ),
        ..._recentActivities,
      ];
    }
    notifyListeners();
  }

  void reset() {
    _isLoading = false;
    _employeeName = '';
    _employeeRole = 'Employee';
    _employeeId = '';
    _isCheckedIn = false;
    _checkInTime = '--:--';
    _checkOutTime = '--:--';
    _totalHours = '0h 0m';
    _visitsToday = 0;
    _ordersToday = 0;
    _distanceCovered = 0.0;
    _revenueWeekly = 0;
    _recentActivities = [];
    _weeklyRevenue = [];
    notifyListeners();
  }
}
