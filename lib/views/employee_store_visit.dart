// // store_visits_screen.dart
// //
// // Flutter implementation of the Store Visits screen.
// // Architecture : MVVM  (Model → ViewModel → View)
// // Layout       : Mobile-first, no overflow, SafeArea aware
// // Back button  : Leading icon in AppBar (top-left)
// // No bottom navigation bar.

// import 'package:flutter/material.dart';

// // ════════════════════════════════════════════════════════
// // THEME / DESIGN TOKENS
// // ════════════════════════════════════════════════════════

// abstract class AppColors {
//   static const bg            = Color(0xFF0D1117);
//   static const surface       = Color(0xFF161B27);
//   static const surface2      = Color(0xFF1E2536);
//   static const border        = Color(0x12FFFFFF);
//   static const accent        = Color(0xFF4F8EF7);
//   static const accentSoft    = Color(0x264F8EF7);
//   static const green         = Color(0xFF22C55E);
//   static const greenSoft     = Color(0x1F22C55E);
//   static const orange        = Color(0xFFF59E0B);
//   static const red           = Color(0xFFEF4444);
//   static const redSoft       = Color(0x1AEF4444);
//   static const textPrimary   = Color(0xFFE8EAF0);
//   static const textSecondary = Color(0xFF8B93A8);
//   static const textMuted     = Color(0xFF5A6275);
// }

// // ════════════════════════════════════════════════════════
// // MODEL
// // ════════════════════════════════════════════════════════

// enum VisitStatus { completed, inProgress, notVisit, followUp }

// class StoreVisit {
//   final String index;
//   final String name;
//   final String? locationLabel;
//   final String time;
//   final String? duration;
//   final VisitStatus status;

//   const StoreVisit({
//     required this.index,
//     required this.name,
//     this.locationLabel,
//     required this.time,
//     this.duration,
//     required this.status,
//   });
// }

// class DailySummary {
//   final int completed;
//   final int inProgress;
//   final int notVisit;
//   final int followUp;

//   const DailySummary({
//     required this.completed,
//     required this.inProgress,
//     required this.notVisit,
//     required this.followUp,
//   });
// }

// // ════════════════════════════════════════════════════════
// // VIEW-MODEL
// // ════════════════════════════════════════════════════════

// enum VisitFilter { all, completed, inProgress, notVisit, followUp }

// class StoreVisitsViewModel extends ChangeNotifier {
//   VisitFilter _activeFilter = VisitFilter.all;
//   VisitFilter get activeFilter => _activeFilter;

//   final List<StoreVisit> _visits = const [
//     StoreVisit(
//       index: '1',
//       name: 'ReatchAll Partner Store A',
//       locationLabel: 'Location data not available',
//       time: '02:01 PM',
//       duration: '---',
//       status: VisitStatus.completed,
//     ),
//   ];

//   List<StoreVisit> get visibleVisits {
//     if (_activeFilter == VisitFilter.all) return _visits;
//     final map = {
//       VisitFilter.completed : VisitStatus.completed,
//       VisitFilter.inProgress: VisitStatus.inProgress,
//       VisitFilter.notVisit  : VisitStatus.notVisit,
//       VisitFilter.followUp  : VisitStatus.followUp,
//     };
//     return _visits.where((v) => v.status == map[_activeFilter]).toList();
//   }

//   DailySummary get summary => DailySummary(
//     completed : _visits.where((v) => v.status == VisitStatus.completed).length,
//     inProgress: _visits.where((v) => v.status == VisitStatus.inProgress).length,
//     notVisit  : _visits.where((v) => v.status == VisitStatus.notVisit).length,
//     followUp  : _visits.where((v) => v.status == VisitStatus.followUp).length,
//   );

//   int get locationCount => _visits.length;

//   void selectFilter(VisitFilter f) {
//     if (_activeFilter == f) return;
//     _activeFilter = f;
//     notifyListeners();
//   }

//   void onDirections(StoreVisit v) => debugPrint('[VM] Directions → ${v.name}');
//   void onCallStore(StoreVisit v)  => debugPrint('[VM] Call store  → ${v.name}');
// }

// // ════════════════════════════════════════════════════════
// // ENTRY
// // ════════════════════════════════════════════════════════

// void main() {
//   runApp(
//     MaterialApp(
//       debugShowCheckedModeBanner: false,
//       theme: ThemeData.dark().copyWith(scaffoldBackgroundColor: AppColors.bg),
//       home: const StoreVisitsPage(),
//     ),
//   );
// }

// class StoreVisitsPage extends StatefulWidget {
//   const StoreVisitsPage({super.key});

//   @override
//   State<StoreVisitsPage> createState() => _StoreVisitsPageState();
// }

// class _StoreVisitsPageState extends State<StoreVisitsPage> {
//   final StoreVisitsViewModel _vm = StoreVisitsViewModel();

//   @override
//   void dispose() { _vm.dispose(); super.dispose(); }

//   @override
//   Widget build(BuildContext context) => ListenableBuilder(
//         listenable: _vm,
//         builder: (context, _) => _StoreVisitsView(vm: _vm),
//       );
// }

// // ════════════════════════════════════════════════════════
// // VIEW
// // ════════════════════════════════════════════════════════

// class _StoreVisitsView extends StatelessWidget {
//   final StoreVisitsViewModel vm;
//   const _StoreVisitsView({required this.vm});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColors.bg,
//       appBar: _buildAppBar(context),
//       body: SafeArea(
//         top: false,
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             _buildPageTitle(),
//             _buildFilterRow(),
//             Expanded(child: _buildScrollBody()),
//           ],
//         ),
//       ),
//     );
//   }

