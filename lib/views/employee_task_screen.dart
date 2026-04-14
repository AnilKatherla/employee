// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:saas/models/employee_task.dart';
// import 'package:saas/viewmodels/employee_task.dart';


// // ─────────────────────────────────────────────────────────────────────────────
// //  COLOUR PALETTE  (matches TrackForce dark theme)
// // ─────────────────────────────────────────────────────────────────────────────
// class _C { 
//   _C._();
//   static const Color bg      = Color(0xFF0B0F1C);
//   static const Color card    = Color(0xFF111827);
//   static const Color card2   = Color(0xFF151E2D);
//   static const Color border  = Color(0xFF1E2D40);
//   static const Color cyan    = Color(0xFF38BDF8);
//   static const Color green   = Color(0xFF10B981);
//   static const Color purple  = Color(0xFF818CF8);
//   static const Color amber   = Color(0xFFF59E0B);
//   static const Color red     = Color(0xFFEF4444);
//   static const Color orange  = Color(0xFFF97316);
//   static const Color dim     = Color(0xFF5A6A8A);
//   static const Color dimDark = Color(0xFF2E4060);
//   static const Color panelBg = Color(0xFF1A2640);
// }

// // ─────────────────────────────────────────────────────────────────────────────
// //  MY TASKS SCREEN  (View)
// // ─────────────────────────────────────────────────────────────────────────────
// class MyTasksScreen extends StatefulWidget {
//   const MyTasksScreen({super.key});
//   @override
//   State<MyTasksScreen> createState() => _MyTasksScreenState();
// }

// class _MyTasksScreenState extends State<MyTasksScreen>
//     with SingleTickerProviderStateMixin {
//   late TabController _tabCtrl;
//   final TextEditingController _searchCtrl = TextEditingController();

//   @override
//   void initState() {
//     super.initState();
//     _tabCtrl = TabController(length: 2, vsync: this);
//     _searchCtrl.addListener(() {
//       context.read<TaskViewModel>().setSearch(_searchCtrl.text);
//     });
//   }

//   @override
//   void dispose() {
//     _tabCtrl.dispose();
//     _searchCtrl.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return ChangeNotifierProvider(
//       create: (_) => TaskViewModel(),
//       child: const _TasksBody(),
//     );
//   }
// }

// // If you already have a provider above, use this directly:
// class _TasksBody extends StatefulWidget {
//   const _TasksBody();
//   @override
//   State<_TasksBody> createState() => _TasksBodyState();
// }

// class _TasksBodyState extends State<_TasksBody>
//     with SingleTickerProviderStateMixin {
//   late TabController _tabCtrl;
//   final TextEditingController _searchCtrl = TextEditingController();

//   @override
//   void initState() {
//     super.initState();
//     _tabCtrl = TabController(length: 2, vsync: this);
//     _searchCtrl.addListener(() {
//       context.read<TaskViewModel>().setSearch(_searchCtrl.text);
//     });
//   }

//   @override
//   void dispose() {
//     _tabCtrl.dispose();
//     _searchCtrl.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: _C.bg,
//       body: SafeArea(
//         child: Column(
//           children: [
//             _Header(searchCtrl: _searchCtrl),
//             _TabBar(controller: _tabCtrl),
//             Expanded(
//               child: TabBarView(
//                 controller: _tabCtrl,
//                 children: const [
//                   _AssignmentHubTab(),
//                   _LiveRouteMapTab(),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//       floatingActionButton: FloatingActionButton.extended(
//         onPressed: () {},
//         backgroundColor: _C.cyan,
//         foregroundColor: Colors.white,
//         icon: const Icon(Icons.add_rounded, size: 18),
//         label: const Text('NEW TASK',
//             style: TextStyle(fontSize: 11, fontWeight: FontWeight.w800, letterSpacing: 1)),
//         elevation: 4,
//       ),
//     );
//   }
// }

// // ─────────────────────────────────────────────────────────────────────────────
// //  HEADER
// // ─────────────────────────────────────────────────────────────────────────────
// class _Header extends StatelessWidget {
//   final TextEditingController searchCtrl;
//   const _Header({required this.searchCtrl});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       color: _C.bg,
//       padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           // Breadcrumb
//           Row(
//             children: [
//               Container(
//                 padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
//                 decoration: BoxDecoration(
//                   color: _C.purple.withOpacity(0.12),
//                   borderRadius: BorderRadius.circular(6),
//                   border: Border.all(color: _C.purple.withOpacity(0.3)),
//                 ),
//                 child: Row(
//                   mainAxisSize: MainAxisSize.min,
//                   children: [
//                     Icon(Icons.hub_outlined, color: _C.purple, size: 10),
//                     const SizedBox(width: 4),
//                     const Text('ASSIGNMENT HUB',
//                         style: TextStyle(
//                             color: _C.purple,
//                             fontSize: 9,
//                             fontWeight: FontWeight.w700,
//                             letterSpacing: 0.8)),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//           const SizedBox(height: 8),
//           // Title row
//           Row(
//             children: [
//               Expanded(
//                 child: RichText(
//                   text: const TextSpan(
//                     children: [
//                       TextSpan(
//                         text: 'Active ',
//                         style: TextStyle(
//                           color: Colors.white,
//                           fontSize: 24,
//                           fontWeight: FontWeight.w800,
//                           letterSpacing: -0.5,
//                         ),
//                       ),
//                       TextSpan(
//                         text: 'Tasks',
//                         style: TextStyle(
//                           color: _C.cyan,
//                           fontSize: 24,
//                           fontWeight: FontWeight.w800,
//                           letterSpacing: -0.5,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             ],
//           ),
//           const SizedBox(height: 4),
//           Row(
//             children: [
//               const Text('Manage your operational queue',
//                   style: TextStyle(color: _C.dim, fontSize: 11)),
//               const SizedBox(width: 6),
//               Container(width: 3, height: 3, decoration: const BoxDecoration(shape: BoxShape.circle, color: _C.dim)),
//               const SizedBox(width: 6),
//               const Text('SORTED BY', style: TextStyle(color: _C.dim, fontSize: 11)),
//               const SizedBox(width: 4),
//               const Text('NEAREST', style: TextStyle(color: _C.cyan, fontSize: 11, fontWeight: FontWeight.w700)),
//             ],
//           ),
//           const SizedBox(height: 12),
//           // Search bar
//           Container(
//             height: 38,
//             decoration: BoxDecoration(
//               color: _C.card,
//               borderRadius: BorderRadius.circular(10),
//               border: Border.all(color: _C.border),
//             ),
//             child: TextField(
//               controller: searchCtrl,
//               style: const TextStyle(color: Colors.white, fontSize: 13),
//               decoration: const InputDecoration(
//                 hintText: 'Search mission queue...',
//                 hintStyle: TextStyle(color: _C.dim, fontSize: 12),
//                 prefixIcon: Icon(Icons.search_rounded, color: _C.dim, size: 16),
//                 border: InputBorder.none,
//                 contentPadding: EdgeInsets.symmetric(vertical: 10),
//               ),
//             ),
//           ),
//           const SizedBox(height: 10),
//           // Filter chips row
//           const _FilterRow(),
//           const SizedBox(height: 4),
//         ],
//       ),
//     );
//   }
// }

