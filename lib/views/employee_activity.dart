// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';

// import '../models/employee_activity_model.dart';
// import '../viewmodels/employee_activity_viewmodel.dart';

// // ─────────────────────────────────────────────────────────────
// // CONSTANTS
// // ─────────────────────────────────────────────────────────────

// abstract class AppColors {
//   static const background     = Color(0xFF0B0F1C);
//   static const surface        = Color(0xFF111827);
//   static const surfaceCard    = Color(0xFF141E2E);
//   static const border         = Color(0xFF1E2D40);
//   static const accent         = Color(0xFF38BDF8);
//   static const accentMuted    = Color(0xFF1E3A4A);
//   static const textPrimary    = Colors.white;
//   static const textSecondary  = Color(0xFF8CA0B8);
//   static const textMuted      = Color(0xFF4A6080);
//   static const badgeBg        = Color(0xFF1E3A4A);
//   static const iconTeal       = Color(0xFF38BDF8);
//   static const iconTealMuted  = Color(0xFF0E2A3A);
//   static const notifDot       = Color(0xFF38BDF8);
// }

// abstract class AppSizes {
//   // Padding / spacing
//   static const double pagePaddingH   = 20.0;
//   static const double pagePaddingV   = 24.0;
//   static const double cardRadius     = 18.0;
//   static const double itemRadius     = 12.0;
//   static const double iconBoxSize    = 48.0;
//   static const double iconBoxRadius  = 12.0;
//   static const double avatarSize     = 40.0;
//   static const double borderWidth    = 1.0;

//   // Typography
//   static const double titleLarge     = 26.0;
//   static const double titleMedium    = 18.0;
//   static const double titleSmall     = 15.0;
//   static const double bodyMedium     = 13.0;
//   static const double bodySmall      = 11.5;
//   static const double labelSmall     = 10.0;

//   // Compact (screens < 350px)
//   static const double titleLargeCompact  = 20.0;
//   static const double titleMediumCompact = 15.0;
//   static const double pagePaddingHCompact = 14.0;
// }

// abstract class AppStrings {
//   static const appTitle        = 'Activity Log';
//   static const appSubtitle     = 'Your chronological field performance history';
//   static const exportLog       = 'Export Log';
//   static const timelineHistory = 'Timeline History';
//   static const searchHint      = 'Quick search...';
//   static const employeeRole    = 'EMPLOYEE';
//   static const employeeName    = 'ReatchAll Employee';
//   static const visitStart      = 'VISIT START';
//   static const visitDesc       = 'Started visit at ReatchAll Partner Store A';
//   static const visitDate       = '3/20/2026';
//   static const visitTime       = '02:01 PM';
// }

// // ─────────────────────────────────────────────────────────────
// // MAIN SCREEN
// // ─────────────────────────────────────────────────────────────

// class ActivityLogScreen extends StatefulWidget {
//   const ActivityLogScreen({super.key});

//   @override
//   State<ActivityLogScreen> createState() => _ActivityLogScreenState();
// }

// class _ActivityLogScreenState extends State<ActivityLogScreen> {
//   @override
//   void initState() {
//     super.initState();
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       context.read<EmployeeActivityViewModel>().fetchTimelineHistory();
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     final vm = Provider.of<EmployeeActivityViewModel>(context);
//     final width = MediaQuery.of(context).size.width;
//     final isCompact = width < 350;

//     return Scaffold(
//       backgroundColor: AppColors.background,
//       body: SafeArea(
//         child: Column(
//           children: [
//             _TopBar(isCompact: isCompact),
//             Expanded(
//               child: SingleChildScrollView(
//                 physics: const BouncingScrollPhysics(),
//                 padding: EdgeInsets.symmetric(
//                   horizontal: isCompact
//                       ? AppSizes.pagePaddingHCompact
//                       : AppSizes.pagePaddingH,
//                   vertical: AppSizes.pagePaddingV,
//                 ),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     _PageHeader(isCompact: isCompact),
//                     const SizedBox(height: 28),
//                     if (vm.isLoading)
//                       _TimelineLoadingCard(isCompact: isCompact)
//                     else if (vm.error != null)
//                       _TimelineErrorCard(
//                         isCompact: isCompact,
//                         message: vm.error!,
//                         onRetry: () => vm.fetchTimelineHistory(),
//                       )
//                     else
//                       _TimelineCard(
//                         section: vm.timelineSection!,
//                         isCompact: isCompact,
//                       ),
//                   ],
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// // ─────────────────────────────────────────────────────────────
// // TOP BAR
// // ─────────────────────────────────────────────────────────────