//   // ── APP BAR ──────────────────────────────────────────
//   PreferredSizeWidget _buildAppBar(BuildContext context) {
//     return AppBar(
//       backgroundColor: AppColors.surface,
//       elevation: 0,
//       scrolledUnderElevation: 0,
//       // ◀ BACK BUTTON
//       leading: Padding(
//         padding: const EdgeInsets.only(left: 12),
//         child: Center(
//           child: _RoundBtn(
//             icon: Icons.arrow_back_ios_new_rounded,
//             onTap: () => Navigator.of(context).maybePop(),
//           ),
//         ),
//       ),
//       titleSpacing: 6,
//       title: Row(
//         children: [
//           Container(
//             width: 30, height: 30,
//             decoration: BoxDecoration(
//               color: AppColors.accent,
//               borderRadius: BorderRadius.circular(8),
//             ),
//             child: const Icon(Icons.store, color: Colors.white, size: 16),
//           ),
//           const SizedBox(width: 8),
//           const Text(
//             'My Visits',
//             style: TextStyle(
//               fontSize: 14,
//               fontWeight: FontWeight.w700,
//               color: AppColors.textPrimary,
//               letterSpacing: -0.4,
//             ),
//           ),
//         ],
//       ),
//       actions: [
//         _RoundBtn(
//           icon: Icons.light_mode_outlined,
//           color: AppColors.orange,
//           onTap: () {},
//         ),
//         const SizedBox(width: 8),
//         // Bell + badge
//         Stack(
//           clipBehavior: Clip.none,
//           children: [
//             _RoundBtn(icon: Icons.notifications_outlined, onTap: () {}),
//             Positioned(
//               top: 2, right: 2,
//               child: Container(
//                 padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
//                 decoration: BoxDecoration(
//                   color: AppColors.red,
//                   borderRadius: BorderRadius.circular(10),
//                   border: Border.all(color: AppColors.surface, width: 1.5),
//                 ),
//                 child: const Text(
//                   '14',
//                   style: TextStyle(
//                     fontSize: 8,
//                     fontWeight: FontWeight.w800,
//                     color: Colors.white,
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//         const SizedBox(width: 8),
//         // Avatar
//         Container(
//           width: 34, height: 34,
//           decoration: BoxDecoration(
//             color: AppColors.surface2,
//             borderRadius: BorderRadius.circular(10),
//             border: Border.all(color: AppColors.border),
//           ),
//           child: const Icon(
//             Icons.person_outline_rounded,
//             color: AppColors.textSecondary,
//             size: 18,
//           ),
//         ),
//         const SizedBox(width: 12),
//       ],
//       bottom: PreferredSize(
//         preferredSize: const Size.fromHeight(0.5),
//         child: Container(height: 0.5, color: AppColors.border),
//       ),
//     );
//   }

//   // ── PAGE TITLE ───────────────────────────────────────
//   Widget _buildPageTitle() => const Padding(
//         padding: EdgeInsets.fromLTRB(16, 20, 16, 6),
//         child: Text(
//           'Store Visits',
//           style: TextStyle(
//             fontSize: 26,
//             fontWeight: FontWeight.w800,
//             color: AppColors.textPrimary,
//             letterSpacing: -0.6,
//           ),
//         ),
//       );

//   // ── FILTER ROW ───────────────────────────────────────
//   Widget _buildFilterRow() {
//     const chips = [
//       (VisitFilter.all,        'All'),
//       (VisitFilter.completed,  'Completed'),
//       (VisitFilter.inProgress, 'In Progress'),
//       (VisitFilter.notVisit,   'Not Visit'),
//       (VisitFilter.followUp,   'Follow Up'),
//     ];

//     return SizedBox(
//       height: 46,
//       child: ListView(
//         scrollDirection: Axis.horizontal,
//         padding: const EdgeInsets.symmetric(horizontal: 16),
//         children: [
//           ...chips.map((c) => Padding(
//                 padding: const EdgeInsets.only(right: 6, top: 4, bottom: 4),
//                 child: _FilterChip(
//                   label: c.$2,
//                   active: vm.activeFilter == c.$1,
//                   onTap: () => vm.selectFilter(c.$1),
//                 ),
//               )),
//           // Calendar
//           Padding(
//             padding: const EdgeInsets.only(right: 6, top: 4, bottom: 4),
//             child: _RoundBtn(
//               icon: Icons.calendar_today_rounded,
//               size: 36,
//               radius: 10,
//               iconSize: 15,
//               onTap: () {},
//             ),
//           ),
//           // Locations pill
//           Padding(
//             padding: const EdgeInsets.symmetric(vertical: 4),
//             child: Container(
//               padding: const EdgeInsets.symmetric(horizontal: 12),
//               decoration: BoxDecoration(
//                 color: AppColors.surface2,
//                 borderRadius: BorderRadius.circular(20),
//                 border: Border.all(color: AppColors.border),
//               ),
//               child: Row(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   Container(
//                     width: 8, height: 8,
//                     decoration: const BoxDecoration(
//                       color: AppColors.accent,
//                       shape: BoxShape.circle,
//                     ),
//                   ),
//                   const SizedBox(width: 6),
//                   Text(
//                     '${vm.locationCount} LOCATIONS',
//                     style: const TextStyle(
//                       fontSize: 11,
//                       fontWeight: FontWeight.w700,
//                       color: AppColors.textPrimary,
//                       letterSpacing: 0.6,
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

