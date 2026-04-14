
// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:saas/viewmodels/employeedashboard.dart';
// import 'package:saas/views/Employee%20profile%20header.dart';
// import 'package:saas/views/employee_activity.dart';
// import 'package:saas/views/employee_order_screen.dart';
// import 'package:saas/views/employee_store_visit.dart';
// import 'package:saas/views/employee_task_screen.dart';
// import 'package:saas/models/employee_dashboard_model.dart';
// import 'login_screen.dart';

// // ─────────────────────────────────────────────────────────────────────────────
// //  SHARED COLOR PALETTE
// // ─────────────────────────────────────────────────────────────────────────────

// class _C {
//   _C._();
//   static const Color bg       = Color(0xFF0B0F1C);
//   static const Color card     = Color(0xFF111827);
//   static const Color cardDeep = Color(0xFF0F1A2E);
//   static const Color border   = Color(0xFF1E2D40);
//   static const Color cyan     = Color(0xFF38BDF8);
//   static const Color green    = Color(0xFF10B981);
//   static const Color purple   = Color(0xFF818CF8);
//   static const Color amber    = Color(0xFFF59E0B);
//   static const Color red      = Color(0xFFEF4444);
//   static const Color dim      = Color(0xFF5A6A8A);
//   static const Color dimDark  = Color(0xFF2E4060);
//   static const Color panelBg  = Color(0xFF1A2640);
//   static const Color panelBg2 = Color(0xFF1A2D40);
// }

// // ─────────────────────────────────────────────────────────────────────────────
// //  HELPER MODELS
// // ─────────────────────────────────────────────────────────────────────────────

// class _DrawerItem {
//   final IconData icon;
//   final String label;
//   final int index;
//   const _DrawerItem(this.icon, this.label, this.index);
// }

// // ─────────────────────────────────────────────────────────────────────────────
// //  EMPLOYEE DASHBOARD SCREEN
// // ─────────────────────────────────────────────────────────────────────────────

// class EmployeeDashboardScreen extends StatefulWidget {
//   const EmployeeDashboardScreen({super.key});

//   @override
//   State<EmployeeDashboardScreen> createState() =>
//       _EmployeeDashboardScreenState();
// }

// class _EmployeeDashboardScreenState extends State<EmployeeDashboardScreen>
//     with SingleTickerProviderStateMixin {
//   final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
//   int _selectedNavIndex = 0;
//   late AnimationController _fadeCtrl;
//   late Animation<double> _fadeAnim;

//   static const List<_DrawerItem> _drawerItems = [
//     _DrawerItem(Icons.dashboard_outlined,             'Dashboard',   0),
//     _DrawerItem(Icons.task_alt_outlined,              'My Tasks',    1),
//     _DrawerItem(Icons.store_mall_directory_outlined,  'My Visits',   2),
//     _DrawerItem(Icons.receipt_long_outlined,          'My Orders',   3),
//     // _DrawerItem(Icons.my_location_rounded,            'GPS Tracking',4),
//     // _DrawerItem(Icons.bar_chart_outlined,             'My Reports',  5),
//     _DrawerItem(Icons.history_outlined,               'Activity',    4),
//     _DrawerItem(Icons.person_outline_rounded,         'My Profile',  5),
//     // _DrawerItem(Icons.settings_outlined,              'Settings',    99),
//   ];

//   @override
//   void initState() {
//     super.initState();
//     _fadeCtrl = AnimationController(
//         vsync: this, duration: const Duration(milliseconds: 700));
//     _fadeAnim = CurvedAnimation(parent: _fadeCtrl, curve: Curves.easeOut);
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       Provider.of<EmployeeDashboardViewModel>(context, listen: false)
//           .fetchDashboardData(context)
//           .then((_) => _fadeCtrl.forward());
//     });
//   }

//   @override
//   void dispose() {
//     _fadeCtrl.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     final vm = Provider.of<EmployeeDashboardViewModel>(context);

//     return Scaffold(
//       key: _scaffoldKey,
//       backgroundColor: _C.bg,
//       drawer: _SideDrawer(
//         vm: vm,
//         accentColor: _C.cyan,
//         selectedIndex: _selectedNavIndex,
//         items: _drawerItems,
//         role: 'Employee',
//         roleIcon: Icons.person_outline_rounded,
//         onSelect: (i) {
//           if (i != 99) setState(() => _selectedNavIndex = i);
//           Navigator.pop(context);
//           switch (i) {
//     case 0:
//       // Dashboard (already current)
//       break;

//     case 1:
//       Navigator.push(
//         context,
//         MaterialPageRoute(builder: (_) => MyTasksScreen()),
//       );
//       break;
//       case 2:
//       Navigator.push(
//         context,
//         MaterialPageRoute(builder:(_)=> StoreVisitsPage()),
//       );
//       break;
//       case 3:
//       Navigator.push(
//         context,
//         MaterialPageRoute(builder:(_)=> OrdersDashboardScreen()),
//       );
//       break;
//       case 4:
//       Navigator.push(
//         context,
// MaterialPageRoute(builder: (_)=>ActivityLogScreen())
//       );
//       break;
//       case 5:
//       Navigator.push(
//         context,
//           MaterialPageRoute(builder: (_)=> EmployeeProfileScreen())
//       );
//       break;
//           }