// class _TopBar extends StatelessWidget {
//   final bool isCompact;
//   const _TopBar({required this.isCompact});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: EdgeInsets.symmetric(
//         horizontal: isCompact
//             ? AppSizes.pagePaddingHCompact
//             : AppSizes.pagePaddingH,
//         vertical: 10,
//       ),
//       decoration: const BoxDecoration(
//         color: AppColors.background,
//         border: Border(
//           bottom: BorderSide(color: AppColors.border, width: AppSizes.borderWidth),
//         ),
//       ),
//       child: Row(
//         children: [
//           // Search bar
//           Flexible(
//             child: _SearchBar(isCompact: isCompact),
//           ),
//           const SizedBox(width: 10),
//           _ThemeToggleBtn(),
//           const SizedBox(width: 8),
//           _NotificationBtn(),
//           if (!isCompact) ...[
//             const SizedBox(width: 12),
//             _UserChip(),
//           ] else ...[
//             const SizedBox(width: 8),
//             _AvatarOnly(),
//           ],
//         ],
//       ),
//     );
//   }
// }

// class _SearchBar extends StatelessWidget {
//   final bool isCompact;
//   const _SearchBar({required this.isCompact});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       height: 38,
//       decoration: BoxDecoration(
//         color: AppColors.surface,
//         borderRadius: BorderRadius.circular(10),
//         border: Border.all(color: AppColors.border),
//       ),
//       child: Row(
//         children: [
//           const SizedBox(width: 10),
//           const Icon(Icons.search, size: 16, color: AppColors.textMuted),
//           const SizedBox(width: 7),
//           Flexible(
//             child: Text(
//               AppStrings.searchHint,
//               overflow: TextOverflow.ellipsis,
//               style: TextStyle(
//                 color: AppColors.textMuted,
//                 fontSize: isCompact
//                     ? AppSizes.bodySmall
//                     : AppSizes.bodyMedium,
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// class _ThemeToggleBtn extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return _IconCircleBtn(
//       icon: Icons.wb_sunny_outlined,
//       onTap: () {},
//     );
//   }
// }

// class _NotificationBtn extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Stack(
//       clipBehavior: Clip.none,
//       children: [
//         _IconCircleBtn(
//           icon: Icons.notifications_outlined,
//           onTap: () {},
//         ),
//         Positioned(
//           right: 0,
//           top: 0,
//           child: Container(
//             width: 17,
//             height: 17,
//             decoration: const BoxDecoration(
//               color: AppColors.notifDot,
//               shape: BoxShape.circle,
//             ),
//             alignment: Alignment.center,
//             child: const Text(
//               '14',
//               style: TextStyle(
//                 fontSize: 8,
//                 fontWeight: FontWeight.w700,
//                 color: Colors.white,
//               ),
//             ),
//           ),
//         ),
//       ],
//     );
//   }
// }