//   // ── SCROLL BODY ──────────────────────────────────────
//   Widget _buildScrollBody() {
//     return SingleChildScrollView(
//       padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
//       child: Column(
//         children: [
//           ...vm.visibleVisits.map((v) => Padding(
//                 padding: const EdgeInsets.only(bottom: 12),
//                 child: _VisitCard(
//                   visit: v,
//                   onDirections: () => vm.onDirections(v),
//                   onCallStore: () => vm.onCallStore(v),
//                 ),
//               )),
//           if (vm.visibleVisits.isEmpty)
//             Padding(
//               padding: const EdgeInsets.symmetric(vertical: 48),
//               child: Center(
//                 child: Text(
//                   'No visits for this filter.',
//                   style: TextStyle(
//                     color: AppColors.textMuted.withOpacity(0.6),
//                     fontSize: 14,
//                   ),
//                 ),
//               ),
//             ),
//           const SizedBox(height: 4),
//           _TodaySummaryCard(summary: vm.summary),
//         ],
//       ),
//     );
//   }
// }

// // ════════════════════════════════════════════════════════
// // REUSABLE COMPONENTS
// // ════════════════════════════════════════════════════════

// class _RoundBtn extends StatelessWidget {
//   final IconData icon;
//   final VoidCallback onTap;
//   final Color color;
//   final double size;
//   final double radius;
//   final double iconSize;

//   const _RoundBtn({
//     required this.icon,
//     required this.onTap,
//     this.color    = AppColors.textSecondary,
//     this.size     = 34,
//     this.radius   = 10,
//     this.iconSize = 17,
//   });

//   @override
//   Widget build(BuildContext context) => GestureDetector(
//         onTap: onTap,
//         child: Container(
//           width: size, height: size,
//           decoration: BoxDecoration(
//             color: AppColors.surface2,
//             borderRadius: BorderRadius.circular(radius),
//             border: Border.all(color: AppColors.border),
//           ),
//           child: Icon(icon, size: iconSize, color: color),
//         ),
//       );
// }

// class _FilterChip extends StatelessWidget {
//   final String label;
//   final bool active;
//   final VoidCallback onTap;

//   const _FilterChip({
//     required this.label,
//     required this.active,
//     required this.onTap,
//   });

//   @override
//   Widget build(BuildContext context) => GestureDetector(
//         onTap: onTap,
//         child: AnimatedContainer(
//           duration: const Duration(milliseconds: 160),
//           padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
//           decoration: BoxDecoration(
//             color: active ? AppColors.accentSoft : AppColors.surface,
//             borderRadius: BorderRadius.circular(20),
//             border: Border.all(
//               color: active
//                   ? AppColors.accent.withOpacity(0.5)
//                   : AppColors.border,
//             ),
//           ),
//           child: Text(
//             label,
//             style: TextStyle(
//               fontSize: 12,
//               fontWeight: FontWeight.w600,
//               color: active ? Colors.white : AppColors.textSecondary,
//             ),
//           ),
//         ),
//       );
// }

// // ── Status helpers ────────────────────────────────────
// extension _StatusExt on VisitStatus {
//   String get label {
//     switch (this) {
//       case VisitStatus.completed:  return 'COMPLETED';
//       case VisitStatus.inProgress: return 'IN PROGRESS';
//       case VisitStatus.notVisit:   return 'NOT VISIT';
//       case VisitStatus.followUp:   return 'FOLLOW UP';
//     }
//   }

//   String get displayName {
//     switch (this) {
//       case VisitStatus.completed:  return 'Completed';
//       case VisitStatus.inProgress: return 'In Progress';
//       case VisitStatus.notVisit:   return 'Not Visit';
//       case VisitStatus.followUp:   return 'Follow Up';
//     }
//   }

//   Color get color {
//     switch (this) {
//       case VisitStatus.completed:  return AppColors.green;
//       case VisitStatus.inProgress: return AppColors.accent;
//       case VisitStatus.notVisit:   return AppColors.red;
//       case VisitStatus.followUp:   return AppColors.orange;
//     }
//   }

//   Color get softColor {
//     switch (this) {
//       case VisitStatus.completed:  return AppColors.greenSoft;
//       case VisitStatus.inProgress: return AppColors.accentSoft;
//       case VisitStatus.notVisit:   return AppColors.redSoft;
//       case VisitStatus.followUp:   return const Color(0x1AF59E0B);
//     }
//   }

//   IconData get icon {
//     switch (this) {
//       case VisitStatus.completed:  return Icons.check_circle_rounded;
//       case VisitStatus.inProgress: return Icons.near_me_rounded;
//       case VisitStatus.notVisit:   return Icons.close_rounded;
//       case VisitStatus.followUp:   return Icons.info_outline_rounded;
//     }
//   }
// }

// // ── Visit Card ────────────────────────────────────────
// class _VisitCard extends StatelessWidget {
//   final StoreVisit visit;
//   final VoidCallback onDirections;
//   final VoidCallback onCallStore;

//   const _VisitCard({
//     required this.visit,
//     required this.onDirections,
//     required this.onCallStore,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         color: AppColors.surface,
//         borderRadius: BorderRadius.circular(16),
//         border: Border.all(color: AppColors.border),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           // Title row + status badge
//           Row(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       '${visit.index}. ${visit.name}',
//                       style: const TextStyle(
//                         fontSize: 14,
//                         fontWeight: FontWeight.w600,
//                         color: AppColors.textPrimary,
//                       ),
//                     ),
//                     if (visit.locationLabel != null) ...[
//                       const SizedBox(height: 5),
//                       Row(
//                         children: [
//                           const Icon(Icons.location_on_outlined,
//                               size: 12, color: AppColors.textMuted),
//                           const SizedBox(width: 4),
//                           Flexible(
//                             child: Text(
//                               visit.locationLabel!,
//                               style: const TextStyle(
//                                 fontSize: 11,
//                                 color: AppColors.textMuted,
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//                     ],
//                   ],
//                 ),
//               ),
//               const SizedBox(width: 10),
//               Container(
//                 padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
//                 decoration: BoxDecoration(
//                   color: visit.status.softColor,
//                   borderRadius: BorderRadius.circular(20),
//                 ),
//                 child: Text(
//                   visit.status.label,
//                   style: TextStyle(
//                     fontSize: 10,
//                     fontWeight: FontWeight.w700,
//                     color: visit.status.color,
//                     letterSpacing: 0.4,
//                   ),
//                 ),
//               ),
//             ],
//           ),
//           const SizedBox(height: 12),