//         },
//       ),
//       body: vm.isLoading
//           ? const Center(
//               child: CircularProgressIndicator(color: _C.cyan, strokeWidth: 2))
//           : FadeTransition(
//               opacity: _fadeAnim,
//               child: SafeArea(
//                 child: Column(
//                   children: [
//                     _TopBar(
//                       vm: vm,
//                       accentColor: _C.cyan,
//                       roleLabel: 'EMPLOYEE',
//                       onMenuTap: () =>
//                           _scaffoldKey.currentState?.openDrawer(),
//                     ),
//                     Expanded(
//                       child: RefreshIndicator(
//                         color: _C.cyan,
//                         backgroundColor: _C.card,
//                         onRefresh: () => vm.fetchDashboardData(context),
//                         child: SingleChildScrollView(
//                           physics: const AlwaysScrollableScrollPhysics(),
//                           padding: const EdgeInsets.fromLTRB(16, 14, 16, 90),
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               _HeroCheckInCard(
//                                 vm: vm,
//                                 accentColor: _C.cyan,
//                               ),
//                               const SizedBox(height: 16),
//                               _SectionHeader(title: "Today's Summary", color: _C.cyan),
//                               const SizedBox(height: 10),
//                               _TodaySummaryRow(vm: vm),
//                               const SizedBox(height: 16),
//                               _SectionHeader(title: 'Overview', color: _C.cyan),
//                               const SizedBox(height: 10),
//                               _OverviewChartRow(vm: vm),
//                               const SizedBox(height: 16),
//                               _SectionHeader(title: 'Performance', color: _C.cyan),
//                               const SizedBox(height: 10),
//                               _MetricCardsRow(vm: vm),
//                               const SizedBox(height: 16),
//                               _BottomCardsRow(vm: vm),
//                             ],
//                           ),
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//     );
//   }
// }

// // ─────────────────────────────────────────────────────────────────────────────
// //  TOP BAR  (fixed: hamburger → logo painter → TrackForce title, no overflow)
// // ─────────────────────────────────────────────────────────────────────────────

// class _TopBar extends StatelessWidget {
//   final EmployeeDashboardViewModel vm;
//   final Color accentColor;
//   final String roleLabel;
//   final VoidCallback onMenuTap;

//   const _TopBar({
//     required this.vm,
//     required this.accentColor,
//     required this.roleLabel,
//     required this.onMenuTap,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
//       decoration: const BoxDecoration(
//         color: _C.bg,
//         border: Border(bottom: BorderSide(color: _C.border, width: 0.8)),
//       ),
//       child: Row(
//         children: [
//           // Hamburger menu button
//           GestureDetector(
//             onTap: onMenuTap,
//             child: Container(
//               width: 38, height: 38,
//               decoration: BoxDecoration(
//                 color: _C.card,
//                 borderRadius: BorderRadius.circular(10),
//                 border: Border.all(color: _C.border),
//               ),
//               child: const Icon(Icons.menu_rounded, color: _C.dim, size: 18),
//             ),
//           ),
//           const SizedBox(width: 10),
//           // Logo painter + TrackForce title
//           Container(
//             width: 26, height: 26,
//             child: CustomPaint(painter: _LogoPainter()),
//           ),
//           const SizedBox(width: 6),
//           const Text(
//             'TrackForce',
//             style: TextStyle(
//               color: Colors.white,
//               fontSize: 15,
//               fontWeight: FontWeight.w800,
//               letterSpacing: -0.3,
//             ),
//           ),
//           const Spacer(),
//           // Notification bell
//           Stack(
//             clipBehavior: Clip.none,
//             children: [
//               _IconBtn(icon: Icons.notifications_outlined),
//               Positioned(
//                 top: -2, right: -2,
//                 child: Container(
//                   width: 16, height: 16,
//                   decoration: BoxDecoration(
//                     color: accentColor,
//                     shape: BoxShape.circle,
//                     border: Border.all(color: _C.bg, width: 1.5),
//                   ),
//                   alignment: Alignment.center,
//                   child: const Text('14',
//                       style: TextStyle(
//                           color: Colors.white,
//                           fontSize: 7,
//                           fontWeight: FontWeight.w800)),
//                 ),
//               ),
//             ],
//           ),
//           const SizedBox(width: 8),
//           // Avatar / profile initial
//           Container(
//             width: 36, height: 36,
//             decoration: BoxDecoration(
//               shape: BoxShape.circle,
//               gradient: LinearGradient(
//                 colors: [accentColor.withOpacity(0.8), accentColor],
//               ),
//             ),
//             alignment: Alignment.center,
//             child: Text(
//               vm.employeeName.isNotEmpty
//                   ? vm.employeeName[0].toUpperCase()
//                   : 'E',
//               style: const TextStyle(
//                 color: Colors.white,
//                 fontWeight: FontWeight.w800,
//                 fontSize: 15,
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// // ─────────────────────────────────────────────────────────────────────────────
// //  HERO CHECK-IN CARD  (matches screenshot exactly)
// // ─────────────────────────────────────────────────────────────────────────────

// class _HeroCheckInCard extends StatelessWidget {
//   final EmployeeDashboardViewModel vm;
//   final Color accentColor;

//   const _HeroCheckInCard({
//     required this.vm,
//     required this.accentColor,
//   });

//   String _greeting() {
//     final h = DateTime.now().hour;
//     if (h < 12) return 'Good Morning';
//     if (h < 17) return 'Good Afternoon';
//     return 'Good Evening';
//   }

//   @override
//   Widget build(BuildContext context) {
//     final isOnline = vm.isCheckedIn;

//     return Container(
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         color: _C.card,
//         borderRadius: BorderRadius.circular(18),
//         border: Border.all(
//           color: isOnline ? _C.green.withOpacity(0.4) : _C.red.withOpacity(0.35),
//           width: 1.2,
//         ),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           // Greeting row
//           Row(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       '${_greeting()},',
//                       style: const TextStyle(
//                         color: _C.dim,
//                         fontSize: 13,
//                         fontWeight: FontWeight.w400,
//                       ),
//                     ),
//                     const SizedBox(height: 2),
//                     ShaderMask(
//                       shaderCallback: (bounds) => LinearGradient(
//                         colors: [accentColor, accentColor.withOpacity(0.7)],
//                       ).createShader(bounds),
//                       child: Text(
//                         vm.employeeName.isNotEmpty ? vm.employeeName : 'Employee',
//                         style: const TextStyle(
//                           color: Colors.white,
//                           fontSize: 20,
//                           fontWeight: FontWeight.w700,
//                           height: 1.15,
//                           letterSpacing: -0.3,
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//               // Online / Offline badge
//               Container(
//                 padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
//                 decoration: BoxDecoration(
//                   color: isOnline
//                       ? _C.green.withOpacity(0.12)
//                       : _C.red.withOpacity(0.12),
//                   borderRadius: BorderRadius.circular(20),
//                   border: Border.all(
//                     color: isOnline
//                         ? _C.green.withOpacity(0.4)
//                         : _C.red.withOpacity(0.4),
//                   ),
//                 ),
//                 child: Row(
//                   mainAxisSize: MainAxisSize.min,
//                   children: [
//                     Container(
//                       width: 7, height: 7,
//                       decoration: BoxDecoration(
//                         shape: BoxShape.circle,
//                         color: isOnline ? _C.green : _C.red,
//                       ),
//                     ),
//                     const SizedBox(width: 6),
//                     Text(
//                       isOnline ? 'Online' : 'Offline',
//                       style: TextStyle(
//                         color: isOnline ? _C.green : _C.red,
//                         fontSize: 11,
//                         fontWeight: FontWeight.w600,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           ),

//           const SizedBox(height: 14),
//           const Divider(color: _C.border, height: 1),
//           const SizedBox(height: 14),

//           // Check In / Check Out / Hours row
//           Row(
//             children: [
//               // Check In
//               Expanded(
//                 child: _TimeBox(
//                   icon: Icons.login_rounded,
//                   iconColor: _C.cyan,
//                   label: 'Check In',
//                   value: vm.isCheckedIn ? '09:15 AM' : '--:--',
//                   valueColor: _C.cyan,
//                   bgColor: _C.panelBg,
//                 ),
//               ),
//               const SizedBox(width: 10),
//               // Check Out
//               Expanded(
//                 child: _TimeBox(
//                   icon: Icons.logout_rounded,
//                   iconColor: _C.dim,
//                   label: 'Check Out',
//                   value: '--:--',
//                   valueColor: _C.dim,
//                   bgColor: _C.panelBg,
//                 ),
//               ),
//               const SizedBox(width: 10),
//               // Hours
//               Expanded(
//                 child: _TimeBox(
//                   icon: Icons.timer_outlined,
//                   iconColor: _C.green,
//                   label: 'Hours',
//                   value: vm.isCheckedIn ? '4h 32m' : '0h 00m',
//                   valueColor: _C.green,
//                   bgColor: _C.green.withOpacity(0.08),
//                   borderColor: _C.green.withOpacity(0.25),
//                 ),
//               ),
//             ],
//           ),

//           const SizedBox(height: 16),

//           // Big CHECK IN / CHECK OUT button
//           GestureDetector(
//             onTap: () => vm.toggleCheckIn(),
//             child: Container(
//               width: double.infinity,
//               height: 48,
//               decoration: BoxDecoration(
//                 gradient: LinearGradient(
//                   colors: vm.isCheckedIn
//                       ? [const Color(0xFF059669), const Color(0xFF10B981)]
//                       : [const Color(0xFF059669), const Color(0xFF34D399)],
//                   begin: Alignment.centerLeft,
//                   end: Alignment.centerRight,
//                 ),
//                 borderRadius: BorderRadius.circular(14),
//                 boxShadow: [
//                   BoxShadow(
//                     color: _C.green.withOpacity(0.35),
//                     blurRadius: 16,
//                     offset: const Offset(0, 4),
//                   ),
//                 ],
//               ),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   Container(
//                     width: 26, height: 26,
//                     decoration: BoxDecoration(
//                       color: Colors.white.withOpacity(0.2),
//                       shape: BoxShape.circle,
//                     ),
//                     child: const Icon(
//                       Icons.play_arrow_rounded,
//                       color: Colors.white,
//                       size: 16,
//                     ),
//                   ),
//                   const SizedBox(width: 10),
//                   Text(
//                     vm.isCheckedIn ? 'CHECK OUT' : 'CHECK IN',
//                     style: const TextStyle(
//                       color: Colors.white,
//                       fontSize: 14,
//                       fontWeight: FontWeight.w700,
//                       letterSpacing: 1.8,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// /// Small time display box (Check In / Check Out / Hours)
// class _TimeBox extends StatelessWidget {
//   final IconData icon;
//   final Color iconColor;
//   final String label;
//   final String value;
//   final Color valueColor;
//   final Color bgColor;
//   final Color? borderColor;

//   const _TimeBox({
//     required this.icon,
//     required this.iconColor,
//     required this.label,
//     required this.value,
//     required this.valueColor,
//     required this.bgColor,
//     this.borderColor,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
//       decoration: BoxDecoration(
//         color: bgColor,
//         borderRadius: BorderRadius.circular(12),
//         border: Border.all(
//           color: borderColor ?? _C.border,
//           width: 1,
//         ),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.center,
//         children: [
//           Icon(icon, color: iconColor, size: 16),
//           const SizedBox(height: 5),
//           Text(
//             value,
//             style: TextStyle(
//               color: valueColor,
//               fontSize: 12,
//               fontWeight: FontWeight.w700,
//               letterSpacing: 0.2,
//             ),
//           ),
//           const SizedBox(height: 2),
//           Text(
//             label,
//             style: const TextStyle(
//               color: _C.dim,
//               fontSize: 9,
//               fontWeight: FontWeight.w400,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// // ─────────────────────────────────────────────────────────────────────────────
// //  SECTION HEADER
// // ─────────────────────────────────────────────────────────────────────────────

// class _SectionHeader extends StatelessWidget {
//   final String title;
//   final Color color;
//   const _SectionHeader({required this.title, required this.color});

//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       children: [
//         Container(
//             width: 3, height: 14,
//             decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(2))),
//         const SizedBox(width: 8),
//         Text(title,
//             style: const TextStyle(
//                 color: Color(0xFFB0BEC5),
//                 fontSize: 12,
//                 fontWeight: FontWeight.w700,
//                 letterSpacing: 0.8)),
//       ],
//     );
//   }
// }

// // ─────────────────────────────────────────────────────────────────────────────
// //  TODAY'S SUMMARY ROW
// // ─────────────────────────────────────────────────────────────────────────────

// class _TodaySummaryRow extends StatelessWidget {
//   final EmployeeDashboardViewModel vm;
//   const _TodaySummaryRow({required this.vm});

//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       children: [
//         Expanded(
//           child: _SummaryCard(
//             label: 'Visits Today',
//             value: '${vm.visitsToday}',
//             color: _C.cyan,
//             iconPainter: _VisitIconPainter(),
//             trend: '+2 from yesterday',
//             trendUp: true,
//           ),
//         ),
//         const SizedBox(width: 12),
//         Expanded(
//           child: _SummaryCard(
//             label: 'Orders Today',
//             value: '${vm.ordersToday}',
//             color: _C.purple,
//             iconPainter: _OrderIconPainter(),
//             trend: 'Pending: 3',
//             trendUp: false,
//           ),
//         ),
//       ],
//     );
//   }
// }

// class _SummaryCard extends StatelessWidget {
//   final String label, value, trend;
//   final Color color;
//   final CustomPainter iconPainter;
//   final bool trendUp;

//   const _SummaryCard({
//     required this.label,
//     required this.value,
//     required this.color,
//     required this.iconPainter,
//     required this.trend,
//     required this.trendUp,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         color: _C.card,
//         borderRadius: BorderRadius.circular(18),
//         border: Border.all(color: color.withOpacity(0.25)),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Container(
//                 width: 36, height: 36,
//                 decoration: BoxDecoration(
//                   color: color.withOpacity(0.1),
//                   borderRadius: BorderRadius.circular(10),
//                   border: Border.all(color: color.withOpacity(0.2)),
//                 ),
//                 child: CustomPaint(painter: iconPainter),
//               ),
//               Flexible(
//                 child: Container(
//                   padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
//                   decoration: BoxDecoration(
//                     color: (trendUp ? _C.green : _C.amber).withOpacity(0.1),
//                     borderRadius: BorderRadius.circular(10),
//                     border: Border.all(
//                         color: (trendUp ? _C.green : _C.amber).withOpacity(0.3)),
//                   ),
//                   child: Row(
//                     mainAxisSize: MainAxisSize.min,
//                     children: [
//                       Icon(
//                         trendUp ? Icons.trending_up_rounded : Icons.pending_outlined,
//                         color: trendUp ? _C.green : _C.amber,
//                         size: 10,
//                       ),
//                       const SizedBox(width: 3),
//                       Flexible(
//                         child: Text(trend,
//                             style: TextStyle(
//                                 color: trendUp ? _C.green : _C.amber,
//                                 fontSize: 8,
//                                 fontWeight: FontWeight.w700),
//                             overflow: TextOverflow.ellipsis),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             ],
//           ),
//           const SizedBox(height: 10),
//           Text(value,
//               style: TextStyle(
//                   color: color, fontSize: 26, fontWeight: FontWeight.w700, height: 1)),
//           const SizedBox(height: 3),
//           Text(label,
//               style: const TextStyle(
//                   color: _C.dim,
//                   fontSize: 10,
//                   fontWeight: FontWeight.w500,
//                   letterSpacing: 0.2)),
//           const SizedBox(height: 10),
//           ClipRRect(
//             borderRadius: BorderRadius.circular(4),
//             child: LinearProgressIndicator(
//               value: 0.6,
//               backgroundColor: color.withOpacity(0.1),
//               valueColor: AlwaysStoppedAnimation<Color>(color),
//               minHeight: 3,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// // ─────────────────────────────────────────────────────────────────────────────
// //  OVERVIEW CHART ROW
// // ─────────────────────────────────────────────────────────────────────────────

// class _OverviewChartRow extends StatelessWidget {
//   final EmployeeDashboardViewModel vm;
//   const _OverviewChartRow({required this.vm});

//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       children: [
//         Expanded(
//           child: _ChartCard(
//             title: 'NEXT ORDERS',
//             subtitle: 'Pending: 3 · Scheduled: 2',
//             value: '5 total',
//             color: _C.purple,
//             iconPainter: _PendingOrderIconPainter(),
//             chartColor: _C.purple,
//           ),
//         ),
//         const SizedBox(width: 10),
//         Expanded(
//           child: _ChartCard(
//             title: 'NEXT REVENUE',
//             subtitle: 'Current Potential',
//             value: '₹84,200',
//             color: _C.green,
//             iconPainter: _RevenueIconPainter(),
//             chartColor: _C.green,
//           ),
//         ),
//       ],
//     );
//   }
// }

// class _ChartCard extends StatelessWidget {
//   final String title, subtitle, value;
//   final Color color, chartColor;
//   final CustomPainter iconPainter;

//   const _ChartCard({
//     required this.title,
//     required this.subtitle,
//     required this.value,
//     required this.color,
//     required this.iconPainter,
//     required this.chartColor,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.all(14),
//       decoration: BoxDecoration(
//         color: _C.card,
//         borderRadius: BorderRadius.circular(16),
//         border: Border.all(color: color.withOpacity(0.2)),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Row(
//             children: [
//               Container(
//                 width: 34, height: 34,
//                 decoration: BoxDecoration(
//                   color: color.withOpacity(0.12),
//                   borderRadius: BorderRadius.circular(10),
//                   border: Border.all(color: color.withOpacity(0.25)),
//                 ),
//                 child: CustomPaint(painter: iconPainter),
//               ),
//               const SizedBox(width: 8),
//               Expanded(
//                 child: Text(title,
//                     style: TextStyle(
//                         color: color,
//                         fontSize: 9,
//                         fontWeight: FontWeight.w800,
//                         letterSpacing: 0.8)),
//               ),
//             ],
//           ),
//           const SizedBox(height: 8),
//           Text(value,
//               style: const TextStyle(
//                   color: Colors.white,
//                   fontSize: 15,
//                   fontWeight: FontWeight.w800)),
//           Text(subtitle,
//               style: const TextStyle(
//                   color: _C.dim, fontSize: 8, height: 1.5)),
//           const SizedBox(height: 8),
//           SizedBox(
//             height: 40,
//             child: CustomPaint(
//               painter: _MiniSparklinePainter(color: chartColor),
//               size: Size.infinite,
//             ),
//           ),
//           const SizedBox(height: 6),
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: ['S', 'M', 'W', 'T', 'F', 'S', 'S']
//                 .map((d) => Text(d,
//                     style: const TextStyle(color: _C.dim, fontSize: 7)))
//                 .toList(),
//           ),
//         ],
//       ),
//     );
//   }
// }

// // ─────────────────────────────────────────────────────────────────────────────
// //  METRIC CARDS ROW
// // ─────────────────────────────────────────────────────────────────────────────

// class _MetricCardsRow extends StatelessWidget {
//   final EmployeeDashboardViewModel vm;
//   const _MetricCardsRow({required this.vm});

//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         const Expanded(child: _FieldMasteryCard()),
//         const SizedBox(width: 10),
//         Expanded(child: _PerformanceCard(vm: vm)),
//       ],
//     );
//   }
// }

// class _FieldMasteryCard extends StatelessWidget {
//   const _FieldMasteryCard();

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.all(14),
//       decoration: BoxDecoration(
//         color: _C.card,
//         borderRadius: BorderRadius.circular(18),
//         border: Border.all(color: _C.border),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Container(
//             width: 38, height: 38,
//             decoration: BoxDecoration(
//               color: _C.panelBg2,
//               borderRadius: BorderRadius.circular(10),
//             ),
//             child: CustomPaint(painter: _FieldMasteryIconPainter()),
//           ),
//           const SizedBox(height: 10),
//           const Text('Field Mastery',
//               style: TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w800)),
//           const Text('CAPABILITIES',
//               style: TextStyle(color: _C.dim, fontSize: 8, letterSpacing: 1)),
//           const SizedBox(height: 12),
//           SizedBox(
//             height: 96,
//             child: CustomPaint(
//                 painter: _RadarChartPainter(color: _C.cyan), size: Size.infinite),
//           ),
//         ],
//       ),
//     );
//   }
// }

// class _PerformanceCard extends StatelessWidget {
//   final EmployeeDashboardViewModel vm;
//   const _PerformanceCard({required this.vm});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.all(14),
//       decoration: BoxDecoration(
//         color: _C.card,
//         borderRadius: BorderRadius.circular(18),
//         border: Border.all(color: _C.border),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Container(
//             width: 38, height: 38,
//             decoration: BoxDecoration(
//               color: _C.panelBg2,
//               borderRadius: BorderRadius.circular(10),
//             ),
//             child: CustomPaint(painter: _PerformanceIconPainter()),
//           ),
//           const SizedBox(height: 10),
//           const Text('Performance',
//               style: TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w800)),
//           const Text('DAILY OVERVIEW',
//               style: TextStyle(color: _C.dim, fontSize: 8, letterSpacing: 1)),
//           const SizedBox(height: 14),
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//             children: [
//               _RingChart(
//                   value: (vm.visitsToday / vm.visitTarget.toDouble())
//                       .clamp(0.0, 1.0),
//                   color: _C.cyan,
//                   label: 'VISITS',
//                   current: vm.visitsToday,
//                   total: vm.visitTarget),
//               _RingChart(
//                   value: vm.tasksTotal > 0
//                       ? (vm.tasksDone / vm.tasksTotal).clamp(0.0, 1.0)
//                       : 0.0,
//                   color: _C.green,
//                   label: 'TASKS',
//                   current: vm.tasksDone,
//                   total: vm.tasksTotal),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
// }

// // ─────────────────────────────────────────────────────────────────────────────
// //  BOTTOM CARDS ROW
// // ─────────────────────────────────────────────────────────────────────────────

// class _BottomCardsRow extends StatelessWidget {
//   final EmployeeDashboardViewModel vm;
//   const _BottomCardsRow({required this.vm});

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         const _NextTargetCard(),
//         const SizedBox(height: 12),
//         _OperationalLogCard(activities: vm.recentActivities),
//       ],
//     );
//   }
// }

// class _NextTargetCard extends StatelessWidget {
//   const _NextTargetCard();

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         color: _C.card,
//         borderRadius: BorderRadius.circular(18),
//         border: Border.all(color: _C.border),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Row(
//             children: [
//               Container(
//                 width: 32, height: 32,
//                 decoration: BoxDecoration(
//                   color: _C.cyan.withOpacity(0.1),
//                   borderRadius: BorderRadius.circular(8),
//                   border: Border.all(color: _C.cyan.withOpacity(0.3)),
//                 ),
//                 child: CustomPaint(painter: _TargetIconPainter()),
//               ),
//               const SizedBox(width: 10),
//               const Expanded(
//                 child: Text('Next Target',
//                     style: TextStyle(
//                         color: Colors.white, fontSize: 13, fontWeight: FontWeight.w700)),
//               ),
//               Container(
//                 padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
//                 decoration: BoxDecoration(
//                   color: _C.red.withOpacity(0.1),
//                   borderRadius: BorderRadius.circular(12),
//                   border: Border.all(color: _C.red.withOpacity(0.4)),
//                 ),
//                 child: const Text('CRITICAL',
//                     style: TextStyle(
//                         color: _C.red,
//                         fontSize: 7,
//                         fontWeight: FontWeight.w700,
//                         letterSpacing: 0.5)),
//               ),
//             ],
//           ),
//           const SizedBox(height: 14),
//           Row(
//             children: [
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     const Text('Global Tech\nSolutions HQ',
//                         style: TextStyle(
//                             color: Colors.white,
//                             fontSize: 16,
//                             fontWeight: FontWeight.w800,
//                             height: 1.2)),
//                     const SizedBox(height: 6),
//                     Row(
//                       children: [
//                         Container(
//                           width: 16, height: 16,
//                           decoration: BoxDecoration(
//                             color: _C.dim.withOpacity(0.15),
//                             borderRadius: BorderRadius.circular(4),
//                           ),
//                           child: CustomPaint(painter: _LocationPinPainter()),
//                         ),
//                         const SizedBox(width: 5),
//                         const Flexible(
//                           child: Text('SECTOR 4, NORTH ZONE',
//                               style: TextStyle(
//                                   color: _C.dim,
//                                   fontSize: 9,
//                                   letterSpacing: 0.8,
//                                   fontWeight: FontWeight.w600),
//                               overflow: TextOverflow.ellipsis),
//                         ),
//                       ],
//                     ),
//                     const SizedBox(height: 14),
//                     Row(
//                       children: [
//                         _TravelChip(
//                           icon: CustomPaint(painter: _ClockIconPainter(), child: const SizedBox(width: 14, height: 14)),
//                           label: 'TRAVEL',
//                           value: '18 mins',
//                         ),
//                         const SizedBox(width: 18),
//                         _TravelChip(
//                           icon: CustomPaint(painter: _RouteIconPainter(), child: const SizedBox(width: 14, height: 14)),
//                           label: 'DISTANCE',
//                           value: '4.2 km',
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),
//               const SizedBox(width: 12),
//               Stack(
//                 children: [
//                   Container(
//                     width: 110, height: 100,
//                     decoration: BoxDecoration(
//                       color: _C.cardDeep,
//                       borderRadius: BorderRadius.circular(12),
//                       border: Border.all(color: _C.border),
//                     ),
//                     child: ClipRRect(
//                       borderRadius: BorderRadius.circular(12),
//                       child: CustomPaint(
//                           painter: _MapDotLinePainter(), size: Size.infinite),
//                     ),
//                   ),
//                   Positioned(
//                     bottom: 6, right: 0, left: 0,
//                     child: Center(
//                       child: Container(
//                         padding: const EdgeInsets.symmetric(
//                             horizontal: 7, vertical: 3),
//                         decoration: BoxDecoration(
//                           color: _C.panelBg,
//                           borderRadius: BorderRadius.circular(6),
//                           border: Border.all(color: _C.border),
//                         ),
//                         child: const Text('TAP TO VIEW',
//                             style: TextStyle(
//                                 color: _C.dim,
//                                 fontSize: 7,
//                                 fontWeight: FontWeight.w700,
//                                 letterSpacing: 0.5)),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
// }

// class _TravelChip extends StatelessWidget {
//   final Widget icon;
//   final String label, value;
//   const _TravelChip(
//       {required this.icon, required this.label, required this.value});

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Row(
//           children: [
//             icon,
//             const SizedBox(width: 4),
//             Text(label,
//                 style: const TextStyle(
//                     color: _C.dim, fontSize: 8, letterSpacing: 0.8)),
//           ],
//         ),
//         const SizedBox(height: 2),
//         Text(value,
//             style: const TextStyle(
//                 color: Colors.white,
//                 fontSize: 13,
//                 fontWeight: FontWeight.w800)),
//       ],
//     );
//   }
// }

// class _OperationalLogCard extends StatelessWidget {
//   final List<DashboardActivityItem> activities;
//   const _OperationalLogCard({required this.activities});

//   @override
//   Widget build(BuildContext context) {
//     final List<DashboardActivityItem> entries = activities.isNotEmpty
//         ? activities
//         : const [
//             DashboardActivityItem(
//               type: 'checkin',
//               title: 'Visit Start',
//               subtitle: 'Started visit at ReatchAll Partner Store A',
//               time: '02:01 PM',
//             ),
//           ];

//     return Container(
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         color: _C.card,
//         borderRadius: BorderRadius.circular(18),
//         border: Border.all(color: _C.border),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Row(
//             children: [
//               Container(
//                 width: 30, height: 30,
//                 decoration: BoxDecoration(
//                   color: _C.cyan.withOpacity(0.1),
//                   borderRadius: BorderRadius.circular(8),
//                 ),
//                 child: CustomPaint(painter: _LogIconPainter()),
//               ),
//               const SizedBox(width: 8),
//               const Expanded(
//                 child: Text('Operational Log',
//                     style: TextStyle(
//                         color: Colors.white, fontSize: 13, fontWeight: FontWeight.w700)),
//               ),
//               const Text('HISTORY',
//                   style: TextStyle(
//                       color: _C.cyan,
//                       fontSize: 9,
//                       fontWeight: FontWeight.w700,
//                       letterSpacing: 0.5)),
//               const Icon(Icons.chevron_right_rounded, color: _C.cyan, size: 14),
//             ],
//           ),
//           const SizedBox(height: 14),
//           ...entries.take(3).map((a) => Padding(
//                 padding: const EdgeInsets.only(bottom: 10),
//                 child: _LogEntry(
//                   iconPainter: _logIconPainter(a.type),
//                   iconColor:   _logColor(a.type),
//                   title:       a.title.toUpperCase(),
//                   subtitle:    a.subtitle,
//                   time:        a.time,
//                 ),
//               )),
//           const Divider(color: _C.border, height: 16),
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               const Text('AUTO-UPDATING LIVE',
//                   style: TextStyle(
//                       color: _C.dim, fontSize: 8, letterSpacing: 0.8)),
//               Row(
//                 children: [
//                   Container(
//                       width: 5, height: 5,
//                       decoration: const BoxDecoration(
//                           shape: BoxShape.circle, color: _C.green)),
//                   const SizedBox(width: 4),
//                   const Text('ACTIVE INTEL',
//                       style: TextStyle(
//                           color: _C.green,
//                           fontSize: 8,
//                           fontWeight: FontWeight.w700,
//                           letterSpacing: 0.5)),
//                 ],
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }

//   CustomPainter _logIconPainter(String type) {
//     switch (type) {
//       case 'visit':   return _StoreIconPainter(color: _C.cyan);
//       case 'order':   return _ReceiptIconPainter(color: _C.purple);
//       case 'checkin': return _CheckInIconPainter(color: _C.green);
//       default:        return _CheckInIconPainter(color: _C.dim);
//     }
//   }

//   Color _logColor(String type) {
//     switch (type) {
//       case 'visit':   return _C.cyan;
//       case 'order':   return _C.purple;
//       case 'checkin': return _C.green;
//       default:        return _C.dim;
//     }
//   }
// }

// class _LogEntry extends StatelessWidget {
//   final CustomPainter iconPainter;
//   final Color iconColor;
//   final String title, subtitle, time;
//   const _LogEntry({
//     required this.iconPainter,
//     required this.iconColor,
//     required this.title,
//     required this.subtitle,
//     required this.time,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Container(
//           width: 32, height: 32,
//           decoration: BoxDecoration(
//             color: iconColor.withOpacity(0.1),
//             borderRadius: BorderRadius.circular(8),
//           ),
//           child: CustomPaint(painter: iconPainter),
//         ),
//         const SizedBox(width: 10),
//         Expanded(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Flexible(
//                     child: Text(title,
//                         style: const TextStyle(
//                             color: Colors.white,
//                             fontSize: 10,
//                             fontWeight: FontWeight.w700,
//                             letterSpacing: 0.3),
//                         overflow: TextOverflow.ellipsis),
//                   ),
//                   Row(
//                     children: [
//                       const Icon(Icons.access_time_rounded, color: _C.dim, size: 9),
//                       const SizedBox(width: 2),
//                       Text(time,
//                           style: const TextStyle(color: _C.dim, fontSize: 9)),
//                     ],
//                   ),
//                 ],
//               ),
//               const SizedBox(height: 2),
//               Text(subtitle,
//                   style: const TextStyle(color: _C.dim, fontSize: 9),
//                   maxLines: 2,
//                   overflow: TextOverflow.ellipsis),
//             ],
//           ),
//         ),
//       ],
//     );
//   }
// }

// // ─────────────────────────────────────────────────────────────────────────────
// //  RING CHART
// // ─────────────────────────────────────────────────────────────────────────────

// class _RingChart extends StatelessWidget {
//   final double value;
//   final Color color;
//   final String label;
//   final int current, total;
//   const _RingChart({
//     required this.value, required this.color,
//     required this.label, required this.current, required this.total,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         SizedBox(
//           width: 48, height: 48,
//           child: CustomPaint(
//               painter: _RingPainter(value: value.clamp(0.0, 1.0), color: color)),
//         ),
//         const SizedBox(height: 6),
//         Text(label, style: const TextStyle(color: _C.dim, fontSize: 8, letterSpacing: 0.8)),
//         const SizedBox(height: 3),
//         Container(
//           padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
//           decoration: BoxDecoration(
//             color: _C.panelBg2, borderRadius: BorderRadius.circular(6)),
//           child: Text('$current / $total',
//               style: TextStyle(color: color, fontSize: 9, fontWeight: FontWeight.w700)),
//         ),
//       ],
//     );
//   }
// }

// // ─────────────────────────────────────────────────────────────────────────────
// //  SIDE DRAWER
// // ─────────────────────────────────────────────────────────────────────────────

// class _SideDrawer extends StatelessWidget {
//   final EmployeeDashboardViewModel vm;
//   final Color accentColor;
//   final int selectedIndex;
//   final List<_DrawerItem> items;
//   final String role;
//   final IconData roleIcon;
//   final ValueChanged<int> onSelect;

//   const _SideDrawer({
//     required this.vm, required this.accentColor,
//     required this.selectedIndex, required this.items,
//     required this.role, required this.roleIcon, required this.onSelect,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final mainItems    = items.where((i) => i.index <= 3).toList();
//     final extraItems   = items.where((i) => i.index > 3 && i.index != 99).toList();
//     final settingItems = items.where((i) => i.index == 99).toList();

//     return Drawer(
//       width: 272,
//       backgroundColor: const Color(0xFF0F1620),
//       child: Column(
//         children: [
//           // Header
//           Container(
//             width: double.infinity,
//             padding: const EdgeInsets.fromLTRB(20, 52, 20, 22),
//             decoration: BoxDecoration(
//               color: _C.card,
//               border: Border(bottom: BorderSide(color: accentColor.withOpacity(0.15))),
//             ),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Row(
//                   children: [
//                     Container(
//                       width: 50, height: 50,
//                       decoration: BoxDecoration(
//                         borderRadius: BorderRadius.circular(14),
//                         gradient: LinearGradient(
//                             colors: [accentColor.withOpacity(0.7), accentColor]),
//                       ),
//                       alignment: Alignment.center,
//                       child: Text(
//                         vm.employeeName.isNotEmpty
//                             ? vm.employeeName[0].toUpperCase()
//                             : 'E',
//                         style: const TextStyle(
//                             color: Colors.white, fontWeight: FontWeight.w800, fontSize: 20),
//                       ),
//                     ),
//                     const Spacer(),
//                     // Logo in drawer header (top right)
//                     Container(
//                       width: 34, height: 34,
//                       decoration: BoxDecoration(
//                         color: _C.bg,
//                         borderRadius: BorderRadius.circular(10),
//                         border: Border.all(color: _C.border),
//                       ),
//                       child: CustomPaint(painter: _LogoPainter()),
//                     ),
//                   ],
//                 ),
//                 const SizedBox(height: 12),
//                 Text(
//                   vm.employeeName.isNotEmpty ? vm.employeeName : 'ReatchAll Employee',
//                   style: const TextStyle(
//                       color: Colors.white, fontSize: 15, fontWeight: FontWeight.w700),
//                 ),
//                 const SizedBox(height: 5),
//                 Container(
//                   padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
//                   decoration: BoxDecoration(
//                     color: accentColor.withOpacity(0.1),
//                     borderRadius: BorderRadius.circular(20),
//                     border: Border.all(color: accentColor.withOpacity(0.3)),
//                   ),
//                   child: Row(
//                     mainAxisSize: MainAxisSize.min,
//                     children: [
//                       Icon(roleIcon, color: accentColor, size: 11),
//                       const SizedBox(width: 4),
//                       Text(role,
//                           style: TextStyle(
//                               color: accentColor, fontSize: 11, fontWeight: FontWeight.w600)),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           // Menu
//           Expanded(
//             child: ListView(
//               padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
//               children: [
//                 _sectionLabel('MAIN'),
//                 ...mainItems.map((item) => _DrawerTile(
//                       item: item, isSelected: selectedIndex == item.index,
//                       activeColor: accentColor, onTap: () => onSelect(item.index),
//                     )),
//                 if (extraItems.isNotEmpty) ...[
//                   const SizedBox(height: 6),
//                   _sectionLabel('MORE'),
//                   ...extraItems.map((item) => _DrawerTile(
//                         item: item, isSelected: selectedIndex == item.index,
//                         activeColor: accentColor, onTap: () => onSelect(item.index),
//                       )),
//                 ],
//                 if (settingItems.isNotEmpty) ...[
//                   const SizedBox(height: 6),
//                   _sectionLabel('ACCOUNT'),
//                   ...settingItems.map((item) => _DrawerTile(
//                         item: item, isSelected: false,
//                         activeColor: accentColor, onTap: () => onSelect(item.index),
//                       )),
//                 ],
//               ],
//             ),
//           ),
//           // Logout
//           Container(
//             padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
//             decoration: const BoxDecoration(
//                 border: Border(top: BorderSide(color: _C.border, width: 0.8))),
//             child: GestureDetector(
//               onTap: () => Navigator.pushAndRemoveUntil(
//                 context,
//                 MaterialPageRoute(builder: (_) => const LoginScreen()),
//                 (route) => false,
//               ),
//               child: Container(
//                 padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
//                 decoration: BoxDecoration(
//                   color: _C.red.withOpacity(0.07),
//                   borderRadius: BorderRadius.circular(10),
//                   border: Border.all(color: _C.red.withOpacity(0.25)),
//                 ),
//                 child: const Row(
//                   children: [
//                     Icon(Icons.logout_rounded, color: _C.red, size: 18),
//                     SizedBox(width: 10),
//                     Text('Logout',
//                         style: TextStyle(
//                             color: _C.red, fontWeight: FontWeight.w600, fontSize: 14)),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _sectionLabel(String text) => Padding(
//         padding: const EdgeInsets.fromLTRB(8, 8, 8, 4),
//         child: Text(text,
//             style: const TextStyle(
//                 color: _C.dimDark,
//                 fontSize: 10,
//                 fontWeight: FontWeight.w700,
//                 letterSpacing: 1.5)),
//       );
// }

// class _DrawerTile extends StatelessWidget {
//   final _DrawerItem item;
//   final bool isSelected;
//   final Color activeColor;
//   final VoidCallback onTap;
//   const _DrawerTile({
//     required this.item, required this.isSelected,
//     required this.activeColor, required this.onTap,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: onTap,
//       child: AnimatedContainer(
//         duration: const Duration(milliseconds: 200),
//         margin: const EdgeInsets.symmetric(vertical: 2),
//         padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
//         decoration: BoxDecoration(
//           color: isSelected ? activeColor.withOpacity(0.1) : Colors.transparent,
//           borderRadius: BorderRadius.circular(10),
//           border: Border.all(
//               color: isSelected ? activeColor.withOpacity(0.25) : Colors.transparent),
//         ),
//         child: Row(
//           children: [
//             AnimatedContainer(
//               duration: const Duration(milliseconds: 200),
//               width: 3, height: 18,
//               decoration: BoxDecoration(
//                 color: isSelected ? activeColor : Colors.transparent,
//                 borderRadius: BorderRadius.circular(2),
//               ),
//             ),
//             const SizedBox(width: 10),
//             Icon(item.icon,
//                 color: isSelected ? activeColor : const Color(0xFF4A5E78), size: 19),
//             const SizedBox(width: 12),
//             Expanded(
//               child: Text(item.label,
//                   style: TextStyle(
//                       color: isSelected ? Colors.white : const Color(0xFF6A7F96),
//                       fontSize: 14,
//                       fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal)),
//             ),
//             if (isSelected)
//               Icon(Icons.chevron_right_rounded,
//                   color: activeColor.withOpacity(0.6), size: 16),
//           ],
//         ),
//       ),
//     );
//   }
// }

// // ─────────────────────────────────────────────────────────────────────────────
// //  SHARED ICON BUTTON
// // ─────────────────────────────────────────────────────────────────────────────

// class _IconBtn extends StatelessWidget {
//   final IconData icon;
//   const _IconBtn({required this.icon});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: 34, height: 34,
//       decoration: BoxDecoration(
//         color: _C.card,
//         borderRadius: BorderRadius.circular(10),
//         border: Border.all(color: _C.border),
//       ),
//       child: Icon(icon, color: _C.dim, size: 17),
//     );
//   }
// }

// // ─────────────────────────────────────────────────────────────────────────────
// //  CUSTOM SVG ICON PAINTERS
// // ─────────────────────────────────────────────────────────────────────────────

// class _VisitIconPainter extends CustomPainter {
//   @override
//   void paint(Canvas canvas, Size size) {
//     final p = Paint()
//       ..color = _C.cyan
//       ..style = PaintingStyle.stroke
//       ..strokeWidth = 1.6
//       ..strokeCap = StrokeCap.round
//       ..strokeJoin = StrokeJoin.round;
//     final w = size.width; final h = size.height;
//     canvas.drawPath(Path()
//       ..moveTo(w*.15, h*.45)..lineTo(w*.5, h*.15)..lineTo(w*.85, h*.45), p);
//     canvas.drawRect(Rect.fromLTWH(w*.22, h*.45, w*.56, h*.38), p);
//     canvas.drawRRect(RRect.fromRectXY(
//         Rect.fromLTWH(w*.40, h*.62, w*.20, h*.21), 2, 2), p);
//     canvas.drawLine(Offset(w*.65, h*.38), Offset(w*.65, h*.24), p);
//     canvas.drawLine(Offset(w*.72, h*.38), Offset(w*.72, h*.22), p);
//     canvas.drawCircle(Offset(w*.58, h*.725), w*.025,
//         Paint()..color = _C.cyan..style = PaintingStyle.fill);
//   }
//   @override bool shouldRepaint(_) => false;
// }

// class _OrderIconPainter extends CustomPainter {
//   @override
//   void paint(Canvas canvas, Size size) {
//     final p = Paint()
//       ..color = _C.purple
//       ..style = PaintingStyle.stroke
//       ..strokeWidth = 1.6
//       ..strokeCap = StrokeCap.round;
//     final w = size.width; final h = size.height;
//     canvas.drawRRect(
//         RRect.fromRectXY(Rect.fromLTWH(w*.2, h*.1, w*.6, h*.75), 3, 3), p);
//     final zPath = Path()
//       ..moveTo(w*.2, h*.85)
//       ..lineTo(w*.3, h*.95)
//       ..lineTo(w*.4, h*.85)
//       ..lineTo(w*.5, h*.95)
//       ..lineTo(w*.6, h*.85)
//       ..lineTo(w*.7, h*.95)
//       ..lineTo(w*.8, h*.85);
//     canvas.drawPath(zPath, p..style = PaintingStyle.stroke);
//     canvas.drawLine(Offset(w*.32, h*.32), Offset(w*.68, h*.32), p);
//     canvas.drawLine(Offset(w*.32, h*.46), Offset(w*.68, h*.46), p);
//     canvas.drawLine(Offset(w*.32, h*.60), Offset(w*.55, h*.60), p);
//   }
//   @override bool shouldRepaint(_) => false;
// }

// class _PendingOrderIconPainter extends CustomPainter {
//   @override
//   void paint(Canvas canvas, Size size) {
//     final p = Paint()
//       ..color = _C.purple
//       ..style = PaintingStyle.stroke
//       ..strokeWidth = 1.5
//       ..strokeCap = StrokeCap.round;
//     final w = size.width; final h = size.height;
//     final cx = w / 2; final cy = h / 2;
//     final r = w * 0.36;
//     canvas.drawCircle(Offset(cx, cy), r, p);
//     canvas.drawLine(Offset(cx, cy), Offset(cx, cy - r * 0.55), p);
//     canvas.drawLine(Offset(cx, cy), Offset(cx + r * 0.4, cy + r * 0.3), p);
//     final ap = Paint()
//       ..color = _C.purple
//       ..style = PaintingStyle.stroke
//       ..strokeWidth = 1.4
//       ..strokeCap = StrokeCap.round;
//     canvas.drawArc(Rect.fromCenter(center: Offset(cx, cy), width: w*.82, height: h*.82),
//         -0.5, 2.0, false, ap);
//     canvas.drawPath(Path()
//       ..moveTo(cx + w*.41 - 3, cy - h*.08)
//       ..lineTo(cx + w*.41, cy - h*.01)
//       ..lineTo(cx + w*.34, cy - h*.03), ap);
//   }
//   @override bool shouldRepaint(_) => false;
// }

// class _RevenueIconPainter extends CustomPainter {
//   @override
//   void paint(Canvas canvas, Size size) {
//     final p = Paint()
//       ..color = _C.green
//       ..style = PaintingStyle.stroke
//       ..strokeWidth = 1.5
//       ..strokeCap = StrokeCap.round;
//     final w = size.width; final h = size.height;
//     canvas.drawCircle(Offset(w*.42, h*.58), w*.28, p);
//     final rp = Paint()
//       ..color = _C.green
//       ..style = PaintingStyle.stroke
//       ..strokeWidth = 1.3
//       ..strokeCap = StrokeCap.round;
//     canvas.drawLine(Offset(w*.31, h*.44), Offset(w*.53, h*.44), rp);
//     canvas.drawLine(Offset(w*.31, h*.52), Offset(w*.53, h*.52), rp);
//     canvas.drawLine(Offset(w*.35, h*.44), Offset(w*.48, h*.72), rp);
//     canvas.drawArc(Rect.fromLTWH(w*.31, h*.44, w*.22, h*.16),
//         -3.14159, 3.14159, false, rp);
//     final ap = Paint()
//       ..color = _C.green
//       ..style = PaintingStyle.stroke
//       ..strokeWidth = 1.5
//       ..strokeCap = StrokeCap.round;
//     canvas.drawLine(Offset(w*.7, h*.35), Offset(w*.88, h*.13), ap);
//     canvas.drawPath(Path()
//       ..moveTo(w*.74, h*.13)..lineTo(w*.88, h*.13)..lineTo(w*.88, h*.27), ap);
//   }
//   @override bool shouldRepaint(_) => false;
// }

// class _FieldMasteryIconPainter extends CustomPainter {
//   @override
//   void paint(Canvas canvas, Size size) {
//     final p = Paint()
//       ..color = _C.cyan
//       ..style = PaintingStyle.stroke
//       ..strokeWidth = 1.4
//       ..strokeCap = StrokeCap.round
//       ..strokeJoin = StrokeJoin.round;
//     final w = size.width; final h = size.height;
//     final cx = w / 2; final cy = h / 2;
//     final r = w * 0.35;
//     const pi = 3.14159265;
//     final hex = Path();
//     for (int i = 0; i < 6; i++) {
//       final a = (i * pi / 3) - pi / 6;
//       final x = cx + r * _cos(a);
//       final y = cy + r * _sin(a);
//       if (i == 0) hex.moveTo(x, y); else hex.lineTo(x, y);
//     }
//     hex.close();
//     canvas.drawPath(hex, p);
//     for (int i = 0; i < 5; i++) {
//       final a = (i * 2 * pi / 5) - pi / 2;
//       canvas.drawCircle(
//           Offset(cx + r * 0.48 * _cos(a), cy + r * 0.48 * _sin(a)),
//           1.5, Paint()..color = _C.cyan..style = PaintingStyle.fill);
//     }
//   }
//   double _cos(double a) { double r=1,t=1; for(int i=1;i<=10;i++){t*=-a*a/((2*i-1)*(2*i));r+=t;} return r; }
//   double _sin(double a) { double r=0,t=a; for(int i=1;i<=10;i++){r+=t;t*=-a*a/((2*i)*(2*i+1));} return r; }
//   @override bool shouldRepaint(_) => false;
// }

// class _PerformanceIconPainter extends CustomPainter {
//   @override
//   void paint(Canvas canvas, Size size) {
//     final p = Paint()
//       ..color = _C.green
//       ..style = PaintingStyle.stroke
//       ..strokeWidth = 1.6
//       ..strokeCap = StrokeCap.round
//       ..strokeJoin = StrokeJoin.round;
//     final w = size.width; final h = size.height;
//     canvas.drawPath(Path()
//       ..moveTo(w*.05, h*.55)
//       ..lineTo(w*.22, h*.55)
//       ..lineTo(w*.32, h*.25)
//       ..lineTo(w*.42, h*.78)
//       ..lineTo(w*.52, h*.42)
//       ..lineTo(w*.60, h*.55)
//       ..lineTo(w*.95, h*.55), p);
//   }
//   @override bool shouldRepaint(_) => false;
// }

// class _TargetIconPainter extends CustomPainter {
//   @override
//   void paint(Canvas canvas, Size size) {
//     final p = Paint()
//       ..color = _C.cyan
//       ..style = PaintingStyle.stroke
//       ..strokeWidth = 1.5
//       ..strokeCap = StrokeCap.round;
//     final w = size.width; final h = size.height;
//     final cx = w / 2; final cy = h / 2;
//     canvas.drawCircle(Offset(cx, cy), w*.34, p);
//     canvas.drawCircle(Offset(cx, cy), w*.2, p);
//     canvas.drawCircle(Offset(cx, cy), w*.06,
//         Paint()..color = _C.cyan..style = PaintingStyle.fill);
//     canvas.drawLine(Offset(cx, h*.08), Offset(cx, h*.24), p);
//     canvas.drawLine(Offset(cx, h*.76), Offset(cx, h*.92), p);
//     canvas.drawLine(Offset(w*.08, cy), Offset(w*.24, cy), p);
//     canvas.drawLine(Offset(w*.76, cy), Offset(w*.92, cy), p);
//   }
//   @override bool shouldRepaint(_) => false;
// }

// class _LocationPinPainter extends CustomPainter {
//   @override
//   void paint(Canvas canvas, Size size) {
//     final p = Paint()
//       ..color = _C.dim
//       ..style = PaintingStyle.stroke
//       ..strokeWidth = 1.2
//       ..strokeCap = StrokeCap.round;
//     final w = size.width; final h = size.height;
//     canvas.drawPath(Path()
//       ..moveTo(w*.5, h*.9)
//       ..quadraticBezierTo(w*.1, h*.55, w*.5, h*.15)
//       ..quadraticBezierTo(w*.9, h*.55, w*.5, h*.9)
//       ..close(), p..style = PaintingStyle.fill..color = _C.dim.withOpacity(0.25));
//     canvas.drawPath(Path()
//       ..moveTo(w*.5, h*.9)
//       ..quadraticBezierTo(w*.1, h*.55, w*.5, h*.15)
//       ..quadraticBezierTo(w*.9, h*.55, w*.5, h*.9), p..style = PaintingStyle.stroke..color = _C.dim);
//     canvas.drawCircle(Offset(w*.5, h*.42), w*.12,
//         Paint()..color = _C.bg..style = PaintingStyle.fill);
//   }
//   @override bool shouldRepaint(_) => false;
// }

// class _ClockIconPainter extends CustomPainter {
//   @override
//   void paint(Canvas canvas, Size size) {
//     final p = Paint()
//       ..color = _C.dim
//       ..style = PaintingStyle.stroke
//       ..strokeWidth = 1.2
//       ..strokeCap = StrokeCap.round;
//     final cx = size.width / 2; final cy = size.height / 2;
//     canvas.drawCircle(Offset(cx, cy), cx * 0.85, p);
//     canvas.drawLine(Offset(cx, cy), Offset(cx, cy - cx * .5), p);
//     canvas.drawLine(Offset(cx, cy), Offset(cx + cx * .35, cy + cx * .25), p);
//   }
//   @override bool shouldRepaint(_) => false;
// }

// class _RouteIconPainter extends CustomPainter {
//   @override
//   void paint(Canvas canvas, Size size) {
//     final p = Paint()
//       ..color = _C.dim
//       ..style = PaintingStyle.stroke
//       ..strokeWidth = 1.2
//       ..strokeCap = StrokeCap.round;
//     final w = size.width; final h = size.height;
//     canvas.drawCircle(Offset(w*.2, h*.78), w*.12, p);
//     canvas.drawCircle(Offset(w*.8, h*.22), w*.12, p);
//     canvas.drawPath(Path()
//       ..moveTo(w*.2, h*.66)
//       ..cubicTo(w*.2, h*.3, w*.8, h*.7, w*.8, h*.34), p);
//   }
//   @override bool shouldRepaint(_) => false;
// }

// class _LogIconPainter extends CustomPainter {
//   @override
//   void paint(Canvas canvas, Size size) {
//     final p = Paint()
//       ..color = _C.cyan
//       ..style = PaintingStyle.stroke
//       ..strokeWidth = 1.4
//       ..strokeCap = StrokeCap.round;
//     final cx = size.width / 2; final cy = size.height / 2;
//     final r = cx * 0.75;
//     canvas.drawArc(Rect.fromCenter(center: Offset(cx, cy), width: r*2, height: r*2),
//         -3.14159 / 2, 3.14159 * 1.7, false, p);
//     canvas.drawPath(Path()
//       ..moveTo(cx - r * .1, cy - r * .85)
//       ..lineTo(cx, cy - r * .55)
//       ..lineTo(cx + r * .35, cy - r * .72), p);
//     canvas.drawLine(Offset(cx, cy), Offset(cx, cy - r * .6), p);
//     canvas.drawLine(Offset(cx, cy), Offset(cx + r * .45, cy + r * .25), p);
//   }
//   @override bool shouldRepaint(_) => false;
// }

// class _StoreIconPainter extends CustomPainter {
//   final Color color;
//   const _StoreIconPainter({required this.color});
//   @override
//   void paint(Canvas canvas, Size size) {
//     final p = Paint()
//       ..color = color
//       ..style = PaintingStyle.stroke
//       ..strokeWidth = 1.4
//       ..strokeCap = StrokeCap.round
//       ..strokeJoin = StrokeJoin.round;
//     final w = size.width; final h = size.height;
//     canvas.drawPath(Path()
//       ..moveTo(w*.15, h*.45)..lineTo(w*.5, h*.18)..lineTo(w*.85, h*.45), p);
//     canvas.drawRect(Rect.fromLTWH(w*.22, h*.45, w*.56, h*.37), p);
//     canvas.drawRRect(RRect.fromRectXY(Rect.fromLTWH(w*.40, h*.60, w*.20, h*.22), 2, 2), p);
//   }
//   @override bool shouldRepaint(_) => false;
// }

// class _ReceiptIconPainter extends CustomPainter {
//   final Color color;
//   const _ReceiptIconPainter({required this.color});
//   @override
//   void paint(Canvas canvas, Size size) {
//     final p = Paint()
//       ..color = color
//       ..style = PaintingStyle.stroke
//       ..strokeWidth = 1.4
//       ..strokeCap = StrokeCap.round;
//     final w = size.width; final h = size.height;
//     canvas.drawRRect(
//         RRect.fromRectXY(Rect.fromLTWH(w*.2, h*.1, w*.6, h*.72), 3, 3), p);
//     canvas.drawLine(Offset(w*.32, h*.32), Offset(w*.68, h*.32), p);
//     canvas.drawLine(Offset(w*.32, h*.46), Offset(w*.68, h*.46), p);
//     canvas.drawLine(Offset(w*.32, h*.60), Offset(w*.55, h*.60), p);
//   }
//   @override bool shouldRepaint(_) => false;
// }

// class _CheckInIconPainter extends CustomPainter {
//   final Color color;
//   const _CheckInIconPainter({required this.color});
//   @override
//   void paint(Canvas canvas, Size size) {
//     final p = Paint()
//       ..color = color
//       ..style = PaintingStyle.stroke
//       ..strokeWidth = 1.5
//       ..strokeCap = StrokeCap.round;
//     final w = size.width; final h = size.height;
//     canvas.drawCircle(Offset(w*.5, h*.5), w*.36, p);
//     canvas.drawPath(Path()
//       ..moveTo(w*.32, h*.5)..lineTo(w*.46, h*.64)..lineTo(w*.68, h*.38), p);
//   }
//   @override bool shouldRepaint(_) => false;
// }

// // ─────────────────────────────────────────────────────────────────────────────
// //  CUSTOM PAINTERS — CHARTS & VISUALS
// // ─────────────────────────────────────────────────────────────────────────────

// class _LogoPainter extends CustomPainter {
//   @override
//   void paint(Canvas canvas, Size size) {
//     final w = size.width; final h = size.height;
//     canvas.drawPath(
//       Path()
//         ..moveTo(w*.10, h*.18)..lineTo(w*.44, h*.18)
//         ..lineTo(w*.56, h*.50)..lineTo(w*.44, h*.82)
//         ..lineTo(w*.10, h*.82)..lineTo(w*.22, h*.50)..close(),
//       Paint()..shader = const LinearGradient(colors: [Color(0xFF38BDF8), Color(0xFF0284C7)])
//           .createShader(Rect.fromLTWH(0, 0, w, h)),
//     );
//     canvas.drawPath(
//       Path()
//         ..moveTo(w*.44, h*.18)..lineTo(w*.78, h*.18)
//         ..lineTo(w*.90, h*.50)..lineTo(w*.78, h*.82)
//         ..lineTo(w*.44, h*.82)..lineTo(w*.56, h*.50)..close(),
//       Paint()..shader = const LinearGradient(colors: [Color(0xFFC4B5FD), Color(0xFF7C3AED)])
//           .createShader(Rect.fromLTWH(w*.38, 0, w*.62, h)),
//     );
//   }
//   @override bool shouldRepaint(_) => false;
// }

// class _MiniSparklinePainter extends CustomPainter {
//   final Color color;
//   const _MiniSparklinePainter({required this.color});

//   static const List<double> _ptsA = [0.70, 0.55, 0.65, 0.40, 0.58, 0.45, 0.50];
//   static const List<double> _ptsB = [0.65, 0.50, 0.58, 0.35, 0.42, 0.25, 0.18];

//   @override
//   void paint(Canvas canvas, Size size) {
//     final pts = color == _C.green ? _ptsB : _ptsA;
//     final w = size.width; final h = size.height;
//     final step = w / (pts.length - 1);

//     final fillPath = Path();
//     fillPath.moveTo(0, pts[0] * h);
//     for (int i = 1; i < pts.length; i++) {
//       fillPath.lineTo(i * step, pts[i] * h);
//     }
//     fillPath.lineTo(w, h);
//     fillPath.lineTo(0, h);
//     fillPath.close();
//     canvas.drawPath(fillPath,
//         Paint()..color = color.withOpacity(0.08)..style = PaintingStyle.fill);

//     final linePath = Path();
//     for (int i = 0; i < pts.length; i++) {
//       i == 0
//           ? linePath.moveTo(0, pts[0] * h)
//           : linePath.lineTo(i * step, pts[i] * h);
//     }
//     canvas.drawPath(
//         linePath,
//         Paint()
//           ..color = color
//           ..style = PaintingStyle.stroke
//           ..strokeWidth = 1.8
//           ..strokeCap = StrokeCap.round
//           ..strokeJoin = StrokeJoin.round);

//     for (int i = 0; i < pts.length; i++) {
//       canvas.drawCircle(Offset(i * step, pts[i] * h), 2.5,
//           Paint()..color = color..style = PaintingStyle.fill);
//     }
//   }
//   @override bool shouldRepaint(_MiniSparklinePainter old) => old.color != color;
// }

// class _RadarChartPainter extends CustomPainter {
//   final Color color;
//   const _RadarChartPainter({required this.color});

//   static const List<String> _labels = ['Efficiency','Reliability','Speed','Accuracy','Engagement'];
//   static const List<double> _vals   = [0.85, 0.70, 0.75, 0.65, 0.80];
//   static const int    _sides = 5;
//   static const double _pi    = 3.14159265358979;

//   @override
//   void paint(Canvas canvas, Size size) {
//     final cx = size.width / 2; final cy = size.height / 2;
//     final r  = (size.width < size.height ? size.width : size.height) / 2 - 14;

//     final gridPaint = Paint()
//       ..color = const Color(0xFF1E2D40)
//       ..style = PaintingStyle.stroke..strokeWidth = 1;

//     for (int ring = 1; ring <= 3; ring++) {
//       final rr = r * ring / 3;
//       final gPath = Path();
//       for (int i = 0; i < _sides; i++) {
//         final angle = (i * 2 * _pi / _sides) - _pi / 2;
//         final x = cx + rr * _cos(angle); final y = cy + rr * _sin(angle);
//         i == 0 ? gPath.moveTo(x, y) : gPath.lineTo(x, y);
//       }
//       gPath.close();
//       canvas.drawPath(gPath, gridPaint);
//     }

//     final fillPaint   = Paint()..color = color.withOpacity(0.15);
//     final strokePaint = Paint()..color = color..style = PaintingStyle.stroke..strokeWidth = 1.5;
//     final polyPath    = Path();

//     for (int i = 0; i < _sides; i++) {
//       final angle = (i * 2 * _pi / _sides) - _pi / 2;
//       final x = cx + r * _vals[i] * _cos(angle);
//       final y = cy + r * _vals[i] * _sin(angle);
//       i == 0 ? polyPath.moveTo(x, y) : polyPath.lineTo(x, y);
//     }
//     polyPath.close();
//     canvas.drawPath(polyPath, fillPaint);
//     canvas.drawPath(polyPath, strokePaint);

//     final dotPaint = Paint()..color = color;
//     for (int i = 0; i < _sides; i++) {
//       final angle = (i * 2 * _pi / _sides) - _pi / 2;
//       canvas.drawCircle(
//           Offset(cx + r * _vals[i] * _cos(angle), cy + r * _vals[i] * _sin(angle)), 3, dotPaint);
//     }

//     final tp = TextPainter(textDirection: TextDirection.ltr);
//     for (int i = 0; i < _sides; i++) {
//       final angle = (i * 2 * _pi / _sides) - _pi / 2;
//       final lx = cx + (r + 12) * _cos(angle);
//       final ly = cy + (r + 12) * _sin(angle);
//       tp.text = TextSpan(text: _labels[i],
//           style: const TextStyle(color: Color(0xFF5A6A8A), fontSize: 7, fontWeight: FontWeight.w500));
//       tp.layout();
//       tp.paint(canvas, Offset(lx - tp.width / 2, ly - tp.height / 2));
//     }
//   }

//   double _cos(double a) { double r=1,t=1; for(int i=1;i<=12;i++){t*=-a*a/((2*i-1)*(2*i));r+=t;} return r; }
//   double _sin(double a) { double r=0,t=a; for(int i=1;i<=12;i++){r+=t;t*=-a*a/((2*i)*(2*i+1));} return r; }
//   @override bool shouldRepaint(_RadarChartPainter old) => old.color != color;
// }

// class _RingPainter extends CustomPainter {
//   final double value;
//   final Color color;
//   const _RingPainter({required this.value, required this.color});
//   static const double _pi = 3.14159265358979;

//   @override
//   void paint(Canvas canvas, Size size) {
//     final cx = size.width / 2; final cy = size.height / 2;
//     final r  = size.width / 2 - 4;
//     canvas.drawCircle(Offset(cx, cy), r,
//         Paint()..color = const Color(0xFF1E2D40)..style = PaintingStyle.stroke..strokeWidth = 5);
//     canvas.drawArc(
//         Rect.fromCircle(center: Offset(cx, cy), radius: r),
//         -_pi / 2, value.clamp(0.0, 1.0) * 2 * _pi, false,
//         Paint()..color = color..style = PaintingStyle.stroke..strokeWidth = 5..strokeCap = StrokeCap.round);
//   }
//   @override bool shouldRepaint(_RingPainter old) => old.value != value || old.color != color;
// }

// class _MapDotLinePainter extends CustomPainter {
//   @override
//   void paint(Canvas canvas, Size size) {
//     final gridPaint = Paint()..color = const Color(0xFF1E2D40)..strokeWidth = 0.5;
//     for (int i = 0; i <= 4; i++) {
//       final y = size.height * i / 4;
//       canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
//     }
//     for (int i = 0; i <= 7; i++) {
//       final x = size.width * i / 7;
//       canvas.drawLine(Offset(x, 0), Offset(x, size.height), gridPaint);
//     }
//     final start = Offset(size.width*.22, size.height*.75);
//     final end   = Offset(size.width*.75, size.height*.22);
//     canvas.drawLine(start, end,
//         Paint()..color = const Color(0xFF38BDF8).withOpacity(0.5)..strokeWidth = 1.5);
//     canvas.drawCircle(start, 6, Paint()..color = const Color(0xFF38BDF8));
//     canvas.drawCircle(end, 5,
//         Paint()..color = const Color(0xFF38BDF8)..style = PaintingStyle.stroke..strokeWidth = 2);
//     canvas.drawCircle(end, 2, Paint()..color = const Color(0xFF38BDF8));
//   }
//   @override bool shouldRepaint(_) => false;
// }
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:saas/viewmodels/employeedashboard.dart';
import 'package:saas/views/Employee%20profile%20header.dart';
import 'package:saas/views/login_screen.dart';
import 'package:saas/views/employee_activity.dart';
import 'package:saas/views/employee_order_screen.dart';
import 'package:saas/views/employee_store_visit.dart';
import 'package:saas/views/employee_task_screen.dart';
import 'package:saas/models/employee_dashboard_model.dart';



// ─────────────────────────────────────────────────────────────────────────────
//  DESIGN TOKENS  (light-theme SaaS palette)
// ─────────────────────────────────────────────────────────────────────────────

abstract class DC {
  // Backgrounds
  static const Color scaffold  = Color(0xFFF4F6FA);
  static const Color card      = Color(0xFFFFFFFF);
  static const Color cardAlt   = Color(0xFFF8FAFC);

  // Brand
  static const Color primary   = Color(0xFF0070F3);
  static const Color primaryLt = Color(0xFF3B9EFF);
  static const Color primaryBg = Color(0xFFE8F2FF);

  // Semantic
  static const Color green     = Color(0xFF10B981);
  static const Color greenBg   = Color(0xFFD1FAE5);
  static const Color amber     = Color(0xFFF59E0B);
  static const Color amberBg   = Color(0xFFFEF3C7);
  static const Color red       = Color(0xFFEF4444);
  static const Color redBg     = Color(0xFFFFE4E4);
  static const Color purple    = Color(0xFF7C3AED);
  static const Color purpleBg  = Color(0xFFEDE9FE);

  // Text
  static const Color textHigh  = Color(0xFF0F1629);
  static const Color textMid   = Color(0xFF64748B);
  static const Color textLow   = Color(0xFF94A3B8);

  // Borders / dividers
  static const Color border    = Color(0xFFE2E8F0);
  static const Color borderMd  = Color(0xFFCBD5E1);

  // Shadows
  static const Color shadow    = Color(0x10000000);
  static const Color shadowMd  = Color(0x18000000);
}

// ─────────────────────────────────────────────────────────────────────────────
//  HELPER MODELS
// ─────────────────────────────────────────────────────────────────────────────

class _DrawerItem {
  final IconData icon;
  final String   label;
  final int      index;
  const _DrawerItem(this.icon, this.label, this.index);
}

// ─────────────────────────────────────────────────────────────────────────────
//  EMPLOYEE DASHBOARD SCREEN
// ─────────────────────────────────────────────────────────────────────────────

class EmployeeDashboardScreen extends StatefulWidget {
  const EmployeeDashboardScreen({super.key, required String id});

  @override
  State<EmployeeDashboardScreen> createState() =>
      _EmployeeDashboardScreenState();
}

class _EmployeeDashboardScreenState extends State<EmployeeDashboardScreen>
    with SingleTickerProviderStateMixin {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  int _selectedNavIndex = 0;
  late AnimationController _fadeCtrl;
  late Animation<double>   _fadeAnim;

  static const List<_DrawerItem> _drawerItems = [
    _DrawerItem(Icons.dashboard_outlined,            'Dashboard',  0),
    _DrawerItem(Icons.task_alt_outlined,             'My Tasks',   1),
    _DrawerItem(Icons.store_mall_directory_outlined, 'My Visits',  2),
    _DrawerItem(Icons.receipt_long_outlined,         'My Orders',  3),
    _DrawerItem(Icons.history_outlined,              'Activity',   4),
    _DrawerItem(Icons.person_outline_rounded,        'My Profile', 5),
  ];

  @override
  void initState() {
    super.initState();
    _fadeCtrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 600));
    _fadeAnim = CurvedAnimation(parent: _fadeCtrl, curve: Curves.easeOut);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<EmployeeDashboardViewModel>(context, listen: false)
          .fetchDashboardData(context)
          .then((_) => _fadeCtrl.forward());
    });
  }

  @override
  void dispose() {
    _fadeCtrl.dispose();
    super.dispose();
  }

  void _onDrawerSelect(int i, BuildContext context) {
    if (i != 99) setState(() => _selectedNavIndex = i);
    Navigator.pop(context);
    switch (i) {
      case 0: break;
      case 1: Navigator.push(context, MaterialPageRoute(builder: (_) => MyTasksScreen())); break;
      case 2: Navigator.push(context, MaterialPageRoute(builder: (_) => StoreVisitsPage())); break;
      case 3: Navigator.push(context, MaterialPageRoute(builder: (_) => OrdersDashboardScreen())); break;
      case 4: Navigator.push(context, MaterialPageRoute(builder: (_) => ActivityLogScreen())); break;
      case 5: Navigator.push(context, MaterialPageRoute(builder: (_) => EmployeeProfileScreen())); break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final vm = Provider.of<EmployeeDashboardViewModel>(context);

    return Scaffold(
      key:             _scaffoldKey,
      backgroundColor: DC.scaffold,
      drawer: _SideDrawer(
        vm:            vm,
        selectedIndex: _selectedNavIndex,
        items:         _drawerItems,
        onSelect:      (i) => _onDrawerSelect(i, context),
      ),
      body: vm.isLoading
          ? const Center(
              child: CircularProgressIndicator(
                  color: DC.primary, strokeWidth: 2.5))
          : FadeTransition(
              opacity: _fadeAnim,
              child: SafeArea(
                child: Column(
                  children: [
                    // ── APP BAR ────────────────────────────────────
                    _AppBar(
                      vm:         vm,
                      onMenuTap:  () => _scaffoldKey.currentState?.openDrawer(),
                    ),
                    // ── CONTENT ────────────────────────────────────
                    Expanded(
                      child: RefreshIndicator(
                        color:           DC.primary,
                        backgroundColor: DC.card,
                        onRefresh: () => vm.fetchDashboardData(context),
                        child: SingleChildScrollView(
                          physics: const AlwaysScrollableScrollPhysics(),
                          padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Hero check-in card
                              _HeroCheckInCard(vm: vm),
                              const SizedBox(height: 20),

                              // Today's summary
                              _SectionHeader(title: "Today's Summary"),
                              const SizedBox(height: 10),
                              _TodaySummaryRow(vm: vm),
                              const SizedBox(height: 20),

                              // Overview
                              _SectionHeader(title: 'Overview'),
                              const SizedBox(height: 10),
                              _OverviewChartRow(vm: vm),
                              const SizedBox(height: 20),

                              // Performance
                              _SectionHeader(title: 'Performance'),
                              const SizedBox(height: 10),
                              _MetricCardsRow(vm: vm),
                              const SizedBox(height: 20),

                              // Bottom cards
                              _BottomCardsRow(vm: vm),
                              const SizedBox(height: 8),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
//  APP BAR  — title only + right icons, NO logo
// ─────────────────────────────────────────────────────────────────────────────

class _AppBar extends StatelessWidget {
  final EmployeeDashboardViewModel vm;
  final VoidCallback               onMenuTap;

  const _AppBar({required this.vm, required this.onMenuTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: DC.card,
        border: const Border(
          bottom: BorderSide(color: DC.border, width: 1),
        ),
        boxShadow: const [
          BoxShadow(color: DC.shadow, blurRadius: 8, offset: Offset(0, 2)),
        ],
      ),
      child: Row(
        children: [
          // ── Hamburger ──────────────────────────────────────────
          _AppBarIconBtn(icon: Icons.menu_rounded, onTap: onMenuTap),
          const SizedBox(width: 12),

          // ── Title ──────────────────────────────────────────────
          RichText(
            text: const TextSpan(
              children: [
                TextSpan(
                  text: 'Track',
                  style: TextStyle(
                    fontSize:   18,
                    fontWeight: FontWeight.w300,
                    color:      DC.textHigh,
                    letterSpacing: 0.2,
                  ),
                ),
                TextSpan(
                  text: 'Force',
                  style: TextStyle(
                    fontSize:   18,
                    fontWeight: FontWeight.w800,
                    color:      DC.primary,
                    letterSpacing: 0.2,
                  ),
                ),
              ],
            ),
          ),

          const Spacer(),

          // ── Notification bell ──────────────────────────────────
          Stack(
            clipBehavior: Clip.none,
            children: [
              _AppBarIconBtn(icon: Icons.notifications_outlined),
              Positioned(
                top: -1, right: -1,
                child: Container(
                  width:  16,
                  height: 16,
                  decoration: BoxDecoration(
                    color:  DC.red,
                    shape:  BoxShape.circle,
                    border: Border.all(color: DC.card, width: 1.5),
                  ),
                  alignment: Alignment.center,
                  child: const Text('14',
                      style: TextStyle(
                          color: Colors.white, fontSize: 7,
                          fontWeight: FontWeight.w800)),
                ),
              ),
            ],
          ),
          const SizedBox(width: 8),

          // ── Avatar ─────────────────────────────────────────────
          Container(
            width:  36,
            height: 36,
            decoration: BoxDecoration(
              shape:    BoxShape.circle,
              gradient: const LinearGradient(
                colors: [DC.primary, DC.primaryLt],
                begin:  Alignment.topLeft,
                end:    Alignment.bottomRight,
              ),
              boxShadow: [
                BoxShadow(
                  color:      DC.primary.withOpacity(0.30),
                  blurRadius: 8,
                  offset:     const Offset(0, 3),
                ),
              ],
            ),
            alignment: Alignment.center,
            child: Text(
              vm.employeeName.isNotEmpty
                  ? vm.employeeName[0].toUpperCase()
                  : 'E',
              style: const TextStyle(
                color:      Colors.white,
                fontWeight: FontWeight.w800,
                fontSize:   14,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _AppBarIconBtn extends StatelessWidget {
  final IconData     icon;
  final VoidCallback? onTap;
  const _AppBarIconBtn({required this.icon, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width:  36,
        height: 36,
        decoration: BoxDecoration(
          color:        DC.scaffold,
          borderRadius: BorderRadius.circular(10),
          border:       Border.all(color: DC.border),
        ),
        child: Icon(icon, color: DC.textMid, size: 18),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
//  SECTION HEADER
// ─────────────────────────────────────────────────────────────────────────────

class _SectionHeader extends StatelessWidget {
  final String title;
  const _SectionHeader({required this.title});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width:  3,
          height: 16,
          decoration: BoxDecoration(
            color:        DC.primary,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        const SizedBox(width: 8),
        Text(
          title,
          style: const TextStyle(
            color:         DC.textHigh,
            fontSize:      14,
            fontWeight:    FontWeight.w700,
            letterSpacing: 0.1,
          ),
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
//  HERO CHECK-IN CARD
// ─────────────────────────────────────────────────────────────────────────────

class _HeroCheckInCard extends StatelessWidget {
  final EmployeeDashboardViewModel vm;
  const _HeroCheckInCard({required this.vm});

  String _greeting() {
    final h = DateTime.now().hour;
    if (h < 12) return 'Good Morning';
    if (h < 17) return 'Good Afternoon';
    return 'Good Evening';
  }

  @override
  Widget build(BuildContext context) {
    final isOnline = vm.isCheckedIn;

    return _SaaSCard(
      borderColor: isOnline
          ? DC.green.withOpacity(0.30)
          : DC.border,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Greeting row ───────────────────────────────────────
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${_greeting()},',
                      style: const TextStyle(
                        color:    DC.textMid,
                        fontSize: 13,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      vm.employeeName.isNotEmpty
                          ? vm.employeeName
                          : 'Employee',
                      style: const TextStyle(
                        color:      DC.textHigh,
                        fontSize:   20,
                        fontWeight: FontWeight.w800,
                        height:     1.1,
                        letterSpacing: -0.3,
                      ),
                    ),
                  ],
                ),
              ),
              // Online / Offline badge
              _StatusBadge(isOnline: isOnline),
            ],
          ),

          const SizedBox(height: 14),
          const Divider(color: DC.border, height: 1),
          const SizedBox(height: 14),

          // ── Time boxes ─────────────────────────────────────────
          Row(
            children: [
              Expanded(
                child: _TimeBox(
                  icon:       Icons.login_rounded,
                  iconColor:  DC.primary,
                  label:      'Check In',
                  value:      isOnline ? '09:15 AM' : '--:--',
                  valueColor: DC.primary,
                  bgColor:    DC.primaryBg,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _TimeBox(
                  icon:       Icons.logout_rounded,
                  iconColor:  DC.textLow,
                  label:      'Check Out',
                  value:      '--:--',
                  valueColor: DC.textLow,
                  bgColor:    DC.scaffold,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _TimeBox(
                  icon:        Icons.timer_outlined,
                  iconColor:   DC.green,
                  label:       'Hours',
                  value:       isOnline ? '4h 32m' : '0h 00m',
                  valueColor:  DC.green,
                  bgColor:     DC.greenBg,
                  borderColor: DC.green.withOpacity(0.25),
                ),
              ),
            ],
          ),

          const SizedBox(height: 14),

          // ── Check In / Out button ───────────────────────────────
          GestureDetector(
            onTap: () => vm.toggleCheckIn(),
            child: Container(
              width:  double.infinity,
              height: 48,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                gradient: LinearGradient(
                  colors: isOnline
                      ? [const Color(0xFF059669), DC.green]
                      : [DC.primary, DC.primaryLt],
                  begin: Alignment.centerLeft,
                  end:   Alignment.centerRight,
                ),
                boxShadow: [
                  BoxShadow(
                    color:      (isOnline ? DC.green : DC.primary)
                        .withOpacity(0.30),
                    blurRadius: 14,
                    offset:     const Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width:  26,
                    height: 26,
                    decoration: BoxDecoration(
                      color:  Colors.white.withOpacity(0.2),
                      shape:  BoxShape.circle,
                    ),
                    child: Icon(
                      isOnline
                          ? Icons.logout_rounded
                          : Icons.play_arrow_rounded,
                      color: Colors.white,
                      size:  16,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Text(
                    isOnline ? 'CHECK OUT' : 'CHECK IN',
                    style: const TextStyle(
                      color:         Colors.white,
                      fontSize:      14,
                      fontWeight:    FontWeight.w700,
                      letterSpacing: 1.6,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _StatusBadge extends StatelessWidget {
  final bool isOnline;
  const _StatusBadge({required this.isOnline});

  @override
  Widget build(BuildContext context) {
    final color = isOnline ? DC.green : DC.red;
    final bg    = isOnline ? DC.greenBg : DC.redBg;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color:        bg,
        borderRadius: BorderRadius.circular(20),
        border:       Border.all(color: color.withOpacity(0.35)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width:  7,
            height: 7,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: color,
            ),
          ),
          const SizedBox(width: 5),
          Text(
            isOnline ? 'Online' : 'Offline',
            style: TextStyle(
              color:      color,
              fontSize:   11,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _TimeBox extends StatelessWidget {
  final IconData icon;
  final Color    iconColor;
  final String   label;
  final String   value;
  final Color    valueColor;
  final Color    bgColor;
  final Color?   borderColor;

  const _TimeBox({
    required this.icon,
    required this.iconColor,
    required this.label,
    required this.value,
    required this.valueColor,
    required this.bgColor,
    this.borderColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 6),
      decoration: BoxDecoration(
        color:        bgColor,
        borderRadius: BorderRadius.circular(10),
        border:       Border.all(color: borderColor ?? DC.border),
      ),
      child: Column(
        children: [
          Icon(icon, color: iconColor, size: 16),
          const SizedBox(height: 5),
          FittedBox(
            child: Text(
              value,
              style: TextStyle(
                color:      valueColor,
                fontSize:   12,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: const TextStyle(
              color:    DC.textLow,
              fontSize: 9,
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
//  TODAY'S SUMMARY ROW
// ─────────────────────────────────────────────────────────────────────────────

class _TodaySummaryRow extends StatelessWidget {
  final EmployeeDashboardViewModel vm;
  const _TodaySummaryRow({required this.vm});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _SummaryCard(
            label:       'Visits Today',
            value:       '${vm.visitsToday}',
            color:       DC.primary,
            bgColor:     DC.primaryBg,
            icon:        Icons.store_mall_directory_outlined,
            trend:       '+2 yesterday',
            trendUp:     true,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _SummaryCard(
            label:   'Orders Today',
            value:   '${vm.ordersToday}',
            color:   DC.purple,
            bgColor: DC.purpleBg,
            icon:    Icons.receipt_long_outlined,
            trend:   'Pending: 3',
            trendUp: false,
          ),
        ),
      ],
    );
  }
}

class _SummaryCard extends StatelessWidget {
  final String   label, value, trend;
  final Color    color, bgColor;
  final IconData icon;
  final bool     trendUp;

  const _SummaryCard({
    required this.label,
    required this.value,
    required this.color,
    required this.bgColor,
    required this.icon,
    required this.trend,
    required this.trendUp,
  });

  @override
  Widget build(BuildContext context) {
    final trendColor = trendUp ? DC.green : DC.amber;
    final trendBg    = trendUp ? DC.greenBg : DC.amberBg;

    return _SaaSCard(
      borderColor: color.withOpacity(0.18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // ── Icon badge (fixed size) ──────────────────────────
              Container(
                width:  36,
                height: 36,
                decoration: BoxDecoration(
                  color:        bgColor,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, color: color, size: 18),
              ),
              const Spacer(),
              // ── Trend chip — constrained so it never overflows ──
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 90),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 6, vertical: 3),
                  decoration: BoxDecoration(
                    color:        trendBg,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        trendUp
                            ? Icons.trending_up_rounded
                            : Icons.pending_outlined,
                        color: trendColor,
                        size:  10,
                      ),
                      const SizedBox(width: 3),
                      Flexible(
                        child: Text(
                          trend,
                          style: TextStyle(
                            color:      trendColor,
                            fontSize:   8,
                            fontWeight: FontWeight.w700,
                          ),
                          overflow:   TextOverflow.ellipsis,
                          maxLines:   1,
                          softWrap:   false,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            value,
            style: TextStyle(
              color:      color,
              fontSize:   28,
              fontWeight: FontWeight.w800,
              height:     1,
            ),
          ),
          const SizedBox(height: 3),
          Text(
            label,
            style: const TextStyle(
              color:      DC.textMid,
              fontSize:   11,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 10),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value:           0.6,
              backgroundColor: color.withOpacity(0.10),
              valueColor:      AlwaysStoppedAnimation<Color>(color),
              minHeight:       3,
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
//  OVERVIEW CHART ROW
// ─────────────────────────────────────────────────────────────────────────────

class _OverviewChartRow extends StatelessWidget {
  final EmployeeDashboardViewModel vm;
  const _OverviewChartRow({required this.vm});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _ChartCard(
            title:       'NEXT ORDERS',
            subtitle:    'Pending: 3 · Scheduled: 2',
            value:       '5 total',
            color:       DC.purple,
            bgColor:     DC.purpleBg,
            icon:        Icons.pending_actions_outlined,
            chartColor:  DC.purple,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _ChartCard(
            title:      'NEXT REVENUE',
            subtitle:   'Current Potential',
            value:      '₹84,200',
            color:      DC.green,
            bgColor:    DC.greenBg,
            icon:       Icons.trending_up_rounded,
            chartColor: DC.green,
          ),
        ),
      ],
    );
  }
}

class _ChartCard extends StatelessWidget {
  final String   title, subtitle, value;
  final Color    color, bgColor, chartColor;
  final IconData icon;

  const _ChartCard({
    required this.title,
    required this.subtitle,
    required this.value,
    required this.color,
    required this.bgColor,
    required this.icon,
    required this.chartColor,
  });

  @override
  Widget build(BuildContext context) {
    return _SaaSCard(
      borderColor: color.withOpacity(0.18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width:  32,
                height: 32,
                decoration: BoxDecoration(
                  color:        bgColor,
                  borderRadius: BorderRadius.circular(9),
                ),
                child: Icon(icon, color: color, size: 16),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(
                    color:         color,
                    fontSize:      9,
                    fontWeight:    FontWeight.w800,
                    letterSpacing: 0.8,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: const TextStyle(
              color:      DC.textHigh,
              fontSize:   16,
              fontWeight: FontWeight.w800,
            ),
          ),
          Text(
            subtitle,
            style: const TextStyle(
              color:    DC.textMid,
              fontSize: 9,
              height:   1.4,
            ),
          ),
          const SizedBox(height: 8),
          SizedBox(
            height: 44,
            child: CustomPaint(
              painter: _MiniSparklinePainter(color: chartColor),
              size:    Size.infinite,
            ),
          ),
          const SizedBox(height: 4),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: ['S', 'M', 'W', 'T', 'F', 'S', 'S']
                .map((d) => Text(d,
                    style: const TextStyle(
                        color: DC.textLow, fontSize: 7)))
                .toList(),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
//  METRIC CARDS ROW
// ─────────────────────────────────────────────────────────────────────────────

class _MetricCardsRow extends StatelessWidget {
  final EmployeeDashboardViewModel vm;
  const _MetricCardsRow({required this.vm});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Expanded(child: _FieldMasteryCard()),
        const SizedBox(width: 10),
        Expanded(child: _PerformanceCard()),
      ],
    );
  }
}

class _FieldMasteryCard extends StatelessWidget {
  const _FieldMasteryCard();

  @override
  Widget build(BuildContext context) {
    return _SaaSCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width:  36,
            height: 36,
            decoration: BoxDecoration(
              color:        DC.primaryBg,
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(Icons.insights_outlined,
                color: DC.primary, size: 18),
          ),
          const SizedBox(height: 10),
          const Text(
            'Field Mastery',
            style: TextStyle(
              color:      DC.textHigh,
              fontSize:   13,
              fontWeight: FontWeight.w700,
            ),
          ),
          const Text(
            'CAPABILITIES',
            style: TextStyle(
              color:         DC.textLow,
              fontSize:      8,
              letterSpacing: 1.1,
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 96,
            child: CustomPaint(
              painter: _RadarChartPainter(color: DC.primary),
              size:    Size.infinite,
            ),
          ),
        ],
      ),
    );
  }
}

class _PerformanceCard extends StatelessWidget {
  const _PerformanceCard();

  @override
  Widget build(BuildContext context) {
    final vm = Provider.of<EmployeeDashboardViewModel>(context);
    return _SaaSCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width:  36,
            height: 36,
            decoration: BoxDecoration(
              color:        DC.greenBg,
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(Icons.bar_chart_rounded,
                color: DC.green, size: 18),
          ),
          const SizedBox(height: 10),
          const Text(
            'Performance',
            style: TextStyle(
              color:      DC.textHigh,
              fontSize:   13,
              fontWeight: FontWeight.w700,
            ),
          ),
          const Text(
            'DAILY OVERVIEW',
            style: TextStyle(
              color:         DC.textLow,
              fontSize:      8,
              letterSpacing: 1.1,
            ),
          ),
          const SizedBox(height: 14),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _RingChart(
                value:   (vm.visitsToday / vm.visitTarget.toDouble())
                    .clamp(0.0, 1.0),
                color:   DC.primary,
                label:   'VISITS',
                current: vm.visitsToday,
                total:   vm.visitTarget,
              ),
              _RingChart(
                value:   vm.tasksTotal > 0
                    ? (vm.tasksDone / vm.tasksTotal).clamp(0.0, 1.0)
                    : 0.0,
                color:   DC.green,
                label:   'TASKS',
                current: vm.tasksDone,
                total:   vm.tasksTotal,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
//  BOTTOM CARDS ROW
// ─────────────────────────────────────────────────────────────────────────────

class _BottomCardsRow extends StatelessWidget {
  final EmployeeDashboardViewModel vm;
  const _BottomCardsRow({required this.vm});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const _NextTargetCard(),
        const SizedBox(height: 12),
        _OperationalLogCard(activities: vm.recentActivities),
      ],
    );
  }
}

class _NextTargetCard extends StatelessWidget {
  const _NextTargetCard();

  @override
  Widget build(BuildContext context) {
    return _SaaSCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Header row ─────────────────────────────────────────
          Row(
            children: [
              Container(
                width:  32,
                height: 32,
                decoration: BoxDecoration(
                  color:        DC.primaryBg,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(Icons.my_location_rounded,
                    color: DC.primary, size: 16),
              ),
              const SizedBox(width: 10),
              const Expanded(
                child: Text(
                  'Next Target',
                  style: TextStyle(
                    color:      DC.textHigh,
                    fontSize:   13,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color:        DC.redBg,
                  borderRadius: BorderRadius.circular(12),
                  border:       Border.all(color: DC.red.withOpacity(0.35)),
                ),
                child: const Text(
                  'CRITICAL',
                  style: TextStyle(
                    color:         DC.red,
                    fontSize:      7,
                    fontWeight:    FontWeight.w700,
                    letterSpacing: 0.5,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),

          // ── Body ───────────────────────────────────────────────
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Global Tech\nSolutions HQ',
                      style: TextStyle(
                        color:      DC.textHigh,
                        fontSize:   15,
                        fontWeight: FontWeight.w800,
                        height:     1.25,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: const [
                        Icon(Icons.location_on_outlined,
                            color: DC.textLow, size: 13),
                        SizedBox(width: 3),
                        Flexible(
                          child: Text(
                            'SECTOR 4, NORTH ZONE',
                            style: TextStyle(
                              color:         DC.textLow,
                              fontSize:      9,
                              letterSpacing: 0.6,
                              fontWeight:    FontWeight.w600,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    Row(
                      children: [
                        _TravelChip(
                          icon:  Icons.timer_outlined,
                          label: 'TRAVEL',
                          value: '18 mins',
                          color: DC.primary,
                        ),
                        const SizedBox(width: 16),
                        _TravelChip(
                          icon:  Icons.route_outlined,
                          label: 'DISTANCE',
                          value: '4.2 km',
                          color: DC.purple,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),

              // ── Map thumbnail ─────────────────────────────────
              Stack(
                children: [
                  Container(
                    width:  104,
                    height: 96,
                    decoration: BoxDecoration(
                      color:        DC.scaffold,
                      borderRadius: BorderRadius.circular(12),
                      border:       Border.all(color: DC.border),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: CustomPaint(
                        painter: _MapDotLinePainter(),
                        size:    Size.infinite,
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 5, left: 0, right: 0,
                    child: Center(
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 7, vertical: 3),
                        decoration: BoxDecoration(
                          color:        DC.card,
                          borderRadius: BorderRadius.circular(6),
                          border:       Border.all(color: DC.border),
                          boxShadow: const [
                            BoxShadow(
                                color:      DC.shadow,
                                blurRadius: 4),
                          ],
                        ),
                        child: const Text(
                          'TAP TO VIEW',
                          style: TextStyle(
                            color:         DC.textMid,
                            fontSize:      7,
                            fontWeight:    FontWeight.w700,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _TravelChip extends StatelessWidget {
  final IconData icon;
  final String   label, value;
  final Color    color;

  const _TravelChip({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, size: 11, color: color),
            const SizedBox(width: 4),
            Text(
              label,
              style: const TextStyle(
                color:         DC.textLow,
                fontSize:      8,
                letterSpacing: 0.6,
              ),
            ),
          ],
        ),
        const SizedBox(height: 2),
        Text(
          value,
          style: TextStyle(
            color:      color,
            fontSize:   13,
            fontWeight: FontWeight.w800,
          ),
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
//  OPERATIONAL LOG CARD
// ─────────────────────────────────────────────────────────────────────────────

class _OperationalLogCard extends StatelessWidget {
  final List<DashboardActivityItem> activities;
  const _OperationalLogCard({required this.activities});

  @override
  Widget build(BuildContext context) {
    final List<DashboardActivityItem> entries = activities.isNotEmpty
        ? activities
        : const [
            DashboardActivityItem(
              type:     'checkin',
              title:    'Visit Start',
              subtitle: 'Started visit at ReatchAll Partner Store A',
              time:     '02:01 PM',
            ),
          ];

    return _SaaSCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            children: [
              Container(
                width:  30,
                height: 30,
                decoration: BoxDecoration(
                  color:        DC.primaryBg,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(Icons.history_rounded,
                    color: DC.primary, size: 16),
              ),
              const SizedBox(width: 8),
              const Expanded(
                child: Text(
                  'Operational Log',
                  style: TextStyle(
                    color:      DC.textHigh,
                    fontSize:   13,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const Text(
                'HISTORY',
                style: TextStyle(
                  color:         DC.primary,
                  fontSize:      9,
                  fontWeight:    FontWeight.w700,
                  letterSpacing: 0.5,
                ),
              ),
              const Icon(Icons.chevron_right_rounded,
                  color: DC.primary, size: 14),
            ],
          ),
          const SizedBox(height: 14),

          // Log entries
          ...entries.take(3).map((a) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: _LogEntry(
                  iconColor: _logColor(a.type),
                  icon:      _logIcon(a.type),
                  title:     a.title.toUpperCase(),
                  subtitle:  a.subtitle,
                  time:      a.time,
                ),
              )),

          const Divider(color: DC.border, height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'AUTO-UPDATING LIVE',
                style: TextStyle(
                  color:         DC.textLow,
                  fontSize:      8,
                  letterSpacing: 0.8,
                ),
              ),
              Row(
                children: [
                  Container(
                    width:  6,
                    height: 6,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: DC.green,
                    ),
                  ),
                  const SizedBox(width: 4),
                  const Text(
                    'ACTIVE INTEL',
                    style: TextStyle(
                      color:         DC.green,
                      fontSize:      8,
                      fontWeight:    FontWeight.w700,
                      letterSpacing: 0.5,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  IconData _logIcon(String type) {
    switch (type) {
      case 'visit':   return Icons.store_mall_directory_outlined;
      case 'order':   return Icons.receipt_long_outlined;
      case 'checkin': return Icons.check_circle_outline_rounded;
      default:        return Icons.info_outline_rounded;
    }
  }

  Color _logColor(String type) {
    switch (type) {
      case 'visit':   return DC.primary;
      case 'order':   return DC.purple;
      case 'checkin': return DC.green;
      default:        return DC.textLow;
    }
  }
}

class _LogEntry extends StatelessWidget {
  final IconData icon;
  final Color    iconColor;
  final String   title, subtitle, time;

  const _LogEntry({
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.subtitle,
    required this.time,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width:  32,
          height: 32,
          decoration: BoxDecoration(
            color:        iconColor.withOpacity(0.10),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, color: iconColor, size: 16),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Flexible(
                    child: Text(
                      title,
                      style: const TextStyle(
                        color:         DC.textHigh,
                        fontSize:      10,
                        fontWeight:    FontWeight.w700,
                        letterSpacing: 0.2,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  Row(
                    children: [
                      const Icon(Icons.access_time_rounded,
                          color: DC.textLow, size: 9),
                      const SizedBox(width: 2),
                      Text(
                        time,
                        style: const TextStyle(
                            color: DC.textLow, fontSize: 9),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 2),
              Text(
                subtitle,
                style: const TextStyle(
                    color: DC.textMid, fontSize: 9),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
//  RING CHART
// ─────────────────────────────────────────────────────────────────────────────

class _RingChart extends StatelessWidget {
  final double value;
  final Color  color;
  final String label;
  final int    current, total;

  const _RingChart({
    required this.value,
    required this.color,
    required this.label,
    required this.current,
    required this.total,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          width:  48,
          height: 48,
          child: CustomPaint(
            painter: _RingPainter(
                value: value.clamp(0.0, 1.0), color: color),
          ),
        ),
        const SizedBox(height: 6),
        Text(label,
            style: const TextStyle(
                color:         DC.textLow,
                fontSize:      8,
                letterSpacing: 0.8)),
        const SizedBox(height: 3),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
          decoration: BoxDecoration(
            color:        DC.scaffold,
            borderRadius: BorderRadius.circular(6),
            border:       Border.all(color: DC.border),
          ),
          child: Text(
            '$current / $total',
            style: TextStyle(
              color:      color,
              fontSize:   9,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
//  SIDE DRAWER  — logo at top, clean structure
// ─────────────────────────────────────────────────────────────────────────────

class _SideDrawer extends StatelessWidget {
  final EmployeeDashboardViewModel vm;
  final int                         selectedIndex;
  final List<_DrawerItem>           items;
  final ValueChanged<int>           onSelect;

  const _SideDrawer({
    required this.vm,
    required this.selectedIndex,
    required this.items,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    final mainItems  = items.where((i) => i.index <= 3).toList();
    final extraItems = items.where((i) => i.index > 3).toList();

    return Drawer(
      width:           272,
      backgroundColor: DC.card,
      child: Column(
        children: [
          // ── HEADER ─────────────────────────────────────────────
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(20, 52, 20, 22),
            decoration: const BoxDecoration(
              color:  DC.card,
              border: Border(
                bottom: BorderSide(color: DC.border, width: 1),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Logo + avatar row
                Row(
                  children: [
                    // 3D Shield logo
                    Stack(
                      alignment: Alignment.center,
                      children: [
                        Transform.translate(
                          offset: const Offset(0, 3),
                          child: Container(
                            width:  44,
                            height: 44,
                            decoration: BoxDecoration(
                              color:        const Color(0xFF1A3DBF),
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                        ),
                        Container(
                          width:  44,
                          height: 44,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(14),
                            gradient: const LinearGradient(
                              colors: [Color(0xFF4B6EF5), Color(0xFF2A4FE8)],
                              begin:  Alignment.topLeft,
                              end:    Alignment.bottomRight,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color:      DC.primary.withOpacity(0.35),
                                blurRadius: 10,
                                offset:     const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: const Center(
                            child: _ShieldCheckIcon(size: 24),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(width: 12),
                    // Brand
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        RichText(
                          text: const TextSpan(
                            children: [
                              TextSpan(
                                text: 'Track',
                                style: TextStyle(
                                  fontSize:   17,
                                  fontWeight: FontWeight.w300,
                                  color:      DC.textHigh,
                                ),
                              ),
                              TextSpan(
                                text: 'Force',
                                style: TextStyle(
                                  fontSize:   17,
                                  fontWeight: FontWeight.w800,
                                  color:      DC.primary,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const Text(
                          'WORKFORCE MANAGEMENT',
                          style: TextStyle(
                            color:         DC.textLow,
                            fontSize:      7.5,
                            letterSpacing: 1.2,
                            fontWeight:    FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 20),

                // Avatar + employee info
                Row(
                  children: [
                    Container(
                      width:  46,
                      height: 46,
                      decoration: BoxDecoration(
                        shape:    BoxShape.circle,
                        gradient: const LinearGradient(
                          colors: [DC.primary, DC.primaryLt],
                          begin:  Alignment.topLeft,
                          end:    Alignment.bottomRight,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color:      DC.primary.withOpacity(0.30),
                            blurRadius: 8,
                            offset:     const Offset(0, 3),
                          ),
                        ],
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        vm.employeeName.isNotEmpty
                            ? vm.employeeName[0].toUpperCase()
                            : 'E',
                        style: const TextStyle(
                          color:      Colors.white,
                          fontWeight: FontWeight.w800,
                          fontSize:   18,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            vm.employeeName.isNotEmpty
                                ? vm.employeeName
                                : 'Employee',
                            style: const TextStyle(
                              color:      DC.textHigh,
                              fontSize:   14,
                              fontWeight: FontWeight.w700,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 4),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 3),
                            decoration: BoxDecoration(
                              color:        DC.primaryBg,
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                  color: DC.primary.withOpacity(0.25)),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: const [
                                Icon(Icons.person_outline_rounded,
                                    color: DC.primary, size: 10),
                                SizedBox(width: 3),
                                Text(
                                  'Employee',
                                  style: TextStyle(
                                    color:      DC.primary,
                                    fontSize:   10,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // ── MENU ────────────────────────────────────────────────
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(
                  vertical: 10, horizontal: 12),
              children: [
                _sectionLabel('MAIN'),
                ...mainItems.map((item) => _DrawerTile(
                      item:        item,
                      isSelected:  selectedIndex == item.index,
                      onTap:       () => onSelect(item.index),
                    )),
                if (extraItems.isNotEmpty) ...[
                  const SizedBox(height: 4),
                  _sectionLabel('MORE'),
                  ...extraItems.map((item) => _DrawerTile(
                        item:       item,
                        isSelected: selectedIndex == item.index,
                        onTap:      () => onSelect(item.index),
                      )),
                ],
              ],
            ),
          ),

          // ── LOGOUT ──────────────────────────────────────────────
          Container(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
            decoration: const BoxDecoration(
              border: Border(
                  top: BorderSide(color: DC.border, width: 1)),
            ),
            child: GestureDetector(
              onTap: () => Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => const LoginScreen()),
                (route) => false,
              ),
              child: Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 16, vertical: 13),
                decoration: BoxDecoration(
                  color:        DC.redBg,
                  borderRadius: BorderRadius.circular(10),
                  border:       Border.all(color: DC.red.withOpacity(0.25)),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.logout_rounded, color: DC.red, size: 18),
                    SizedBox(width: 10),
                    Text(
                      'Logout',
                      style: TextStyle(
                        color:      DC.red,
                        fontWeight: FontWeight.w600,
                        fontSize:   14,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _sectionLabel(String text) => Padding(
        padding: const EdgeInsets.fromLTRB(8, 8, 8, 4),
        child: Text(
          text,
          style: const TextStyle(
            color:         DC.textLow,
            fontSize:      10,
            fontWeight:    FontWeight.w700,
            letterSpacing: 1.4,
          ),
        ),
      );
}

class _DrawerTile extends StatelessWidget {
  final _DrawerItem  item;
  final bool         isSelected;
  final VoidCallback onTap;

  const _DrawerTile({
    required this.item,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        margin:  const EdgeInsets.symmetric(vertical: 2),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
        decoration: BoxDecoration(
          color:        isSelected ? DC.primaryBg : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
          border:       Border.all(
            color: isSelected
                ? DC.primary.withOpacity(0.20)
                : Colors.transparent,
          ),
        ),
        child: Row(
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              width:  3,
              height: 18,
              decoration: BoxDecoration(
                color:        isSelected ? DC.primary : Colors.transparent,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(width: 10),
            Icon(
              item.icon,
              color: isSelected ? DC.primary : DC.textLow,
              size:  19,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                item.label,
                style: TextStyle(
                  color:      isSelected ? DC.textHigh : DC.textMid,
                  fontSize:   14,
                  fontWeight: isSelected
                      ? FontWeight.w600
                      : FontWeight.normal,
                ),
              ),
            ),
            if (isSelected)
              const Icon(Icons.chevron_right_rounded,
                  color: DC.primary, size: 16),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
//  SHARED SAAS CARD
// ─────────────────────────────────────────────────────────────────────────────

class _SaaSCard extends StatelessWidget {
  final Widget child;
  final Color? borderColor;

  const _SaaSCard({required this.child, this.borderColor});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color:        DC.card,
        borderRadius: BorderRadius.circular(16),
        border:       Border.all(color: borderColor ?? DC.border),
        boxShadow: const [
          BoxShadow(
            color:      DC.shadow,
            blurRadius: 12,
            offset:     Offset(0, 4),
          ),
          BoxShadow(
            color:      DC.shadowMd,
            blurRadius: 24,
            offset:     Offset(0, 8),
          ),
        ],
      ),
      child: child,
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
//  SHIELD + CHECK ICON (re-used from auth screens)
// ─────────────────────────────────────────────────────────────────────────────

class _ShieldCheckIcon extends StatelessWidget {
  final double size;
  const _ShieldCheckIcon({required this.size});

  @override
  Widget build(BuildContext context) =>
      CustomPaint(size: Size(size, size), painter: _ShieldCheckPainter());
}

class _ShieldCheckPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final shieldPaint = Paint()
      ..color       = Colors.white
      ..style       = PaintingStyle.stroke
      ..strokeWidth = w * 0.10
      ..strokeCap   = StrokeCap.round
      ..strokeJoin  = StrokeJoin.round;

    final shield = Path()
      ..moveTo(w * 0.50, h * 0.04)
      ..lineTo(w * 0.93, h * 0.22)
      ..cubicTo(w * 0.93, h * 0.60, w * 0.72, h * 0.86, w * 0.50, h * 0.97)
      ..cubicTo(w * 0.28, h * 0.86, w * 0.07, h * 0.60, w * 0.07, h * 0.22)
      ..close();
    canvas.drawPath(shield, shieldPaint);

    final checkPaint = Paint()
      ..color       = Colors.white
      ..style       = PaintingStyle.stroke
      ..strokeWidth = w * 0.115
      ..strokeCap   = StrokeCap.round
      ..strokeJoin  = StrokeJoin.round;

    final check = Path()
      ..moveTo(w * 0.28, h * 0.53)
      ..lineTo(w * 0.44, h * 0.68)
      ..lineTo(w * 0.72, h * 0.38);
    canvas.drawPath(check, checkPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter _) => false;
}

// ─────────────────────────────────────────────────────────────────────────────
//  CUSTOM PAINTERS — CHARTS
// ─────────────────────────────────────────────────────────────────────────────

class _MiniSparklinePainter extends CustomPainter {
  final Color color;
  const _MiniSparklinePainter({required this.color});

  static const List<double> _ptsA = [0.70, 0.55, 0.65, 0.40, 0.58, 0.45, 0.50];
  static const List<double> _ptsB = [0.65, 0.50, 0.58, 0.35, 0.42, 0.25, 0.18];

  @override
  void paint(Canvas canvas, Size size) {
    final pts  = color == DC.green ? _ptsB : _ptsA;
    final w    = size.width;
    final h    = size.height;
    final step = w / (pts.length - 1);

    // fill
    final fill = Path()..moveTo(0, pts[0] * h);
    for (int i = 1; i < pts.length; i++) fill.lineTo(i * step, pts[i] * h);
    fill..lineTo(w, h)..lineTo(0, h)..close();
    canvas.drawPath(
        fill, Paint()..color = color.withOpacity(0.08));

    // line
    final line = Path()..moveTo(0, pts[0] * h);
    for (int i = 1; i < pts.length; i++) line.lineTo(i * step, pts[i] * h);
    canvas.drawPath(
      line,
      Paint()
        ..color       = color
        ..style       = PaintingStyle.stroke
        ..strokeWidth = 1.8
        ..strokeCap   = StrokeCap.round
        ..strokeJoin  = StrokeJoin.round,
    );

    // dots
    for (int i = 0; i < pts.length; i++) {
      canvas.drawCircle(
          Offset(i * step, pts[i] * h), 2.5,
          Paint()..color = color);
    }
  }

  @override
  bool shouldRepaint(_MiniSparklinePainter old) => old.color != color;
}

class _RadarChartPainter extends CustomPainter {
  final Color color;
  const _RadarChartPainter({required this.color});

  static const List<double> _vals  = [0.85, 0.70, 0.75, 0.65, 0.80];
  static const List<String> _lbls  = ['Efficiency','Reliability','Speed','Accuracy','Engagement'];
  static const int    _sides       = 5;
  static const double _pi          = 3.14159265358979;

  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final cy = size.height / 2;
    final r  = (size.width < size.height ? size.width : size.height) / 2 - 14;

    final gridPaint = Paint()
      ..color       = DC.border
      ..style       = PaintingStyle.stroke
      ..strokeWidth = 1;

    for (int ring = 1; ring <= 3; ring++) {
      final rr    = r * ring / 3;
      final gPath = Path();
      for (int i = 0; i < _sides; i++) {
        final a = (i * 2 * _pi / _sides) - _pi / 2;
        final x = cx + rr * _cos(a);
        final y = cy + rr * _sin(a);
        i == 0 ? gPath.moveTo(x, y) : gPath.lineTo(x, y);
      }
      gPath.close();
      canvas.drawPath(gPath, gridPaint);
    }

    final polyPath = Path();
    for (int i = 0; i < _sides; i++) {
      final a = (i * 2 * _pi / _sides) - _pi / 2;
      final x = cx + r * _vals[i] * _cos(a);
      final y = cy + r * _vals[i] * _sin(a);
      i == 0 ? polyPath.moveTo(x, y) : polyPath.lineTo(x, y);
    }
    polyPath.close();

    canvas.drawPath(polyPath,
        Paint()..color = color.withOpacity(0.12));
    canvas.drawPath(
      polyPath,
      Paint()
        ..color       = color
        ..style       = PaintingStyle.stroke
        ..strokeWidth = 1.5,
    );

    final dotPaint = Paint()..color = color;
    for (int i = 0; i < _sides; i++) {
      final a = (i * 2 * _pi / _sides) - _pi / 2;
      canvas.drawCircle(
          Offset(cx + r * _vals[i] * _cos(a),
                 cy + r * _vals[i] * _sin(a)),
          2.8, dotPaint);
    }

    final tp = TextPainter(textDirection: TextDirection.ltr);
    for (int i = 0; i < _sides; i++) {
      final a  = (i * 2 * _pi / _sides) - _pi / 2;
      final lx = cx + (r + 12) * _cos(a);
      final ly = cy + (r + 12) * _sin(a);
      tp.text = TextSpan(
        text: _lbls[i],
        style: const TextStyle(
          color:      DC.textLow,
          fontSize:   7,
          fontWeight: FontWeight.w500,
        ),
      );
      tp.layout();
      tp.paint(canvas, Offset(lx - tp.width / 2, ly - tp.height / 2));
    }
  }

  double _cos(double a) {
    double r = 1, t = 1;
    for (int i = 1; i <= 12; i++) { t *= -a * a / ((2 * i - 1) * (2 * i)); r += t; }
    return r;
  }

  double _sin(double a) {
    double r = 0, t = a;
    for (int i = 1; i <= 12; i++) { r += t; t *= -a * a / ((2 * i) * (2 * i + 1)); }
    return r;
  }

  @override
  bool shouldRepaint(_RadarChartPainter old) => old.color != color;
}

class _RingPainter extends CustomPainter {
  final double value;
  final Color  color;
  const _RingPainter({required this.value, required this.color});
  static const double _pi = 3.14159265358979;

  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final cy = size.height / 2;
    final r  = size.width / 2 - 4;

    // track
    canvas.drawCircle(
      Offset(cx, cy), r,
      Paint()
        ..color       = DC.border
        ..style       = PaintingStyle.stroke
        ..strokeWidth = 5,
    );
    // progress
    canvas.drawArc(
      Rect.fromCircle(center: Offset(cx, cy), radius: r),
      -_pi / 2,
      value.clamp(0.0, 1.0) * 2 * _pi,
      false,
      Paint()
        ..color       = color
        ..style       = PaintingStyle.stroke
        ..strokeWidth = 5
        ..strokeCap   = StrokeCap.round,
    );
    // center text
    final tp = TextPainter(
      text: TextSpan(
        text: '${(value * 100).round()}%',
        style: TextStyle(
          color:      color,
          fontSize:   10,
          fontWeight: FontWeight.w800,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    tp.paint(canvas,
        Offset(cx - tp.width / 2, cy - tp.height / 2));
  }

  @override
  bool shouldRepaint(_RingPainter old) =>
      old.value != value || old.color != color;
}

class _MapDotLinePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final gridPaint = Paint()
      ..color       = DC.border
      ..strokeWidth = 0.5;

    for (int i = 0; i <= 4; i++) {
      final y = size.height * i / 4;
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
    }
    for (int i = 0; i <= 7; i++) {
      final x = size.width * i / 7;
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), gridPaint);
    }

    final start = Offset(size.width * .22, size.height * .75);
    final end   = Offset(size.width * .75, size.height * .22);

    canvas.drawLine(
      start, end,
      Paint()
        ..color       = DC.primary.withOpacity(0.5)
        ..strokeWidth = 1.5,
    );

    canvas.drawCircle(start, 6,
        Paint()..color = DC.primary);
    canvas.drawCircle(end, 5,
        Paint()
          ..color       = DC.primary
          ..style       = PaintingStyle.stroke
          ..strokeWidth = 2);
    canvas.drawCircle(end, 2,
        Paint()..color = DC.primary);
  }

  @override
  bool shouldRepaint(_) => false;
}