// class _UserChip extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
//       decoration: BoxDecoration(
//         color: AppColors.surface,
//         borderRadius: BorderRadius.circular(10),
//         border: Border.all(color: AppColors.border),
//       ),
//       child: Row(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Column(
//             crossAxisAlignment: CrossAxisAlignment.end,
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               Text(
//                 AppStrings.employeeName,
//                 style: const TextStyle(
//                   color: AppColors.textPrimary,
//                   fontSize: AppSizes.bodySmall,
//                   fontWeight: FontWeight.w600,
//                 ),
//               ),
//               Text(
//                 AppStrings.employeeRole,
//                 style: const TextStyle(
//                   color: AppColors.textMuted,
//                   fontSize: AppSizes.labelSmall,
//                   letterSpacing: 0.5,
//                 ),
//               ),
//             ],
//           ),
//           const SizedBox(width: 10),
//           _AvatarOnly(),
//         ],
//       ),
//     );
//   }
// }

// class _AvatarOnly extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: AppSizes.avatarSize,
//       height: AppSizes.avatarSize,
//       decoration: BoxDecoration(
//         color: AppColors.surface,
//         shape: BoxShape.circle,
//         border: Border.all(
//           color: AppColors.accent.withOpacity(0.5),
//           width: 1.5,
//         ),
//       ),
//       child: const Icon(
//         Icons.person,
//         size: 20,
//         color: Color(0xFF93C5FD),
//       ),
//     );
//   }
// }

// /// Reusable circular icon button
// class _IconCircleBtn extends StatelessWidget {
//   final IconData icon;
//   final VoidCallback onTap;

//   const _IconCircleBtn({required this.icon, required this.onTap});

//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: onTap,
//       child: Container(
//         width: AppSizes.avatarSize,
//         height: AppSizes.avatarSize,
//         decoration: BoxDecoration(
//           color: AppColors.surface,
//           borderRadius: BorderRadius.circular(10),
//           border: Border.all(color: AppColors.border),
//         ),
//         child: Icon(icon, size: 18, color: AppColors.textSecondary),
//       ),
//     );
//   }
// }

// // ─────────────────────────────────────────────────────────────
// // PAGE HEADER
// // ─────────────────────────────────────────────────────────────

// class _PageHeader extends StatelessWidget {
//   final bool isCompact;
//   const _PageHeader({required this.isCompact});

//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Expanded(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(
//                 AppStrings.appTitle,
//                 style: TextStyle(
//                   color: AppColors.textPrimary,
//                   fontSize: isCompact
//                       ? AppSizes.titleLargeCompact
//                       : AppSizes.titleLarge,
//                   fontWeight: FontWeight.w800,
//                   letterSpacing: -0.5,
//                 ),
//               ),
//               const SizedBox(height: 4),
//               Text(
//                 AppStrings.appSubtitle,
//                 style: TextStyle(
//                   color: AppColors.textSecondary,
//                   fontSize: isCompact
//                       ? AppSizes.bodySmall
//                       : AppSizes.bodyMedium,
//                 ),
//               ),
//             ],
//           ),
//         ),
//         const SizedBox(width: 16),
//         _ExportButton(isCompact: isCompact),
//       ],
//     );
//   }
// }

// class _ExportButton extends StatelessWidget {
//   final bool isCompact;
//   const _ExportButton({required this.isCompact});

//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: () {},
//       child: Container(
//         padding: EdgeInsets.symmetric(
//           horizontal: isCompact ? 10 : 14,
//           vertical: isCompact ? 8 : 10,
//         ),
//         decoration: BoxDecoration(
//           color: AppColors.surface,
//           borderRadius: BorderRadius.circular(10),
//           border: Border.all(color: AppColors.border),
//         ),
//         child: Row(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             Icon(
//               Icons.file_download_outlined,
//               size: isCompact ? 14 : 16,
//               color: AppColors.textSecondary,
//             ),
//             const SizedBox(width: 6),
//             Text(
//               AppStrings.exportLog,
//               style: TextStyle(
//                 color: AppColors.textSecondary,
//                 fontSize: isCompact
//                     ? AppSizes.bodySmall
//                     : AppSizes.bodyMedium,
//                 fontWeight: FontWeight.w500,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// // ─────────────────────────────────────────────────────────────
// // TIMELINE CARD
// // ─────────────────────────────────────────────────────────────

// class _TimelineLoadingCard extends StatelessWidget {
//   final bool isCompact;
//   const _TimelineLoadingCard({required this.isCompact});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: double.infinity,
//       decoration: BoxDecoration(
//         color: AppColors.surfaceCard,
//         borderRadius: BorderRadius.circular(AppSizes.cardRadius),
//         border: Border.all(color: AppColors.border),
//       ),
//       child: Padding(
//         padding: EdgeInsets.symmetric(
//           horizontal: isCompact ? 12 : 16,
//           vertical: isCompact ? 18 : 22,
//         ),
//         child: const Center(
//           child: SizedBox(
//             width: 26,
//             height: 26,
//             child: CircularProgressIndicator(
//               strokeWidth: 2.2,
//               color: AppColors.accent,
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

// class _TimelineErrorCard extends StatelessWidget {
//   final bool isCompact;
//   final String message;
//   final VoidCallback onRetry;

//   const _TimelineErrorCard({
//     required this.isCompact,
//     required this.message,
//     required this.onRetry,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: double.infinity,
//       decoration: BoxDecoration(
//         color: AppColors.surfaceCard,
//         borderRadius: BorderRadius.circular(AppSizes.cardRadius),
//         border: Border.all(color: AppColors.border),
//       ),
//       padding: EdgeInsets.symmetric(
//         horizontal: isCompact ? 12 : 16,
//         vertical: isCompact ? 18 : 22,
//       ),
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         crossAxisAlignment: CrossAxisAlignment.center,
//         children: [
//           Icon(Icons.error_outline_rounded, color: AppColors.accent, size: 28),
//           const SizedBox(height: 10),
//           Text(
//             message,
//             textAlign: TextAlign.center,
//             style: const TextStyle(
//               color: Colors.white,
//               fontWeight: FontWeight.w600,
//             ),
//           ),
//           const SizedBox(height: 14),
//           SizedBox(
//             width: isCompact ? 150 : 190,
//             child: ElevatedButton(
//               onPressed: onRetry,
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: AppColors.accent,
//                 foregroundColor: Colors.black,
//                 padding: const EdgeInsets.symmetric(
//                   horizontal: 14,
//                   vertical: 10,
//                 ),
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//               ),
//               child: const Text('Retry'),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// class _TimelineCard extends StatelessWidget {
//   final TimelineSection section;
//   final bool isCompact;

//   const _TimelineCard({
//     required this.section,
//     required this.isCompact,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: double.infinity,
//       decoration: BoxDecoration(
//         color: AppColors.surfaceCard,
//         borderRadius: BorderRadius.circular(AppSizes.cardRadius),
//         border: Border.all(color: AppColors.border),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           // Card header
//           _TimelineCardHeader(
//             title: section.title,
//             total: section.total,
//             isCompact: isCompact,
//           ),
//           // Divider
//           const Divider(
//             height: 1,
//             thickness: 1,
//             color: AppColors.border,
//           ),
//           // Entries
//           Padding(
//             padding: EdgeInsets.all(isCompact ? 12 : 16),
//             child: Column(
//               children: section.entries
//                   .map((entry) => _ActivityEntryRow(
//                         entry: entry,
//                         isCompact: isCompact,
//                       ))
//                   .toList(),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// class _TimelineCardHeader extends StatelessWidget {
//   final String title;
//   final int total;
//   final bool isCompact;

//   const _TimelineCardHeader({
//     required this.title,
//     required this.total,
//     required this.isCompact,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: EdgeInsets.symmetric(
//         horizontal: isCompact ? 12 : 18,
//         vertical: isCompact ? 12 : 16,
//       ),
//       child: Row(
//         children: [
//           // Clock icon
//           Container(
//             width: 32,
//             height: 32,
//             decoration: BoxDecoration(
//               color: AppColors.accentMuted,
//               borderRadius: BorderRadius.circular(8),
//             ),
//             child: const Icon(
//               Icons.history_rounded,
//               size: 17,
//               color: AppColors.iconTeal,
//             ),
//           ),
//           const SizedBox(width: 10),
//           // Title — bold + regular split
//           Expanded(
//             child: RichText(
//               text: TextSpan(
//                 children: [
//                   TextSpan(
//                     text: 'Timeline ',
//                     style: TextStyle(
//                       color: AppColors.textPrimary,
//                       fontSize: isCompact
//                           ? AppSizes.titleMediumCompact
//                           : AppSizes.titleMedium,
//                       fontWeight: FontWeight.w800,
//                       letterSpacing: -0.3,
//                     ),
//                   ),
//                   TextSpan(
//                     text: 'History',
//                     style: TextStyle(
//                       color: AppColors.textPrimary,
//                       fontSize: isCompact
//                           ? AppSizes.titleMediumCompact
//                           : AppSizes.titleMedium,
//                       fontWeight: FontWeight.w400,
//                       letterSpacing: -0.3,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//           // Total badge
//           _TotalBadge(total: total),
//         ],
//       ),
//     );
//   }
// }

// class _TotalBadge extends StatelessWidget {
//   final int total;
//   const _TotalBadge({required this.total});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
//       decoration: BoxDecoration(
//         color: AppColors.badgeBg,
//         borderRadius: BorderRadius.circular(20),
//         border: Border.all(
//           color: AppColors.accent.withOpacity(0.25),
//         ),
//       ),
//       child: Text(
//         '$total TOTAL',
//         style: const TextStyle(
//           color: AppColors.accent,
//           fontSize: AppSizes.bodySmall,
//           fontWeight: FontWeight.w700,
//           letterSpacing: 0.5,
//         ),
//       ),
//     );
//   }
// }

// // ─────────────────────────────────────────────────────────────
// // ACTIVITY ENTRY ROW
// // ─────────────────────────────────────────────────────────────

// class _ActivityEntryRow extends StatefulWidget {
//   final ActivityLogEntry entry;
//   final bool isCompact;

//   const _ActivityEntryRow({
//     required this.entry,
//     required this.isCompact,
//   });

//   @override
//   State<_ActivityEntryRow> createState() => _ActivityEntryRowState();
// }

// class _ActivityEntryRowState extends State<_ActivityEntryRow> {
//   bool _hovered = false;

//   @override
//   Widget build(BuildContext context) {
//     final entry = widget.entry;
//     final isCompact = widget.isCompact;

//     return GestureDetector(
//       onTapDown: (_) => setState(() => _hovered = true),
//       onTapUp: (_) => setState(() => _hovered = false),
//       onTapCancel: () => setState(() => _hovered = false),
//       child: AnimatedContainer(
//         duration: const Duration(milliseconds: 150),
//         padding: EdgeInsets.all(isCompact ? 10 : 14),
//         decoration: BoxDecoration(
//           color: _hovered
//               ? AppColors.accentMuted.withOpacity(0.4)
//               : AppColors.background.withOpacity(0.5),
//           borderRadius: BorderRadius.circular(AppSizes.itemRadius),
//           border: Border.all(
//             color: _hovered
//                 ? AppColors.accent.withOpacity(0.3)
//                 : AppColors.border,
//           ),
//         ),
//         child: Row(
//           crossAxisAlignment: CrossAxisAlignment.center,
//           children: [
//             // Icon box
//             _EntryIconBox(icon: entry.icon, isCompact: isCompact),
//             SizedBox(width: isCompact ? 10 : 14),
//             // Text block
//             Expanded(
//               child: _EntryTextBlock(entry: entry, isCompact: isCompact),
//             ),
//             SizedBox(width: isCompact ? 8 : 12),
//             // Date + time
//             _EntryDateTime(
//               date: entry.date,
//               time: entry.time,
//               isCompact: isCompact,
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// /// Reusable icon box for each log entry
// class _EntryIconBox extends StatelessWidget {
//   final IconData icon;
//   final bool isCompact;

//   const _EntryIconBox({required this.icon, required this.isCompact});

//   @override
//   Widget build(BuildContext context) {
//     final size = isCompact
//         ? AppSizes.iconBoxSize - 8
//         : AppSizes.iconBoxSize;
//     final iconSize = isCompact ? 18.0 : 22.0;

//     return Container(
//       width: size,
//       height: size,
//       decoration: BoxDecoration(
//         color: AppColors.iconTealMuted,
//         borderRadius: BorderRadius.circular(AppSizes.iconBoxRadius),
//         border: Border.all(
//           color: AppColors.accent.withOpacity(0.2),
//         ),
//       ),
//       child: Icon(icon, size: iconSize, color: AppColors.iconTeal),
//     );
//   }
// }

// /// Title + description text
// class _EntryTextBlock extends StatelessWidget {
//   final ActivityLogEntry entry;
//   final bool isCompact;

//   const _EntryTextBlock({required this.entry, required this.isCompact});

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(
//           entry.type,
//           style: TextStyle(
//             color: AppColors.textPrimary,
//             fontSize: isCompact
//                 ? AppSizes.bodyMedium
//                 : AppSizes.titleSmall,
//             fontWeight: FontWeight.w700,
//             letterSpacing: 0.3,
//           ),
//         ),
//         const SizedBox(height: 3),
//         Text(
//           entry.description,
//           style: TextStyle(
//             color: AppColors.textSecondary,
//             fontSize: isCompact
//                 ? AppSizes.labelSmall
//                 : AppSizes.bodySmall,
//           ),
//           maxLines: 2,
//           overflow: TextOverflow.ellipsis,
//         ),
//       ],
//     );
//   }
// }

// /// Date + time column (right side)
// class _EntryDateTime extends StatelessWidget {
//   final String date;
//   final String time;
//   final bool isCompact;

//   const _EntryDateTime({
//     required this.date,
//     required this.time,
//     required this.isCompact,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.end,
//       children: [
//         Text(
//           date,
//           style: TextStyle(
//             color: AppColors.textMuted,
//             fontSize: isCompact
//                 ? AppSizes.labelSmall
//                 : AppSizes.bodySmall,
//           ),
//         ),
//         const SizedBox(height: 3),
//         Text(
//           time,
//           style: TextStyle(
//             color: AppColors.accent,
//             fontSize: isCompact
//                 ? AppSizes.bodySmall
//                 : AppSizes.bodyMedium,
//             fontWeight: FontWeight.w600,
//           ),
//         ),
//       ],
//     );
//   }
// }
// activity_log_screen.dart
//
// Flutter implementation of the Activity Log screen — Light Theme Edition.
// Architecture : MVVM  (Model → ViewModel → View)
// Layout       : Mobile-first, SafeArea aware, no overflow
// Design       : Consistent with MyTasksScreen / StoreVisitsScreen / OrdersDashboard

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/employee_activity_model.dart';
import '../viewmodels/employee_activity_viewmodel.dart';

// ════════════════════════════════════════════════════════
// DESIGN TOKENS — import from shared app_colors.dart in production
// ════════════════════════════════════════════════════════

abstract class AppColors {
  // Backgrounds
  static const Color scaffold   = Color(0xFFF5F7FA);
  static const Color card       = Color(0xFFFFFFFF);
  static const Color cardAlt    = Color(0xFFF9FAFB);
  static const Color panelBg    = Color(0xFFEEF2F7);

  // Borders & dividers
  static const Color border     = Color(0xFFE4E9F0);
  static const Color divider    = Color(0xFFF0F2F6);

  // Text
  static const Color textPrimary   = Color(0xFF111827);
  static const Color textSecondary = Color(0xFF4B5563);
  static const Color textMuted     = Color(0xFF9CA3AF);

  // Accents
  static const Color blue       = Color(0xFF0EA5E9);
  static const Color blueSoft   = Color(0xFFE0F2FE);
  static const Color green      = Color(0xFF10B981);
  static const Color greenSoft  = Color(0xFFD1FAE5);
  static const Color purple     = Color(0xFF6366F1);
  static const Color purpleSoft = Color(0xFFEDE9FE);
  static const Color amber      = Color(0xFFF59E0B);
  static const Color amberSoft  = Color(0xFFFEF3C7);
  static const Color red        = Color(0xFFEF4444);
  static const Color redSoft    = Color(0xFFFEE2E2);

  // Shadows
  static const Color shadowLight = Color(0x0A000000);
  static const Color shadowMid   = Color(0x14000000);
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

// Shared card decoration — identical across all screens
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
// STRINGS — unchanged from original
// ════════════════════════════════════════════════════════

abstract class AppStrings {
  static const appTitle        = 'Activity Log';
  static const appSubtitle     = 'Your chronological field performance history';
  static const exportLog       = 'Export Log';
  static const timelineHistory = 'Timeline History';
  static const searchHint      = 'Quick search...';
  static const employeeRole    = 'EMPLOYEE';
  static const employeeName    = 'ReatchAll Employee';
}

// ════════════════════════════════════════════════════════
// MAIN SCREEN
// ════════════════════════════════════════════════════════

class ActivityLogScreen extends StatefulWidget {
  const ActivityLogScreen({super.key});

  @override
  State<ActivityLogScreen> createState() => _ActivityLogScreenState();
}

class _ActivityLogScreenState extends State<ActivityLogScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<EmployeeActivityViewModel>().fetchTimelineHistory();
    });
  }

  @override
  Widget build(BuildContext context) {
    final vm        = context.watch<EmployeeActivityViewModel>();
    final width     = MediaQuery.of(context).size.width;
    final isCompact = width < 350;

    return Scaffold(
      backgroundColor: AppColors.scaffold,
      appBar: _ActivityLogAppBar(isCompact: isCompact),
      body: SafeArea(
        top: false,
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: EdgeInsets.symmetric(
            horizontal: isCompact ? 14 : 16,
            vertical: 20,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _PageHeader(isCompact: isCompact),
              const SizedBox(height: 24),
              if (vm.isLoading)
                _TimelineLoadingCard(isCompact: isCompact)
              else if (vm.error != null)
                _TimelineErrorCard(
                  isCompact: isCompact,
                  message: vm.error!,
                  onRetry: () => vm.fetchTimelineHistory(),
                )
              else
                _TimelineCard(
                  section: vm.timelineSection!,
                  isCompact: isCompact,
                ),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }
}

// ════════════════════════════════════════════════════════
// APP BAR
// ════════════════════════════════════════════════════════

class _ActivityLogAppBar extends StatelessWidget implements PreferredSizeWidget {
  final bool isCompact;
  const _ActivityLogAppBar({required this.isCompact});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight + 0.5);

  @override
  Widget build(BuildContext context) {
    final canPop = Navigator.of(context).canPop();
    return AppBar(
      backgroundColor: AppColors.card,
      elevation: 0,
      scrolledUnderElevation: 0,
      leading: canPop
          ? Padding(
              padding: const EdgeInsets.only(left: 12),
              child: Center(
                child: _AppBarIconButton(
                  icon: Icons.arrow_back_ios_new_rounded,
                  onTap: () => Navigator.of(context).maybePop(),
                ),
              ),
            )
          : null,
      titleSpacing: canPop ? 6 : (isCompact ? 14 : 16),
      title: Flexible(child: _AppBarSearchField(isCompact: isCompact)),
      actions: [
        _AppBarIconButton(
          icon: Icons.wb_sunny_outlined,
          iconColor: AppColors.amber,
          onTap: () {},
        ),
        const SizedBox(width: 8),
        _NotificationButton(),
        const SizedBox(width: 8),
        if (!isCompact) _UserChip() else _AvatarButton(),
        const SizedBox(width: 12),
      ],
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(0.5),
        child: Container(height: 0.5, color: AppColors.border),
      ),
    );
  }
}