//           // Meta chips
//           Row(
//             children: [
//               _MetaChip(icon: Icons.access_time_rounded, label: visit.time),
//               const SizedBox(width: 8),
//               _MetaChip(
//                   icon: Icons.grid_3x3_rounded,
//                   label: visit.duration ?? '---'),
//             ],
//           ),
//           const SizedBox(height: 14),

//           // Action buttons
//           Row(
//             children: [
//               Expanded(
//                 child: _ActionBtn(
//                   icon: Icons.near_me_rounded,
//                   label: 'Directions',
//                   color: AppColors.accent,
//                   softColor: AppColors.accentSoft,
//                   onTap: onDirections,
//                 ),
//               ),
//               const SizedBox(width: 10),
//               Expanded(
//                 child: _ActionBtn(
//                   icon: Icons.phone_outlined,
//                   label: 'Call Store',
//                   color: AppColors.green,
//                   softColor: AppColors.greenSoft,
//                   onTap: onCallStore,
//                 ),
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
// }

// class _MetaChip extends StatelessWidget {
//   final IconData icon;
//   final String label;
//   const _MetaChip({required this.icon, required this.label});

//   @override
//   Widget build(BuildContext context) => Container(
//         padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
//         decoration: BoxDecoration(
//           color: AppColors.surface2,
//           borderRadius: BorderRadius.circular(8),
//         ),
//         child: Row(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             Icon(icon, size: 12, color: AppColors.textMuted),
//             const SizedBox(width: 5),
//             Text(
//               label,
//               style: const TextStyle(
//                 fontSize: 11,
//                 fontWeight: FontWeight.w500,
//                 color: AppColors.textSecondary,
//               ),
//             ),
//           ],
//         ),
//       );
// }

// class _ActionBtn extends StatelessWidget {
//   final IconData icon;
//   final String label;
//   final Color color;
//   final Color softColor;
//   final VoidCallback onTap;

//   const _ActionBtn({
//     required this.icon,
//     required this.label,
//     required this.color,
//     required this.softColor,
//     required this.onTap,
//   });

//   @override
//   Widget build(BuildContext context) => GestureDetector(
//         onTap: onTap,
//         child: Container(
//           padding: const EdgeInsets.symmetric(vertical: 10),
//           decoration: BoxDecoration(
//             color: softColor,
//             borderRadius: BorderRadius.circular(10),
//             border: Border.all(color: color.withOpacity(0.25)),
//           ),
//           child: Row(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               Icon(icon, size: 14, color: color),
//               const SizedBox(width: 6),
//               Text(
//                 label,
//                 style: TextStyle(
//                   fontSize: 12,
//                   fontWeight: FontWeight.w600,
//                   color: color,
//                 ),
//               ),
//             ],
//           ),
//         ),
//       );
// }

// // ── Today's Summary Card ──────────────────────────────
// class _TodaySummaryCard extends StatelessWidget {
//   final DailySummary summary;
//   const _TodaySummaryCard({required this.summary});

//   @override
//   Widget build(BuildContext context) {
//     final rows = [
//       (VisitStatus.completed,  summary.completed),
//       (VisitStatus.inProgress, summary.inProgress),
//       (VisitStatus.notVisit,   summary.notVisit),
//       (VisitStatus.followUp,   summary.followUp),
//     ];

//     return Container(
//       decoration: BoxDecoration(
//         color: AppColors.surface,
//         borderRadius: BorderRadius.circular(16),
//         border: Border.all(color: AppColors.border),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           // Header
//           Padding(
//             padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
//             child: Row(
//               children: [
//                 Container(
//                   width: 32, height: 32,
//                   decoration: BoxDecoration(
//                     color: AppColors.accentSoft,
//                     borderRadius: BorderRadius.circular(9),
//                   ),
//                   child: const Icon(
//                     Icons.location_on_rounded,
//                     size: 16,
//                     color: AppColors.accent,
//                   ),
//                 ),
//                 const SizedBox(width: 10),
//                 const Text(
//                   "Today's Summary",
//                   style: TextStyle(
//                     fontSize: 16,
//                     fontWeight: FontWeight.w700,
//                     color: AppColors.textPrimary,
//                     letterSpacing: -0.2,
//                   ),
//                 ),
//               ],
//             ),
//           ),

//           const Divider(
//               color: AppColors.border, height: 0.5, thickness: 0.5),

//           // Rows
//           ...rows.asMap().entries.map((e) {
//             final isLast = e.key == rows.length - 1;
//             final status = e.value.$1;
//             final count  = e.value.$2;
//             return Column(
//               children: [
//                 Padding(
//                   padding: const EdgeInsets.symmetric(
//                       horizontal: 16, vertical: 13),
//                   child: Row(
//                     children: [
//                       Container(
//                         width: 32, height: 32,
//                         decoration: BoxDecoration(
//                           color: status.softColor,
//                           borderRadius: BorderRadius.circular(9),
//                         ),
//                         child: Icon(status.icon,
//                             size: 16, color: status.color),
//                       ),
//                       const SizedBox(width: 12),
//                       Expanded(
//                         child: Text(
//                           status.displayName,
//                           style: const TextStyle(
//                             fontSize: 14,
//                             fontWeight: FontWeight.w500,
//                             color: AppColors.textPrimary,
//                           ),
//                         ),
//                       ),
//                       Text(
//                         '$count',
//                         style: TextStyle(
//                           fontSize: 18,
//                           fontWeight: FontWeight.w700,
//                           color: count > 0
//                               ? status.color
//                               : AppColors.textMuted,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//                 if (!isLast)
//                   const Divider(
//                     color: AppColors.border,
//                     height: 0.5,
//                     thickness: 0.5,
//                     indent: 16,
//                     endIndent: 16,
//                   ),
//               ],
//             );
//           }),