// // ─────────────────────────────────────────────────────────────────────────────
// //  FILTER ROW
// // ─────────────────────────────────────────────────────────────────────────────
// class _FilterRow extends StatelessWidget {
//   const _FilterRow();

//   @override
//   Widget build(BuildContext context) {
//     final vm = context.watch<TaskViewModel>();
//     return SingleChildScrollView(
//       scrollDirection: Axis.horizontal,
//       child: Row(
//         children: [
//           _FilterChip(
//             label: 'PRIORITY',
//             value: vm.priorityFilter,
//             options: const ['ALL', 'HIGH', 'MEDIUM', 'LOW'],
//             onChanged: vm.setPriority,
//           ),
//           const SizedBox(width: 8),
//           _FilterChip(
//             label: 'SORT',
//             value: vm.sortOrder,
//             options: const ['NEAREST', 'FARTHEST'],
//             onChanged: vm.setSort,
//           ),
//         ],
//       ),
//     );
//   }
// }

// class _FilterChip extends StatelessWidget {
//   final String label;
//   final String value;
//   final List<String> options;
//   final ValueChanged<String> onChanged;
//   const _FilterChip({
//     required this.label,
//     required this.value,
//     required this.options,
//     required this.onChanged,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: () async {
//         final selected = await showModalBottomSheet<String>(
//           context: context,
//           backgroundColor: _C.card,
//           shape: const RoundedRectangleBorder(
//               borderRadius: BorderRadius.vertical(top: Radius.circular(16))),
//           builder: (_) => Column(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               const SizedBox(height: 12),
//               Container(width: 36, height: 4,
//                   decoration: BoxDecoration(color: _C.dim, borderRadius: BorderRadius.circular(2))),
//               const SizedBox(height: 16),
//               ...options.map((o) => ListTile(
//                 title: Text(o, style: TextStyle(
//                     color: o == value ? _C.cyan : Colors.white,
//                     fontWeight: o == value ? FontWeight.w700 : FontWeight.normal)),
//                 trailing: o == value
//                     ? const Icon(Icons.check_rounded, color: _C.cyan, size: 18)
//                     : null,
//                 onTap: () => Navigator.pop(context, o),
//               )),
//               const SizedBox(height: 8),
//             ],
//           ),
//         );
//         if (selected != null) onChanged(selected);
//       },
//       child: Container(
//         padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
//         decoration: BoxDecoration(
//           color: _C.card,
//           borderRadius: BorderRadius.circular(8),
//           border: Border.all(color: _C.border),
//         ),
//         child: Row(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             Text('$label: ',
//                 style: const TextStyle(color: _C.dim, fontSize: 10, fontWeight: FontWeight.w600)),
//             Text(value,
//                 style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.w700)),
//             const SizedBox(width: 4),
//             const Icon(Icons.keyboard_arrow_down_rounded, color: _C.dim, size: 14),
//           ],
//         ),
//       ),
//     );
//   }
// }

// // ─────────────────────────────────────────────────────────────────────────────
// //  TAB BAR
// // ─────────────────────────────────────────────────────────────────────────────
// class _TabBar extends StatelessWidget {
//   final TabController controller;
//   const _TabBar({required this.controller});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       margin: const EdgeInsets.fromLTRB(16, 8, 16, 8),
//       height: 40,
//       decoration: BoxDecoration(
//         color: _C.card,
//         borderRadius: BorderRadius.circular(10),
//         border: Border.all(color: _C.border),
//       ),
//       child: TabBar(
//         controller: controller,
//         indicator: BoxDecoration(
//           color: _C.purple.withOpacity(0.18),
//           borderRadius: BorderRadius.circular(8),
//           border: Border.all(color: _C.purple.withOpacity(0.4)),
//         ),
//         indicatorPadding: const EdgeInsets.all(3),
//         dividerColor: Colors.transparent,
//         labelStyle: const TextStyle(fontSize: 10, fontWeight: FontWeight.w700, letterSpacing: 0.5),
//         unselectedLabelStyle: const TextStyle(fontSize: 10, fontWeight: FontWeight.w500),
//         labelColor: _C.purple,
//         unselectedLabelColor: _C.dim,
//         tabs: const [
//           Tab(
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 Icon(Icons.hub_outlined, size: 13),
//                 SizedBox(width: 5),
//                 Text('ASSIGNMENT HUB'),
//               ],
//             ),
//           ),
//           Tab(
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 Icon(Icons.map_outlined, size: 13),
//                 SizedBox(width: 5),
//                 Text('LIVE ROUTE MAP'),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// // ─────────────────────────────────────────────────────────────────────────────
// //  ASSIGNMENT HUB TAB
// // ─────────────────────────────────────────────────────────────────────────────
// class _AssignmentHubTab extends StatelessWidget {
//   const _AssignmentHubTab();

