import 'package:saas/services/api_service.dart';
import 'package:saas/models/employee_activity_model.dart';

class EmployeeActivityService {
  EmployeeActivityService({ApiService? apiService})
      : _apiService = apiService ?? ApiService();

  final ApiService _apiService;

  Future<TimelineSection> fetchTimelineHistory() {
    return _apiService.fetchEmployeeActivityLog();
  }
}