class _AppBarSearchField extends StatelessWidget {
  final bool isCompact;
  const _AppBarSearchField({required this.isCompact});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 38,
      decoration: BoxDecoration(
        color: AppColors.panelBg,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          const SizedBox(width: 10),
          const Icon(Icons.search_rounded, size: 15, color: AppColors.textMuted),
          const SizedBox(width: 7),
          Flexible(
            child: Text(
              AppStrings.searchHint,
              overflow: TextOverflow.ellipsis,
              style: AppTextStyles.bodySM.copyWith(color: AppColors.textMuted),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Shared AppBar icon button ────────────────────────────────

class _AppBarIconButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  final Color iconColor;

  const _AppBarIconButton({
    required this.icon,
    required this.onTap,
    this.iconColor = AppColors.textSecondary,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 34,
        height: 34,
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: AppColors.border),
          boxShadow: const [
            BoxShadow(color: AppColors.shadowLight, blurRadius: 4, offset: Offset(0, 1)),
          ],
        ),
        child: Icon(icon, size: 16, color: iconColor),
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
        _AppBarIconButton(icon: Icons.notifications_outlined, onTap: () {}),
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
              style: TextStyle(fontSize: 8, fontWeight: FontWeight.w800, color: Colors.white),
            ),
          ),
        ),
      ],
    );
  }
}