//           const SizedBox(height: 4),
//         ],
//       ),
//     );
//   }
// }
// store_visits_screen.dart
//
// Flutter implementation of the Store Visits screen — Light Theme Edition.
// Architecture : MVVM  (Model → ViewModel → View)
// Layout       : Mobile-first, no overflow, SafeArea aware
// Design       : Consistent with MyTasksScreen / dashboard light SaaS theme
// Back button  : Leading icon in AppBar (top-left)
// No bottom navigation bar.

import 'package:flutter/material.dart';

// ════════════════════════════════════════════════════════
// DESIGN TOKENS  — import from shared app_colors.dart in production
// ════════════════════════════════════════════════════════

abstract class AppColors {
  // Backgrounds
  static const Color scaffold      = Color(0xFFF5F7FA);
  static const Color card          = Color(0xFFFFFFFF);
  static const Color cardAlt       = Color(0xFFF9FAFB);
  static const Color panelBg       = Color(0xFFEEF2F7);

  // Borders & dividers
  static const Color border        = Color(0xFFE4E9F0);
  static const Color divider       = Color(0xFFF0F2F6);

  // Text
  static const Color textPrimary   = Color(0xFF111827);
  static const Color textSecondary = Color(0xFF4B5563);
  static const Color textMuted     = Color(0xFF9CA3AF);

  // Accents
  static const Color blue          = Color(0xFF0EA5E9);
  static const Color blueSoft      = Color(0xFFE0F2FE);
  static const Color green         = Color(0xFF10B981);
  static const Color greenSoft     = Color(0xFFD1FAE5);
  static const Color orange        = Color(0xFFF59E0B);
  static const Color orangeSoft    = Color(0xFFFEF3C7);
  static const Color red           = Color(0xFFEF4444);
  static const Color redSoft       = Color(0xFFFEE2E2);
  static const Color purple        = Color(0xFF6366F1);
  static const Color purpleSoft    = Color(0xFFEDE9FE);

  // Shadows
  static const Color shadowLight   = Color(0x0A000000);
  static const Color shadowMid     = Color(0x14000000);
}

abstract class AppTextStyles {
  static const TextStyle labelXS = TextStyle(
    fontSize: 9,
    fontWeight: FontWeight.w700,
    letterSpacing: 0.7,
    color: AppColors.textMuted,
  );

  static const TextStyle labelSM = TextStyle(
    fontSize: 10,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.5,
    color: AppColors.textMuted,
  );

  static const TextStyle bodySM = TextStyle(
    fontSize: 11,
    color: AppColors.textSecondary,
  );

  static const TextStyle bodyMD = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w500,
    color: AppColors.textPrimary,
  );

  static const TextStyle titleSM = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w700,
    letterSpacing: 0.2,
    color: AppColors.textPrimary,
  );

  static const TextStyle titleMD = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    height: 1.3,
    color: AppColors.textPrimary,
  );

  static const TextStyle heading = TextStyle(
    fontSize: 22,
    fontWeight: FontWeight.w800,
    letterSpacing: -0.5,
    color: AppColors.textPrimary,
  );
}

// Shared card decoration helper — mirrors MyTasksScreen
BoxDecoration _cardDecoration({double radius = 14, Color? color}) =>
    BoxDecoration(
      color: color ?? AppColors.card,
      borderRadius: BorderRadius.circular(radius),
      border: Border.all(color: AppColors.border),
      boxShadow: const [
        BoxShadow(color: AppColors.shadowLight, blurRadius: 8, offset: Offset(0, 2)),
        BoxShadow(color: AppColors.shadowMid,   blurRadius: 1, offset: Offset(0, 1)),
      ],
    );

// ════════════════════════════════════════════════════════
// MODEL
// ════════════════════════════════════════════════════════

enum VisitStatus { completed, inProgress, notVisit, followUp }

class StoreVisit {
  final String index;
  final String name;
  final String? locationLabel;
  final String time;
  final String? duration;
  final VisitStatus status;

  const StoreVisit({
    required this.index,
    required this.name,
    this.locationLabel,
    required this.time,
    this.duration,
    required this.status,
  });
}

class DailySummary {
  final int completed;
  final int inProgress;
  final int notVisit;
  final int followUp;

  const DailySummary({
    required this.completed,
    required this.inProgress,
    required this.notVisit,
    required this.followUp,
  });
}

// ════════════════════════════════════════════════════════
// VIEW-MODEL
// ════════════════════════════════════════════════════════

enum VisitFilter { all, completed, inProgress, notVisit, followUp }

class StoreVisitsViewModel extends ChangeNotifier {
  VisitFilter _activeFilter = VisitFilter.all;
  VisitFilter get activeFilter => _activeFilter;

  final List<StoreVisit> _visits = const [
    StoreVisit(
      index: '1',
      name: 'ReatchAll Partner Store A',
      locationLabel: 'Location data not available',
      time: '02:01 PM',
      duration: '---',
      status: VisitStatus.completed,
    ),
  ];

  List<StoreVisit> get visibleVisits {
    if (_activeFilter == VisitFilter.all) return _visits;
    final map = {
      VisitFilter.completed : VisitStatus.completed,
      VisitFilter.inProgress: VisitStatus.inProgress,
      VisitFilter.notVisit  : VisitStatus.notVisit,
      VisitFilter.followUp  : VisitStatus.followUp,
    };
    return _visits.where((v) => v.status == map[_activeFilter]).toList();
  }