//   @override
//   Widget build(BuildContext context) {
//     final vm = context.watch<TaskViewModel>();
//     final grouped = vm.groupedTasks;

//     if (grouped.isEmpty) {
//       return Center(
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             Icon(Icons.task_alt_outlined, color: _C.dim, size: 40),
//             const SizedBox(height: 12),
//             const Text('No tasks found', style: TextStyle(color: _C.dim, fontSize: 14)),
//           ],
//         ),
//       );
//     }

//     return ListView.builder(
//       padding: const EdgeInsets.fromLTRB(16, 4, 16, 100),
//       itemCount: grouped.length,
//       itemBuilder: (_, i) {
//         final group = grouped.keys.elementAt(i);
//         final tasks = grouped[group]!;
//         return _GroupSection(group: group, tasks: tasks, vm: vm);
//       },
//     );
//   }
// }

// // ─────────────────────────────────────────────────────────────────────────────
// //  GROUP SECTION
// // ─────────────────────────────────────────────────────────────────────────────
// class _GroupSection extends StatelessWidget {
//   final TaskGroup group;
//   final List<TaskModel> tasks;
//   final TaskViewModel vm;
//   const _GroupSection({required this.group, required this.tasks, required this.vm});

//   @override
//   Widget build(BuildContext context) {
//     final collapsed = vm.isGroupCollapsed(group);
//     final count = vm.countForGroup(group);