/// Full user chip with name + role (normal width screens)
class _UserChip extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.panelBg,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                AppStrings.employeeName,
                style: AppTextStyles.bodySM.copyWith(
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.w600,
                  fontSize: 11,
                ),
              ),
              Text(
                AppStrings.employeeRole,
                style: AppTextStyles.labelXS,
              ),
            ],
          ),
          const SizedBox(width: 8),
          _AvatarButton(),
        ],
      ),
    );
  }
}

/// Avatar-only button (compact screens)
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
      child: const Icon(Icons.person_outline_rounded, color: AppColors.textMuted, size: 18),
    );
  }
}

// ════════════════════════════════════════════════════════
// PAGE HEADER
// ════════════════════════════════════════════════════════

class _PageHeader extends StatelessWidget {
  final bool isCompact;
  const _PageHeader({required this.isCompact});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Breadcrumb — mirrors all screens
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.purpleSoft,
                  borderRadius: BorderRadius.circular(6),
                  border: Border.all(color: AppColors.purple.withOpacity(0.2)),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.history_rounded, color: AppColors.purple, size: 10),
                    const SizedBox(width: 5),
                    Text(
                      'ACTIVITY LOG',
                      style: AppTextStyles.labelXS.copyWith(color: AppColors.purple),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              RichText(
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: 'Activity ',
                      style: AppTextStyles.heading.copyWith(
                        fontSize: isCompact ? 19 : 22,
                      ),
                    ),
                    TextSpan(
                      text: 'Log',
                      style: AppTextStyles.heading.copyWith(
                        fontSize: isCompact ? 19 : 22,
                        color: AppColors.purple,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 3),
              Text(AppStrings.appSubtitle, style: AppTextStyles.bodySM),
            ],
          ),
        ),
        const SizedBox(width: 14),
        _ExportButton(isCompact: isCompact),
      ],
    );
  }
}