  DailySummary get summary => DailySummary(
    completed : _visits.where((v) => v.status == VisitStatus.completed).length,
    inProgress: _visits.where((v) => v.status == VisitStatus.inProgress).length,
    notVisit  : _visits.where((v) => v.status == VisitStatus.notVisit).length,
    followUp  : _visits.where((v) => v.status == VisitStatus.followUp).length,
  );

  int get locationCount => _visits.length;

  void selectFilter(VisitFilter f) {
    if (_activeFilter == f) return;
    _activeFilter = f;
    notifyListeners();
  }

  void onDirections(StoreVisit v) => debugPrint('[VM] Directions → ${v.name}');
  void onCallStore(StoreVisit v)  => debugPrint('[VM] Call store  → ${v.name}');
}

// ════════════════════════════════════════════════════════
// STATUS EXTENSION  — display helpers, no UI logic
// ════════════════════════════════════════════════════════

extension VisitStatusX on VisitStatus {
  String get label {
    switch (this) {
      case VisitStatus.completed:  return 'COMPLETED';
      case VisitStatus.inProgress: return 'IN PROGRESS';
      case VisitStatus.notVisit:   return 'NOT VISIT';
      case VisitStatus.followUp:   return 'FOLLOW UP';
    }
  }

  String get displayName {
    switch (this) {
      case VisitStatus.completed:  return 'Completed';
      case VisitStatus.inProgress: return 'In Progress';
      case VisitStatus.notVisit:   return 'Not Visit';
      case VisitStatus.followUp:   return 'Follow Up';
    }
  }

  Color get color {
    switch (this) {
      case VisitStatus.completed:  return AppColors.green;
      case VisitStatus.inProgress: return AppColors.blue;
      case VisitStatus.notVisit:   return AppColors.red;
      case VisitStatus.followUp:   return AppColors.orange;
    }
  }

  Color get softColor {
    switch (this) {
      case VisitStatus.completed:  return AppColors.greenSoft;
      case VisitStatus.inProgress: return AppColors.blueSoft;
      case VisitStatus.notVisit:   return AppColors.redSoft;
      case VisitStatus.followUp:   return AppColors.orangeSoft;
    }
  }

  IconData get icon {
    switch (this) {
      case VisitStatus.completed:  return Icons.check_circle_rounded;
      case VisitStatus.inProgress: return Icons.near_me_rounded;
      case VisitStatus.notVisit:   return Icons.cancel_outlined;
      case VisitStatus.followUp:   return Icons.info_outline_rounded;
    }
  }
}

// ════════════════════════════════════════════════════════
// ENTRY POINT
// ════════════════════════════════════════════════════════

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: AppColors.scaffold,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.blue,
          brightness: Brightness.light,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.card,
          surfaceTintColor: Colors.transparent,
          elevation: 0,
          scrolledUnderElevation: 0,
          foregroundColor: AppColors.textPrimary,
        ),
      ),
      home: const StoreVisitsPage(),
    ),
  );
}

// ════════════════════════════════════════════════════════
// PAGE  (Stateful shell — owns ViewModel lifetime only)
// ════════════════════════════════════════════════════════

class StoreVisitsPage extends StatefulWidget {
  const StoreVisitsPage({super.key});

  @override
  State<StoreVisitsPage> createState() => _StoreVisitsPageState();
}

class _StoreVisitsPageState extends State<StoreVisitsPage> {
  final StoreVisitsViewModel _vm = StoreVisitsViewModel();

  @override
  void dispose() {
    _vm.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => ListenableBuilder(
        listenable: _vm,
        builder: (context, _) => _StoreVisitsView(vm: _vm),
      );
}

// ════════════════════════════════════════════════════════
// VIEW  (stateless, receives ViewModel)
// ════════════════════════════════════════════════════════

class _StoreVisitsView extends StatelessWidget {
  final StoreVisitsViewModel vm;
  const _StoreVisitsView({required this.vm});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffold,
      appBar: _StoreVisitsAppBar(),
      body: SafeArea(
        top: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _PageHeader(locationCount: vm.locationCount),
            _VisitFilterRow(vm: vm),
            Expanded(child: _ScrollBody(vm: vm)),
          ],
        ),
      ),
    );
  }
}

// ════════════════════════════════════════════════════════
// APP BAR
// ════════════════════════════════════════════════════════

class _StoreVisitsAppBar extends StatelessWidget implements PreferredSizeWidget {
  const _StoreVisitsAppBar();

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight + 0.5);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: AppColors.card,
      elevation: 0,
      scrolledUnderElevation: 0,
      leading: Padding(
        padding: const EdgeInsets.only(left: 12),
        child: Center(
          child: _IconButton(
            icon: Icons.arrow_back_ios_new_rounded,
            onTap: () => Navigator.of(context).maybePop(),
          ),
        ),
      ),
      titleSpacing: 6,
      title: Row(
        children: [
          Container(
            width: 30,
            height: 30,
            decoration: BoxDecoration(
              color: AppColors.blue,
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(Icons.store_rounded, color: Colors.white, size: 16),
          ),
          const SizedBox(width: 8),
          Text(
            'My Visits',
            style: AppTextStyles.titleMD.copyWith(
              fontSize: 15,
              fontWeight: FontWeight.w700,
              letterSpacing: -0.3,
            ),
          ),
        ],
      ),
      actions: [
        _IconButton(
          icon: Icons.wb_sunny_outlined,
          iconColor: AppColors.orange,
          onTap: () {},
        ),
        const SizedBox(width: 8),
        _NotificationButton(),
        const SizedBox(width: 8),
        _AvatarButton(),
        const SizedBox(width: 12),
      ],
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(0.5),
        child: Container(height: 0.5, color: AppColors.border),
      ),
    );
  }
}