//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         const SizedBox(height: 16),
//         // Group header
//         GestureDetector(
//           onTap: () => vm.toggleGroup(group),
//           child: Row(
//             children: [
//               _GroupIcon(group: group),
//               const SizedBox(width: 8),
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(group == TaskGroup.today
//                         ? tasks.first.groupLabel
//                         : tasks.first.groupLabel,
//                         style: const TextStyle(
//                             color: Colors.white,
//                             fontSize: 12,
//                             fontWeight: FontWeight.w700,
//                             letterSpacing: 0.8)),
//                     Text('$count OPERATIONAL TARGETS',
//                         style: const TextStyle(color: _C.dim, fontSize: 9, letterSpacing: 0.5)),
//                   ],
//                 ),
//               ),
//               AnimatedRotation(
//                 turns: collapsed ? 0 : 0.5,
//                 duration: const Duration(milliseconds: 200),
//                 child: const Icon(Icons.keyboard_arrow_down_rounded, color: _C.dim, size: 18),
//               ),
//             ],
//           ),
//         ),
//         const SizedBox(height: 8),
//         // Task cards
//         if (!collapsed)
//           Container(
//             decoration: BoxDecoration(
//               color: _C.card2,
//               borderRadius: BorderRadius.circular(14),
//               border: Border.all(color: _C.border),
//             ),
//             child: Column(
//               children: tasks.asMap().entries.map((entry) {
//                 final isLast = entry.key == tasks.length - 1;
//                 return Column(
//                   children: [
//                     _TaskCard(task: entry.value),
//                     if (!isLast)
//                       const Divider(color: _C.border, height: 1, indent: 16, endIndent: 16),
//                   ],
//                 );
//               }).toList(),
//             ),
//           ),
//       ],
//     );
//   }
// }

// // ─────────────────────────────────────────────────────────────────────────────
// //  GROUP ICON
// // ─────────────────────────────────────────────────────────────────────────────
// class _GroupIcon extends StatelessWidget {
//   final TaskGroup group;
//   const _GroupIcon({required this.group});

//   @override
//   Widget build(BuildContext context) {
//     IconData icon;
//     Color color;
//     switch (group) {
//       case TaskGroup.today:
//         icon = Icons.today_outlined; color = _C.cyan; break;
//       case TaskGroup.yesterday:
//         icon = Icons.history_outlined; color = _C.amber; break;
//       case TaskGroup.thisWeek:
//         icon = Icons.date_range_outlined; color = _C.purple; break;
//       case TaskGroup.thisMonth:
//         icon = Icons.calendar_month_outlined; color = _C.green; break;
//     }
//     return Container(
//       width: 28, height: 28,
//       decoration: BoxDecoration(
//         color: color.withOpacity(0.12),
//         borderRadius: BorderRadius.circular(8),
//         border: Border.all(color: color.withOpacity(0.3)),
//       ),
//       child: Icon(icon, color: color, size: 14),
//     );
//   }
// }

// // ─────────────────────────────────────────────────────────────────────────────
// //  TASK CARD  (mobile-optimised, no overflow)
// // ─────────────────────────────────────────────────────────────────────────────
// class _TaskCard extends StatelessWidget {
//   final TaskModel task;
//   const _TaskCard({required this.task});

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.all(12),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           // Row 1: category + status + priority badge
//           Wrap(
//             spacing: 6,
//             runSpacing: 4,
//             crossAxisAlignment: WrapCrossAlignment.center,
//             children: [
//               _CategoryBadge(task: task),
//               _dot(),
//               _StatusBadge(status: task.status),
//               _dot(),
//               _PriorityBadge(priority: task.priority),
//             ],
//           ),
//           const SizedBox(height: 6),
//           // Task title
//           Text(task.title,
//               style: const TextStyle(
//                   color: Colors.white,
//                   fontSize: 14,
//                   fontWeight: FontWeight.w700,
//                   height: 1.2),
//               maxLines: 2,
//               overflow: TextOverflow.ellipsis),
//           const SizedBox(height: 4),
//           // Store + address
//           Row(
//             children: [
//               const Icon(Icons.location_on_outlined, color: _C.dim, size: 11),
//               const SizedBox(width: 3),
//               Expanded(
//                 child: Text('${task.storeName} • ${task.address}',
//                     style: const TextStyle(color: _C.dim, fontSize: 10),
//                     maxLines: 1,
//                     overflow: TextOverflow.ellipsis),
//               ),
//             ],
//           ),
//           const SizedBox(height: 10),
//           // Row 3: distance + arrival + button
//           Row(
//             children: [
//               _MetricPill(
//                 icon: Icons.navigation_outlined,
//                 iconColor: _C.cyan,
//                 label: 'DISTANCE',
//                 value: '${task.distanceKm} km',
//               ),
//               const SizedBox(width: 8),
//               _MetricPill(
//                 icon: Icons.access_time_rounded,
//                 iconColor: _C.red,
//                 label: 'ARRIVAL',
//                 value: '${task.arrivalMins} mins',
//               ),
//               const Spacer(),
//               _StartButton(task: task),
//             ],
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _dot() => Container(
//         width: 3, height: 3,
//         decoration: const BoxDecoration(shape: BoxShape.circle, color: _C.dim));
// }

// // ─────────────────────────────────────────────────────────────────────────────
// //  BADGE WIDGETS
// // ─────────────────────────────────────────────────────────────────────────────
// class _CategoryBadge extends StatelessWidget {
//   final TaskModel task;
//   const _CategoryBadge({required this.task});

//   Color get _color {
//     switch (task.category) {
//       case TaskCategory.audit:   return _C.amber;
//       case TaskCategory.retail:  return _C.cyan;
//       case TaskCategory.survey:  return _C.purple;
//       case TaskCategory.finance: return _C.green;
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Text(task.categoryLabel,
//         style: TextStyle(
//             color: _color,
//             fontSize: 9,
//             fontWeight: FontWeight.w700,
//             letterSpacing: 0.5));
//   }
// }

// class _StatusBadge extends StatelessWidget {
//   final TaskStatus status;
//   const _StatusBadge({required this.status});

//   Color get _color {
//     switch (status) {
//       case TaskStatus.pending:    return _C.dim;
//       case TaskStatus.inProgress: return _C.cyan;
//       case TaskStatus.delayed:    return _C.red;
//       case TaskStatus.completed:  return _C.green;
//     }
//   }

//   String get _label {
//     switch (status) {
//       case TaskStatus.pending:    return 'PENDING';
//       case TaskStatus.inProgress: return 'IN PROGRESS';
//       case TaskStatus.delayed:    return 'DELAYED';
//       case TaskStatus.completed:  return 'COMPLETED';
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Text(_label,
//         style: TextStyle(
//             color: _color,
//             fontSize: 9,
//             fontWeight: FontWeight.w700,
//             letterSpacing: 0.5));
//   }
// }

// class _PriorityBadge extends StatelessWidget {
//   final TaskPriority priority;
//   const _PriorityBadge({required this.priority});

//   Color get _bg {
//     switch (priority) {
//       case TaskPriority.high:   return _C.red;
//       case TaskPriority.medium: return _C.orange;
//       case TaskPriority.low:    return _C.green;
//     }
//   }

//   String get _label {
//     switch (priority) {
//       case TaskPriority.high:   return 'HIGH';
//       case TaskPriority.medium: return 'MEDIUM';
//       case TaskPriority.low:    return 'LOW';
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
//       decoration: BoxDecoration(
//         color: _bg.withOpacity(0.15),
//         borderRadius: BorderRadius.circular(4),
//         border: Border.all(color: _bg.withOpacity(0.5)),
//       ),
//       child: Text(_label,
//           style: TextStyle(
//               color: _bg,
//               fontSize: 8,
//               fontWeight: FontWeight.w800,
//               letterSpacing: 0.5)),
//     );
//   }
// }

// // ─────────────────────────────────────────────────────────────────────────────
// //  METRIC PILL  (distance / arrival)
// // ─────────────────────────────────────────────────────────────────────────────
// class _MetricPill extends StatelessWidget {
//   final IconData icon;
//   final Color iconColor;
//   final String label;
//   final String value;
//   const _MetricPill({
//     required this.icon,
//     required this.iconColor,
//     required this.label,
//     required this.value,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Row(
//           children: [
//             Icon(icon, color: iconColor, size: 10),
//             const SizedBox(width: 3),
//             Text(label,
//                 style: const TextStyle(
//                     color: _C.dim, fontSize: 8, letterSpacing: 0.5)),
//           ],
//         ),
//         const SizedBox(height: 1),
//         Text(value,
//             style: const TextStyle(
//                 color: Colors.white,
//                 fontSize: 12,
//                 fontWeight: FontWeight.w700)),
//       ],
//     );
//   }
// }

// // ─────────────────────────────────────────────────────────────────────────────
// //  START TASK BUTTON
// // ─────────────────────────────────────────────────────────────────────────────
// class _StartButton extends StatelessWidget {
//   final TaskModel task;
//   const _StartButton({required this.task});

//   @override
//   Widget build(BuildContext context) {
//     final Color accent;
//     switch (task.status) {
//       case TaskStatus.inProgress: accent = _C.cyan; break;
//       case TaskStatus.delayed:    accent = _C.red; break;
//       default:                    accent = _C.purple;
//     }

//     return GestureDetector(
//       onTap: () {},
//       child: Container(
//         padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
//         decoration: BoxDecoration(
//           color: accent.withOpacity(0.12),
//           borderRadius: BorderRadius.circular(8),
//           border: Border.all(color: accent.withOpacity(0.4)),
//         ),
//         child: Text('START TASK',
//             style: TextStyle(
//                 color: accent,
//                 fontSize: 9,
//                 fontWeight: FontWeight.w800,
//                 letterSpacing: 0.8)),
//       ),
//     );
//   }
// }

// // ─────────────────────────────────────────────────────────────────────────────
// //  LIVE ROUTE MAP TAB  (placeholder)
// // ─────────────────────────────────────────────────────────────────────────────
// class _LiveRouteMapTab extends StatelessWidget {
//   const _LiveRouteMapTab();

//   @override
//   Widget build(BuildContext context) {
//     return Center(
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Container(
//             width: 64, height: 64,
//             decoration: BoxDecoration(
//               color: _C.cyan.withOpacity(0.1),
//               shape: BoxShape.circle,
//               border: Border.all(color: _C.cyan.withOpacity(0.3)),
//             ),
//             child: const Icon(Icons.map_outlined, color: _C.cyan, size: 28),
//           ),
//           const SizedBox(height: 16),
//           const Text('Live Route Map',
//               style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w700)),
//           const SizedBox(height: 6),
//           const Text('GPS tracking integration required',
//               style: TextStyle(color: _C.dim, fontSize: 12)),
//         ],
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:saas/models/employee_task.dart';
import 'package:saas/viewmodels/employee_task.dart';

// ─────────────────────────────────────────────────────────────────────────────
//  APP COLORS  — Single source of truth for the light SaaS theme
//  Add this class to a shared `app_colors.dart` file and import it everywhere.
// ─────────────────────────────────────────────────────────────────────────────
class AppColors {
  AppColors._();

  // Backgrounds
  static const Color scaffold   = Color(0xFFF5F7FA); // off-white page bg
  static const Color card       = Color(0xFFFFFFFF); // pure white cards
  static const Color cardAlt    = Color(0xFFF9FAFB); // slightly tinted card
  static const Color panelBg    = Color(0xFFEEF2F7); // input / section bg

  // Borders & dividers
  static const Color border     = Color(0xFFE4E9F0);
  static const Color divider    = Color(0xFFF0F2F6);

  // Text
  static const Color textPrimary   = Color(0xFF111827); // headings
  static const Color textSecondary = Color(0xFF4B5563); // sub-headings
  static const Color textMuted     = Color(0xFF9CA3AF); // labels / hints

  // Brand accents (same hue family as dark theme for consistency)
  static const Color blue       = Color(0xFF0EA5E9); // primary CTA / cyan
  static const Color green      = Color(0xFF10B981);
  static const Color purple     = Color(0xFF6366F1);
  static const Color amber      = Color(0xFFF59E0B);
  static const Color red        = Color(0xFFEF4444);
  static const Color orange     = Color(0xFFF97316);

  // Shadows
  static const Color shadowLight = Color(0x0A000000); // 4 % black
  static const Color shadowMid   = Color(0x14000000); // 8 % black
}

// ─────────────────────────────────────────────────────────────────────────────
//  TEXT STYLES — shared typography scale
// ─────────────────────────────────────────────────────────────────────────────
class AppTextStyles {
  AppTextStyles._();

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
    fontWeight: FontWeight.w400,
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
    letterSpacing: 0.3,
    color: AppColors.textPrimary,
  );

  static const TextStyle titleMD = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w700,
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

// ─────────────────────────────────────────────────────────────────────────────
//  SHARED DECORATION HELPERS
// ─────────────────────────────────────────────────────────────────────────────
BoxDecoration _cardDecoration({Color? color, double radius = 14}) =>
    BoxDecoration(
      color: color ?? AppColors.card,
      borderRadius: BorderRadius.circular(radius),
      border: Border.all(color: AppColors.border),
      boxShadow: const [
        BoxShadow(color: AppColors.shadowLight, blurRadius: 8, offset: Offset(0, 2)),
        BoxShadow(color: AppColors.shadowMid,   blurRadius: 1, offset: Offset(0, 1)),
      ],
    );

// ─────────────────────────────────────────────────────────────────────────────
//  MY TASKS SCREEN  (View entry point — provides ViewModel)
// ─────────────────────────────────────────────────────────────────────────────
class MyTasksScreen extends StatelessWidget {
  const MyTasksScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => TaskViewModel(),
      child: const _TasksBody(),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
//  TASKS BODY  (Stateful shell — owns TabController & SearchController only)
// ─────────────────────────────────────────────────────────────────────────────
class _TasksBody extends StatefulWidget {
  const _TasksBody();

  @override
  State<_TasksBody> createState() => _TasksBodyState();
}

class _TasksBodyState extends State<_TasksBody>
    with SingleTickerProviderStateMixin {
  late final TabController _tabCtrl;
  final TextEditingController _searchCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    _tabCtrl = TabController(length: 2, vsync: this);
    _searchCtrl.addListener(
      () => context.read<TaskViewModel>().setSearch(_searchCtrl.text),
    );
  }

  @override
  void dispose() {
    _tabCtrl.dispose();
    _searchCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffold,
      body: SafeArea(
        child: Column(
          children: [
            _ScreenHeader(searchCtrl: _searchCtrl),
            _TasksTabBar(controller: _tabCtrl),
            Expanded(
              child: TabBarView(
                controller: _tabCtrl,
                children: const [
                  _AssignmentHubTab(),
                  _LiveRouteMapTab(),
                ],
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: _NewTaskFab(),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
//  NEW TASK FAB
// ─────────────────────────────────────────────────────────────────────────────
class _NewTaskFab extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return FloatingActionButton.extended(
      onPressed: () {},
      backgroundColor: AppColors.blue,
      foregroundColor: Colors.white,
      elevation: 3,
      icon: const Icon(Icons.add_rounded, size: 18),
      label: const Text(
        'NEW TASK',
        style: TextStyle(fontSize: 11, fontWeight: FontWeight.w800, letterSpacing: 1),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
//  SCREEN HEADER
// ─────────────────────────────────────────────────────────────────────────────
class _ScreenHeader extends StatelessWidget {
  final TextEditingController searchCtrl;
  const _ScreenHeader({required this.searchCtrl});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.scaffold,
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _BreadcrumbBadge(),
          const SizedBox(height: 10),
          _TitleRow(),
          const SizedBox(height: 2),
          _SubtitleRow(),
          const SizedBox(height: 14),
          _SearchBar(controller: searchCtrl),
          const SizedBox(height: 10),
          const _FilterRow(),
          const SizedBox(height: 6),
        ],
      ),
    );
  }
}

class _BreadcrumbBadge extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.purple.withOpacity(0.08),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: AppColors.purple.withOpacity(0.2)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.hub_outlined, color: AppColors.purple, size: 10),
          const SizedBox(width: 5),
          Text(
            'ASSIGNMENT HUB',
            style: AppTextStyles.labelXS.copyWith(color: AppColors.purple),
          ),
        ],
      ),
    );
  }
}

class _TitleRow extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return RichText(
      text: TextSpan(
        children: [
          TextSpan(
            text: 'Active ',
            style: AppTextStyles.heading,
          ),
          TextSpan(
            text: 'Tasks',
            style: AppTextStyles.heading.copyWith(color: AppColors.blue),
          ),
        ],
      ),
    );
  }
}

class _SubtitleRow extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text('Manage your operational queue', style: AppTextStyles.bodySM),
        const SizedBox(width: 6),
        const _Dot(),
        const SizedBox(width: 6),
        Text('SORTED BY', style: AppTextStyles.labelSM),
        const SizedBox(width: 4),
        Text(
          'NEAREST',
          style: AppTextStyles.labelSM.copyWith(color: AppColors.blue, fontWeight: FontWeight.w700),
        ),
      ],
    );
  }
}

