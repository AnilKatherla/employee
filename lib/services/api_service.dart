import 'package:flutter/material.dart';

import '../models/employee_activity_model.dart';
import '../models/employee_profile_model.dart';

/// Simple API wrapper used by the ViewModels.
///
/// Replace the mock implementations with real HTTP calls later.
class ApiService {
  Future<EmployeeData> fetchEmployeeProfile() async {
    await Future.delayed(const Duration(milliseconds: 700));
    return kEmployee;
  }

  Future<TimelineSection> fetchEmployeeActivityLog() async {
    await Future.delayed(const Duration(milliseconds: 700));

    return TimelineSection(
      title: 'Timeline History',
      total: 1,
      entries: const [
        ActivityLogEntry(
          type: 'VISIT START',
          description: 'Started visit at ReatchAll Partner Store A',
          date: '3/20/2026',
          time: '02:01 PM',
          icon: Icons.store_outlined,
        ),
      ],
    );
  }

  Future<EmployeeData> updateEmployeeProfile(EmployeeData updated) async {
    await Future.delayed(const Duration(milliseconds: 800));
    return updated;
  }
}