/// Export button — reusable across screens
class _ExportButton extends StatelessWidget {
  final bool isCompact;
  const _ExportButton({required this.isCompact});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {},
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: isCompact ? 10 : 12,
          vertical: isCompact ? 8 : 9,
        ),
        decoration: _cardDecoration(radius: 10),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.file_download_outlined,
              size: isCompact ? 13 : 15,
              color: AppColors.textMuted,
            ),
            const SizedBox(width: 5),
            Text(
              AppStrings.exportLog,
              style: AppTextStyles.bodySM.copyWith(
                fontSize: isCompact ? 10 : 11,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ════════════════════════════════════════════════════════
// TIMELINE CARD — loading / error / content
// ════════════════════════════════════════════════════════

class _TimelineLoadingCard extends StatelessWidget {
  final bool isCompact;
  const _TimelineLoadingCard({required this.isCompact});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: isCompact ? 12 : 16,
        vertical: isCompact ? 28 : 36,
      ),
      decoration: _cardDecoration(radius: 16),
      child: const Center(
        child: SizedBox(
          width: 26,
          height: 26,
          child: CircularProgressIndicator(strokeWidth: 2.2, color: AppColors.blue),
        ),
      ),
    );
  }
}

class _TimelineErrorCard extends StatelessWidget {
  final bool isCompact;
  final String message;
  final VoidCallback onRetry;