class _SearchBar extends StatelessWidget {
  final TextEditingController controller;
  const _SearchBar({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 40,
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.border),
        boxShadow: const [
          BoxShadow(color: AppColors.shadowLight, blurRadius: 6, offset: Offset(0, 2)),
        ],
      ),
      child: TextField(
        controller: controller,
        style: AppTextStyles.bodyMD,
        decoration: InputDecoration(
          hintText: 'Search mission queue...',
          hintStyle: AppTextStyles.bodySM.copyWith(color: AppColors.textMuted),
          prefixIcon: const Icon(Icons.search_rounded, color: AppColors.textMuted, size: 16),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(vertical: 11),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
//  FILTER ROW
// ─────────────────────────────────────────────────────────────────────────────
class _FilterRow extends StatelessWidget {
  const _FilterRow();

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<TaskViewModel>();
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          TaskFilterChip(
            label: 'PRIORITY',
            value: vm.priorityFilter,
            options: const ['ALL', 'HIGH', 'MEDIUM', 'LOW'],
            onChanged: vm.setPriority,
          ),
          const SizedBox(width: 8),
          TaskFilterChip(
            label: 'SORT',
            value: vm.sortOrder,
            options: const ['NEAREST', 'FARTHEST'],
            onChanged: vm.setSort,
          ),
        ],
      ),
    );
  }
}

