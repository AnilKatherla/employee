enum EmployeeStatus { active, onDuty, onLeave, offline }

class EmployeeData {
  final String fullName;
  final String employeeId;
  final String role;
  final String department;
  final String email;
  final String phone;
  final String location;
  final String joinDate;
  final EmployeeStatus status;
  final String? avatarUrl;

  const EmployeeData({
    required this.fullName,
    required this.employeeId,
    required this.role,
    required this.department,
    required this.email,
    required this.phone,
    required this.location,
    required this.joinDate,
    required this.status,
    this.avatarUrl,
  });

  String get initials {
    final p = fullName.trim().split(' ');
    return p.length >= 2
        ? '${p[0][0]}${p[1][0]}'.toUpperCase()
        : p[0][0].toUpperCase();
  }

  EmployeeData copyWith({
    String? fullName,
    String? role,
    String? department,
    String? email,
    String? phone,
    String? location,
    EmployeeStatus? status,
    String? joinDate,
    String? employeeId,
    String? avatarUrl,
  }) {
    return EmployeeData(
      fullName: fullName ?? this.fullName,
      employeeId: employeeId ?? this.employeeId,
      role: role ?? this.role,
      department: department ?? this.department,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      location: location ?? this.location,
      joinDate: joinDate ?? this.joinDate,
      status: status ?? this.status,
      avatarUrl: avatarUrl ?? this.avatarUrl,
    );
  }
}

// Sample employee data used as the default state.
const kEmployee = EmployeeData(
  fullName: 'Arjun Mehta',
  employeeId: 'EMP-00421',
  role: 'Senior Sales Executive',
  department: 'Field Operations',
  email: 'arjun.mehta@reachall.in',
  phone: '+91 98765 43210',
  location: 'Mumbai, Maharashtra',
  joinDate: 'Jan 15, 2022',
  status: EmployeeStatus.active,
);