  const _TimelineErrorCard({
    required this.isCompact,
    required this.message,
    required this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: isCompact ? 12 : 16,
        vertical: isCompact ? 24 : 30,
      ),
      decoration: _cardDecoration(radius: 16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: AppColors.redSoft,
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.red.withOpacity(0.2)),
            ),
            child: const Icon(Icons.error_outline_rounded, color: AppColors.red, size: 24),
          ),
          const SizedBox(height: 12),
          Text(
            message,
            textAlign: TextAlign.center,
            style: AppTextStyles.bodyMD,
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: isCompact ? 140 : 180,
            child: ElevatedButton(
              onPressed: onRetry,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.blue,
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                padding: const EdgeInsets.symmetric(vertical: 11),
              ),
              child: const Text('Retry', style: TextStyle(fontWeight: FontWeight.w700)),
            ),
          ),
        ],
      ),
    );
  }
}

/// Timeline card with header + activity entries
class _TimelineCard extends StatelessWidget {
  final TimelineSection section;
  final bool isCompact;

  const _TimelineCard({required this.section, required this.isCompact});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: _cardDecoration(radius: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _TimelineCardHeader(
            total: section.total,
            isCompact: isCompact,
          ),
          const Divider(height: 0.5, thickness: 0.5, color: AppColors.divider),
          Padding(
            padding: EdgeInsets.all(isCompact ? 10 : 14),
            child: Column(
              children: section.entries
                  .map((e) => _ActivityEntryRow(entry: e, isCompact: isCompact))
                  .toList(),
            ),
          ),
        ],
      ),
    );
  }
}

class _TimelineCardHeader extends StatelessWidget {
  final int total;
  final bool isCompact;