/// Reusable filter chip — can be used across screens.
class TaskFilterChip extends StatelessWidget {
  final String label;
  final String value;
  final List<String> options;
  final ValueChanged<String> onChanged;

  const TaskFilterChip({
    super.key,
    required this.label,
    required this.value,
    required this.options,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () async {
        final selected = await _showFilterSheet(context);
        if (selected != null) onChanged(selected);
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 7),
        decoration: _cardDecoration(radius: 8),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('$label: ', style: AppTextStyles.labelSM),
            Text(
              value,
              style: AppTextStyles.labelSM.copyWith(
                color: AppColors.textPrimary,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(width: 3),
            const Icon(Icons.keyboard_arrow_down_rounded, color: AppColors.textMuted, size: 14),
          ],
        ),
      ),
    );
  }

  Future<String?> _showFilterSheet(BuildContext context) {
    return showModalBottomSheet<String>(
      context: context,
      backgroundColor: AppColors.card,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(18)),
      ),
      builder: (_) => _FilterBottomSheet(options: options, current: value),
    );
  }
}

class _FilterBottomSheet extends StatelessWidget {
  final List<String> options;
  final String current;
  const _FilterBottomSheet({required this.options, required this.current});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const SizedBox(height: 12),
        Container(
          width: 36,
          height: 4,
          decoration: BoxDecoration(
            color: AppColors.border,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        const SizedBox(height: 16),
        ...options.map(
          (o) => ListTile(
            title: Text(
              o,
              style: AppTextStyles.bodyMD.copyWith(
                color: o == current ? AppColors.blue : AppColors.textPrimary,
                fontWeight: o == current ? FontWeight.w700 : FontWeight.w500,
              ),
            ),
            trailing: o == current
                ? const Icon(Icons.check_rounded, color: AppColors.blue, size: 18)
                : null,
            onTap: () => Navigator.pop(context, o),
          ),
        ),
        const SizedBox(height: 8),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
//  TAB BAR
// ─────────────────────────────────────────────────────────────────────────────
class _TasksTabBar extends StatelessWidget {
  final TabController controller;
  const _TasksTabBar({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 4, 16, 8),
      height: 42,
      decoration: _cardDecoration(radius: 10),
      child: TabBar(
        controller: controller,
        indicator: BoxDecoration(
          color: AppColors.purple.withOpacity(0.1),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: AppColors.purple.withOpacity(0.25)),
        ),
        indicatorPadding: const EdgeInsets.all(3),
        dividerColor: Colors.transparent,
        labelStyle: const TextStyle(fontSize: 10, fontWeight: FontWeight.w700, letterSpacing: 0.5),
        unselectedLabelStyle: const TextStyle(fontSize: 10, fontWeight: FontWeight.w500),
        labelColor: AppColors.purple,
        unselectedLabelColor: AppColors.textMuted,
        tabs: const [
          Tab(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.hub_outlined, size: 13),
                SizedBox(width: 5),
                Text('ASSIGNMENT HUB'),
              ],
            ),
          ),
          Tab(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.map_outlined, size: 13),
                SizedBox(width: 5),
                Text('LIVE ROUTE MAP'),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
//  ASSIGNMENT HUB TAB
// ─────────────────────────────────────────────────────────────────────────────
class _AssignmentHubTab extends StatelessWidget {
  const _AssignmentHubTab();

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<TaskViewModel>();
    final grouped = vm.groupedTasks;

    if (grouped.isEmpty) {
      return const _EmptyState();
    }

    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 110),
      itemCount: grouped.length,
      itemBuilder: (_, i) {
        final group = grouped.keys.elementAt(i);
        final tasks = grouped[group]!;
        return _TaskGroupSection(group: group, tasks: tasks, vm: vm);
      },
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
//  EMPTY STATE
// ─────────────────────────────────────────────────────────────────────────────
class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: AppColors.panelBg,
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.border),
            ),
            child: const Icon(Icons.task_alt_outlined, color: AppColors.textMuted, size: 26),
          ),
          const SizedBox(height: 14),
          Text('No tasks found', style: AppTextStyles.titleMD.copyWith(color: AppColors.textSecondary)),
          const SizedBox(height: 4),
          Text('Your queue is clear', style: AppTextStyles.bodySM),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
