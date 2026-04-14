import 'package:flutter/material.dart';
import 'package:saas/models/employee_profile_model.dart';
import 'package:saas/services/api_service.dart';

class EmployeeProfileViewModel extends ChangeNotifier {
  EmployeeProfileViewModel({ApiService? apiService})
      : _apiService = apiService ?? ApiService();

  final ApiService _apiService;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  bool _isSaving = false;
  bool get isSaving => _isSaving;

  String? _error;
  String? get error => _error;

  EmployeeData _employee = kEmployee;
  EmployeeData get employee => _employee;

  Future<void> fetchEmployeeProfile() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _employee = await _apiService.fetchEmployeeProfile();
    } catch (e) {
      _error = 'Failed to load profile';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<EmployeeData?> updateEmployeeProfile(
    BuildContext context,
    EmployeeData updated,
  ) async {
    _isSaving = true;
    _error = null;
    notifyListeners();

    try {
      final saved = await _apiService.updateEmployeeProfile(updated);
      _employee = saved;
      notifyListeners();

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Row(
            children: [
              Icon(
                Icons.check_circle_rounded,
                color: Color(0xFF10B981),
                size: 18,
              ),
              SizedBox(width: 10),
              Text(
                'Profile updated successfully',
                style: TextStyle(
                  color: Color(0xFFF1F5F9),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          backgroundColor: const Color(0xFF131C2B),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: const BorderSide(color: Color(0xFF10B981), width: 1),
          ),
          margin: const EdgeInsets.all(16),
          duration: const Duration(seconds: 3),
        ),
      );

      return saved;
    } catch (e) {
      _error = 'Failed to update profile';

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            _error ?? 'Update failed',
            style: const TextStyle(color: Colors.white),
          ),
          backgroundColor: const Color(0xFFEF4444),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          margin: const EdgeInsets.all(16),
        ),
      );

      return null;
    } finally {
      _isSaving = false;
      notifyListeners();
    }
  }
}