class _NotificationButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        _IconButton(icon: Icons.notifications_outlined, onTap: () {}),
        Positioned(
          top: 1,
          right: 1,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
            decoration: BoxDecoration(
              color: AppColors.red,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: AppColors.card, width: 1.5),
            ),
            child: const Text(
              '14',
              style: TextStyle(
                fontSize: 8,
                fontWeight: FontWeight.w800,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _AvatarButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 34,
      height: 34,
      decoration: BoxDecoration(
        color: AppColors.panelBg,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.border),
      ),
      child: const Icon(
        Icons.person_outline_rounded,
        color: AppColors.textMuted,
        size: 18,
      ),
    );
  }
}

// ════════════════════════════════════════════════════════
// PAGE HEADER  — title + breadcrumb tag
// ════════════════════════════════════════════════════════

class _PageHeader extends StatelessWidget {
  final int locationCount;
  const _PageHeader({required this.locationCount});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Breadcrumb tag — mirrors MyTasksScreen pattern
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
            decoration: BoxDecoration(
              color: AppColors.blueSoft,
              borderRadius: BorderRadius.circular(6),
              border: Border.all(color: AppColors.blue.withOpacity(0.2)),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.store_rounded, color: AppColors.blue, size: 10),
                const SizedBox(width: 5),
                Text(
                  'STORE VISITS',
                  style: AppTextStyles.labelXS.copyWith(color: AppColors.blue),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          RichText(
            text: TextSpan(
              children: [
                TextSpan(text: 'Store ', style: AppTextStyles.heading),
                TextSpan(
                  text: 'Visits',
                  style: AppTextStyles.heading.copyWith(color: AppColors.blue),
                ),
              ],
            ),
          ),
          const SizedBox(height: 3),
          Text(
            'Track your daily visit activity',
            style: AppTextStyles.bodySM,
          ),
        ],
      ),
    );
  }
}

// ════════════════════════════════════════════════════════
// FILTER ROW
// ════════════════════════════════════════════════════════

class _VisitFilterRow extends StatelessWidget {
  final StoreVisitsViewModel vm;
  const _VisitFilterRow({required this.vm});

  static const _chips = [
    (VisitFilter.all,        'All'),
    (VisitFilter.completed,  'Completed'),
    (VisitFilter.inProgress, 'In Progress'),
    (VisitFilter.notVisit,   'Not Visit'),
    (VisitFilter.followUp,   'Follow Up'),
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 48,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        children: [
          ..._chips.map(
            (c) => Padding(
              padding: const EdgeInsets.only(right: 6, top: 4, bottom: 4),
              child: VisitFilterChip(
                label: c.$2,
                active: vm.activeFilter == c.$1,
                onTap: () => vm.selectFilter(c.$1),
              ),
            ),
          ),
          // Calendar button
          Padding(
            padding: const EdgeInsets.only(right: 8, top: 4, bottom: 4),
            child: _IconButton(
              icon: Icons.calendar_today_rounded,
              size: 36,
              radius: 10,
              iconSize: 15,
              onTap: () {},
            ),
          ),
          // Location count pill
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: _LocationsPill(count: vm.locationCount),
          ),
        ],
      ),
    );
  }
}

class _LocationsPill extends StatelessWidget {
  final int count;
  const _LocationsPill({required this.count});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.border),
        boxShadow: const [
          BoxShadow(color: AppColors.shadowLight, blurRadius: 4, offset: Offset(0, 1)),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 7,
            height: 7,
            decoration: const BoxDecoration(
              color: AppColors.blue,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 6),
          Text(
            '$count LOCATIONS',
            style: AppTextStyles.labelSM.copyWith(
              color: AppColors.textPrimary,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

// ════════════════════════════════════════════════════════
// SCROLL BODY
// ════════════════════════════════════════════════════════

class _ScrollBody extends StatelessWidget {
  final StoreVisitsViewModel vm;
  const _ScrollBody({required this.vm});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 32),
      child: Column(
        children: [
          if (vm.visibleVisits.isEmpty)
            const _EmptyState()
          else
            ...vm.visibleVisits.map(
              (v) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: VisitCard(
                  visit: v,
                  onDirections: () => vm.onDirections(v),
                  onCallStore:  () => vm.onCallStore(v),
                ),
              ),
            ),
          const SizedBox(height: 8),
          TodaySummaryCard(summary: vm.summary),
        ],
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 48),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                color: AppColors.panelBg,
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.border),
              ),
              child: const Icon(Icons.storefront_outlined, color: AppColors.textMuted, size: 24),
            ),
            const SizedBox(height: 12),
            Text('No visits for this filter', style: AppTextStyles.bodyMD.copyWith(color: AppColors.textSecondary)),
          ],
        ),
      ),
    );
  }
}

// ════════════════════════════════════════════════════════
// REUSABLE COMPONENTS
// ════════════════════════════════════════════════════════

/// Shared icon button — used in AppBar and filter row.
class _IconButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  final Color iconColor;
  final double size;
  final double radius;
  final double iconSize;

  const _IconButton({
    required this.icon,
    required this.onTap,
    this.iconColor = AppColors.textSecondary,
    this.size      = 34,
    this.radius    = 10,
    this.iconSize  = 17,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: BorderRadius.circular(radius),
          border: Border.all(color: AppColors.border),
          boxShadow: const [
            BoxShadow(color: AppColors.shadowLight, blurRadius: 4, offset: Offset(0, 1)),
          ],
        ),
        child: Icon(icon, size: iconSize, color: iconColor),
      ),
    );
  }
}

/// Reusable filter chip — consistent with TaskFilterChip in MyTasksScreen.
class VisitFilterChip extends StatelessWidget {
  final String label;
  final bool active;
  final VoidCallback onTap;