  const _TimelineCardHeader({required this.total, required this.isCompact});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: isCompact ? 12 : 16,
        vertical: isCompact ? 12 : 16,
      ),
      child: Row(
        children: [
          // Icon badge
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: AppColors.purpleSoft,
              borderRadius: BorderRadius.circular(9),
              border: Border.all(color: AppColors.purple.withOpacity(0.2)),
            ),
            child: const Icon(Icons.history_rounded, size: 16, color: AppColors.purple),
          ),
          const SizedBox(width: 10),
          // Title
          Expanded(
            child: RichText(
              text: TextSpan(
                children: [
                  TextSpan(
                    text: 'Timeline ',
                    style: AppTextStyles.titleMD.copyWith(
                      fontSize: isCompact ? 14 : 16,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  TextSpan(
                    text: 'History',
                    style: AppTextStyles.titleMD.copyWith(
                      fontSize: isCompact ? 14 : 16,
                      fontWeight: FontWeight.w400,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
          ),
          // Total badge
          _TotalBadge(total: total),
        ],
      ),
    );
  }
}

/// Reusable total count badge
class _TotalBadge extends StatelessWidget {
  final int total;
  const _TotalBadge({required this.total});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 5),
      decoration: BoxDecoration(
        color: AppColors.blueSoft,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.blue.withOpacity(0.25)),
      ),
      child: Text(
        '$total TOTAL',
        style: AppTextStyles.labelXS.copyWith(
          color: AppColors.blue,
          letterSpacing: 0.5,
        ),
      ),
    );
  }
}

// ════════════════════════════════════════════════════════
// ACTIVITY ENTRY ROW — public & reusable
// ════════════════════════════════════════════════════════

class _ActivityEntryRow extends StatefulWidget {
  final ActivityLogEntry entry;
  final bool isCompact;

  const _ActivityEntryRow({required this.entry, required this.isCompact});

  @override
  State<_ActivityEntryRow> createState() => _ActivityEntryRowState();
}

class _ActivityEntryRowState extends State<_ActivityEntryRow> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final e         = widget.entry;
    final isCompact = widget.isCompact;

    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: GestureDetector(
        onTapDown:   (_) => setState(() => _pressed = true),
        onTapUp:     (_) => setState(() => _pressed = false),
        onTapCancel: () => setState(() => _pressed = false),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 140),
          padding: EdgeInsets.all(isCompact ? 10 : 13),
          decoration: BoxDecoration(
            color: _pressed ? AppColors.blueSoft : AppColors.panelBg,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: _pressed ? AppColors.blue.withOpacity(0.3) : AppColors.border,
            ),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              ActivityEntryIconBox(icon: e.icon, isCompact: isCompact),
              SizedBox(width: isCompact ? 10 : 12),
              Expanded(
                child: ActivityEntryTextBlock(entry: e, isCompact: isCompact),
              ),
              SizedBox(width: isCompact ? 8 : 10),
              ActivityEntryDateTime(date: e.date, time: e.time, isCompact: isCompact),
            ],
          ),
        ),
      ),
    );
  }
}

/// Reusable icon box for each log entry.
class ActivityEntryIconBox extends StatelessWidget {
  final IconData icon;
  final bool isCompact;

  const ActivityEntryIconBox({super.key, required this.icon, required this.isCompact});

  @override
  Widget build(BuildContext context) {
    final size     = isCompact ? 38.0 : 44.0;
    final iconSize = isCompact ? 17.0 : 20.0;

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: AppColors.blueSoft,
        borderRadius: BorderRadius.circular(11),
        border: Border.all(color: AppColors.blue.withOpacity(0.2)),
      ),
      child: Icon(icon, size: iconSize, color: AppColors.blue),
    );
  }
}

/// Title + description text block.
class ActivityEntryTextBlock extends StatelessWidget {
  final ActivityLogEntry entry;
  final bool isCompact;

  const ActivityEntryTextBlock({super.key, required this.entry, required this.isCompact});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          entry.type,
          style: AppTextStyles.titleSM.copyWith(
            fontSize: isCompact ? 12 : 13,
          ),
        ),
        const SizedBox(height: 3),
        Text(
          entry.description,
          style: AppTextStyles.bodySM.copyWith(
            fontSize: isCompact ? 10 : 11,
          ),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }
}

/// Date + time column (right-aligned).
class ActivityEntryDateTime extends StatelessWidget {
  final String date;
  final String time;
  final bool isCompact;

  const ActivityEntryDateTime({
    super.key,
    required this.date,
    required this.time,
    required this.isCompact,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text(
          date,
          style: AppTextStyles.labelXS.copyWith(
            fontSize: isCompact ? 9 : 10,
          ),
        ),
        const SizedBox(height: 3),
        Text(
          time,
          style: AppTextStyles.titleSM.copyWith(
            color: AppColors.blue,
            fontSize: isCompact ? 11 : 12,
          ),
        ),
      ],
    );
  }
}