//  TASK GROUP SECTION
// ─────────────────────────────────────────────────────────────────────────────
class _TaskGroupSection extends StatelessWidget {
  final TaskGroup group;
  final List<TaskModel> tasks;
  final TaskViewModel vm;

  const _TaskGroupSection({
    required this.group,
    required this.tasks,
    required this.vm,
  });

  @override
  Widget build(BuildContext context) {
    final collapsed = vm.isGroupCollapsed(group);
    final count = vm.countForGroup(group);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 18),
        // Group header
        GestureDetector(
          onTap: () => vm.toggleGroup(group),
          child: Row(
            children: [
              _GroupIconBadge(group: group),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      tasks.first.groupLabel,
                      style: AppTextStyles.titleSM,
                    ),
                    const SizedBox(height: 1),
                    Text(
                      '$count OPERATIONAL TARGETS',
                      style: AppTextStyles.labelXS,
                    ),
                  ],
                ),
              ),
              AnimatedRotation(
                turns: collapsed ? 0 : 0.5,
                duration: const Duration(milliseconds: 200),
                child: const Icon(
                  Icons.keyboard_arrow_down_rounded,
                  color: AppColors.textMuted,
                  size: 18,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        // Cards container
        if (!collapsed)
          Container(
            decoration: _cardDecoration(),
            child: Column(
              children: tasks.asMap().entries.map((entry) {
                final isLast = entry.key == tasks.length - 1;
                return Column(
                  children: [
                    TaskCard(task: entry.value),
                    if (!isLast)
                      const Divider(
                        color: AppColors.divider,
                        height: 1,
                        indent: 14,
                        endIndent: 14,
                      ),
                  ],
                );
              }).toList(),
            ),
          ),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
//  GROUP ICON BADGE  — reusable across screens
// ─────────────────────────────────────────────────────────────────────────────
class _GroupIconBadge extends StatelessWidget {
  final TaskGroup group;
  const _GroupIconBadge({required this.group});

  ({IconData icon, Color color}) get _config {
    switch (group) {
      case TaskGroup.today:
        return (icon: Icons.today_outlined, color: AppColors.blue);
      case TaskGroup.yesterday:
        return (icon: Icons.history_outlined, color: AppColors.amber);
      case TaskGroup.thisWeek:
        return (icon: Icons.date_range_outlined, color: AppColors.purple);
      case TaskGroup.thisMonth:
        return (icon: Icons.calendar_month_outlined, color: AppColors.green);
    }
  }

  @override
  Widget build(BuildContext context) {
    final cfg = _config;
    return Container(
      width: 30,
      height: 30,
      decoration: BoxDecoration(
        color: cfg.color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: cfg.color.withOpacity(0.25)),
      ),
      child: Icon(cfg.icon, color: cfg.color, size: 15),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
//  TASK CARD  — extracted as public reusable widget
// ─────────────────────────────────────────────────────────────────────────────
class TaskCard extends StatelessWidget {
  final TaskModel task;
  const TaskCard({super.key, required this.task});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Row 1: badges
          Wrap(
            spacing: 6,
            runSpacing: 4,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              TaskCategoryBadge(task: task),
              const _Dot(),
              TaskStatusBadge(status: task.status),
              const _Dot(),
              TaskPriorityBadge(priority: task.priority),
            ],
          ),
          const SizedBox(height: 7),
          // Title
          Text(
            task.title,
            style: AppTextStyles.titleMD,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 5),
          // Location
          Row(
            children: [
              const Icon(Icons.location_on_outlined, color: AppColors.textMuted, size: 12),
              const SizedBox(width: 3),
              Expanded(
                child: Text(
                  '${task.storeName} • ${task.address}',
                  style: AppTextStyles.bodySM,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          // Row 3: metrics + CTA
          Row(
            children: [
              TaskMetricPill(
                icon: Icons.navigation_outlined,
                iconColor: AppColors.blue,
                label: 'DISTANCE',
                value: '${task.distanceKm} km',
              ),
              const SizedBox(width: 10),
              TaskMetricPill(
                icon: Icons.access_time_rounded,
                iconColor: AppColors.red,
                label: 'ARRIVAL',
                value: '${task.arrivalMins} mins',
              ),
              const Spacer(),
              TaskStartButton(task: task),
            ],
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
//  BADGE COMPONENTS  — all public & reusable
// ─────────────────────────────────────────────────────────────────────────────
class TaskCategoryBadge extends StatelessWidget {
  final TaskModel task;
  const TaskCategoryBadge({super.key, required this.task});

  Color get _color {
    switch (task.category) {
      case TaskCategory.audit:   return AppColors.amber;
      case TaskCategory.retail:  return AppColors.blue;
      case TaskCategory.survey:  return AppColors.purple;
      case TaskCategory.finance: return AppColors.green;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Text(
      task.categoryLabel,
      style: AppTextStyles.labelXS.copyWith(color: _color),
    );
  }
}

class TaskStatusBadge extends StatelessWidget {
  final TaskStatus status;
  const TaskStatusBadge({super.key, required this.status});

  Color get _color {
    switch (status) {
      case TaskStatus.pending:    return AppColors.textMuted;
      case TaskStatus.inProgress: return AppColors.blue;
      case TaskStatus.delayed:    return AppColors.red;
      case TaskStatus.completed:  return AppColors.green;
    }
  }

  String get _label {
    switch (status) {
      case TaskStatus.pending:    return 'PENDING';
      case TaskStatus.inProgress: return 'IN PROGRESS';
      case TaskStatus.delayed:    return 'DELAYED';
      case TaskStatus.completed:  return 'COMPLETED';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Text(
      _label,
      style: AppTextStyles.labelXS.copyWith(color: _color),
    );
  }
}

class TaskPriorityBadge extends StatelessWidget {
  final TaskPriority priority;
  const TaskPriorityBadge({super.key, required this.priority});

  Color get _accent {
    switch (priority) {
      case TaskPriority.high:   return AppColors.red;
      case TaskPriority.medium: return AppColors.orange;
      case TaskPriority.low:    return AppColors.green;
    }
  }

  String get _label {
    switch (priority) {
      case TaskPriority.high:   return 'HIGH';
      case TaskPriority.medium: return 'MED';
      case TaskPriority.low:    return 'LOW';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: _accent.withOpacity(0.1),
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: _accent.withOpacity(0.3)),
      ),
      child: Text(
        _label,
        style: AppTextStyles.labelXS.copyWith(color: _accent),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
//  METRIC PILL  — reusable stat display
// ─────────────────────────────────────────────────────────────────────────────
class TaskMetricPill extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String label;
  final String value;

  const TaskMetricPill({
    super.key,
    required this.icon,
    required this.iconColor,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, color: iconColor, size: 10),
            const SizedBox(width: 3),
            Text(label, style: AppTextStyles.labelXS),
          ],
        ),
        const SizedBox(height: 2),
        Text(
          value,
          style: AppTextStyles.titleSM.copyWith(fontSize: 13),
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
//  START TASK BUTTON  — reusable CTA
// ─────────────────────────────────────────────────────────────────────────────
class TaskStartButton extends StatelessWidget {
  final TaskModel task;
  const TaskStartButton({super.key, required this.task});

  Color get _accent {
    switch (task.status) {
      case TaskStatus.inProgress: return AppColors.blue;
      case TaskStatus.delayed:    return AppColors.red;
      default:                    return AppColors.purple;
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {},
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
        decoration: BoxDecoration(
          color: _accent.withOpacity(0.08),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: _accent.withOpacity(0.3)),
        ),
        child: Text(
          'START',
          style: TextStyle(
            color: _accent,
            fontSize: 9,
            fontWeight: FontWeight.w800,
            letterSpacing: 0.8,
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
//  LIVE ROUTE MAP TAB  (placeholder)
// ─────────────────────────────────────────────────────────────────────────────
class _LiveRouteMapTab extends StatelessWidget {
  const _LiveRouteMapTab();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(
              color: AppColors.blue.withOpacity(0.08),
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.blue.withOpacity(0.25)),
            ),
            child: const Icon(Icons.map_outlined, color: AppColors.blue, size: 28),
          ),
          const SizedBox(height: 16),
          Text(
            'Live Route Map',
            style: AppTextStyles.titleMD.copyWith(fontSize: 16),
          ),
          const SizedBox(height: 6),
          const Text(
            'GPS tracking integration required',
            style: AppTextStyles.bodySM,
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
//  SHARED MICRO WIDGET
// ─────────────────────────────────────────────────────────────────────────────
class _Dot extends StatelessWidget {
  const _Dot();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 3,
      height: 3,
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        color: AppColors.textMuted,
      ),
    );
  }
}