  const VisitFilterChip({
    super.key,
    required this.label,
    required this.active,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
        decoration: BoxDecoration(
          color: active ? AppColors.blue.withOpacity(0.08) : AppColors.card,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: active ? AppColors.blue.withOpacity(0.35) : AppColors.border,
          ),
          boxShadow: active
              ? []
              : const [
                  BoxShadow(color: AppColors.shadowLight, blurRadius: 4, offset: Offset(0, 1)),
                ],
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: active ? AppColors.blue : AppColors.textSecondary,
          ),
        ),
      ),
    );
  }
}

/// Visit card — public and reusable.
class VisitCard extends StatelessWidget {
  final StoreVisit visit;
  final VoidCallback onDirections;
  final VoidCallback onCallStore;

  const VisitCard({
    super.key,
    required this.visit,
    required this.onDirections,
    required this.onCallStore,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: _cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Title row + status badge
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${visit.index}. ${visit.name}',
                      style: AppTextStyles.titleMD,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    if (visit.locationLabel != null) ...[
                      const SizedBox(height: 5),
                      Row(
                        children: [
                          const Icon(Icons.location_on_outlined,
                              size: 12, color: AppColors.textMuted),
                          const SizedBox(width: 4),
                          Flexible(
                            child: Text(
                              visit.locationLabel!,
                              style: AppTextStyles.bodySM,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(width: 10),
              VisitStatusBadge(status: visit.status),
            ],
          ),
          const SizedBox(height: 12),

          // Meta chips
          Row(
            children: [
              VisitMetaChip(icon: Icons.access_time_rounded, label: visit.time),
              const SizedBox(width: 8),
              VisitMetaChip(icon: Icons.timelapse_rounded, label: visit.duration ?? '---'),
            ],
          ),
          const SizedBox(height: 14),

          // Action buttons
          Row(
            children: [
              Expanded(
                child: VisitActionButton(
                  icon: Icons.near_me_rounded,
                  label: 'Directions',
                  color: AppColors.blue,
                  softColor: AppColors.blueSoft,
                  onTap: onDirections,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: VisitActionButton(
                  icon: Icons.phone_outlined,
                  label: 'Call Store',
                  color: AppColors.green,
                  softColor: AppColors.greenSoft,
                  onTap: onCallStore,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Status badge — reusable across list items and detail screens.
class VisitStatusBadge extends StatelessWidget {
  final VisitStatus status;
  const VisitStatusBadge({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: status.softColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: status.color.withOpacity(0.25)),
      ),
      child: Text(
        status.label,
        style: TextStyle(
          fontSize: 9,
          fontWeight: FontWeight.w800,
          color: status.color,
          letterSpacing: 0.5,
        ),
      ),
    );
  }
}

/// Meta info chip (time, duration) — reusable.
class VisitMetaChip extends StatelessWidget {
  final IconData icon;
  final String label;
  const VisitMetaChip({super.key, required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.panelBg,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12, color: AppColors.textMuted),
          const SizedBox(width: 5),
          Text(label, style: AppTextStyles.bodySM),
        ],
      ),
    );
  }
}

/// Action button (Directions / Call Store) — reusable.
class VisitActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final Color softColor;
  final VoidCallback onTap;

  const VisitActionButton({
    super.key,
    required this.icon,
    required this.label,
    required this.color,
    required this.softColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 11),
        decoration: BoxDecoration(
          color: softColor,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: color.withOpacity(0.25)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 14, color: color),
            const SizedBox(width: 6),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ════════════════════════════════════════════════════════
// TODAY'S SUMMARY CARD  — public & reusable
// ════════════════════════════════════════════════════════

class TodaySummaryCard extends StatelessWidget {
  final DailySummary summary;
  const TodaySummaryCard({super.key, required this.summary});

  @override
  Widget build(BuildContext context) {
    final rows = [
      (VisitStatus.completed,  summary.completed),
      (VisitStatus.inProgress, summary.inProgress),
      (VisitStatus.notVisit,   summary.notVisit),
      (VisitStatus.followUp,   summary.followUp),
    ];

    return Container(
      decoration: _cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
            child: Row(
              children: [
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: AppColors.blueSoft,
                    borderRadius: BorderRadius.circular(9),
                    border: Border.all(color: AppColors.blue.withOpacity(0.2)),
                  ),
                  child: const Icon(
                    Icons.bar_chart_rounded,
                    size: 16,
                    color: AppColors.blue,
                  ),
                ),
                const SizedBox(width: 10),
                Text(
                  "Today's Summary",
                  style: AppTextStyles.titleMD.copyWith(fontSize: 15),
                ),
              ],
            ),
          ),

          const Divider(color: AppColors.divider, height: 0.5, thickness: 0.5),

          // Summary rows
          ...rows.asMap().entries.map((e) {
            final isLast = e.key == rows.length - 1;
            final status = e.value.$1;
            final count  = e.value.$2;
            return _SummaryRow(
              status: status,
              count: count,
              showDivider: !isLast,
            );
          }),

          const SizedBox(height: 4),
        ],
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  final VisitStatus status;
  final int count;
  final bool showDivider;

  const _SummaryRow({
    required this.status,
    required this.count,
    required this.showDivider,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          child: Row(
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: status.softColor,
                  borderRadius: BorderRadius.circular(9),
                  border: Border.all(color: status.color.withOpacity(0.2)),
                ),
                child: Icon(status.icon, size: 16, color: status.color),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  status.displayName,
                  style: AppTextStyles.bodyMD,
                ),
              ),
              Text(
                '$count',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: count > 0 ? status.color : AppColors.textMuted,
                ),
              ),
            ],
          ),
        ),
        if (showDivider)
          const Divider(
            color: AppColors.divider,
            height: 0.5,
            thickness: 0.5,
            indent: 16,
            endIndent: 16,
          ),
      ],
    );
  }
}