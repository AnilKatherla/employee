import 'package:flutter/material.dart';
import 'package:saas/models/employee_activity_model.dart';
import 'package:saas/services/employee_activity_service.dart';

class EmployeeActivityViewModel extends ChangeNotifier {
  EmployeeActivityViewModel({EmployeeActivityService? service})
      : _service = service ?? EmployeeActivityService();

  final EmployeeActivityService _service;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _error;
  String? get error => _error;

  TimelineSection? _timelineSection;
  TimelineSection? get timelineSection => _timelineSection;

  Future<void> fetchTimelineHistory() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _timelineSection = await _service.fetchTimelineHistory();
    } catch (e) {
      _error = 'Failed to load activity log';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}

