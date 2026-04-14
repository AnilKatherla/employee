
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:saas/theme/app_theme.dart';
import 'package:saas/viewmodels/trackingviewmodel.dart';
import 'package:saas/viewmodels/employee_task.dart';
import 'package:saas/viewmodels/employeedashboard.dart';
import 'package:saas/viewmodels/employee_profile_viewmodel.dart';
import 'package:saas/viewmodels/employee_activity_viewmodel.dart';
import 'package:saas/views/Splash%20screen.dart';
import 'package:saas/views/employee_order_screen.dart';
import 'package:saas/viewmodels/auth_viewmodel.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [

        ChangeNotifierProvider(create: (_) => AuthViewModel()),
        ChangeNotifierProvider(create: (_) => EmployeeDashboardViewModel()),
        ChangeNotifierProvider(create: (_) => EmployeeActivityViewModel()),
        ChangeNotifierProvider(create: (_) => EmployeeProfileViewModel()),
        ChangeNotifierProvider(create: (_) => TrackingViewModel()),
        ChangeNotifierProvider(create: (_) => OrdersViewModel()),
        ChangeNotifierProvider(create: (_) => TaskViewModel()),

      ],

      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'TrackForce',

        // ✅ PRODUCTION THEME
        theme: AppTheme.lightTheme,

        home: const SplashScreen(),
      ),
    );
  }
}