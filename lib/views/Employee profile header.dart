// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:provider/provider.dart';

// import '../models/employee_profile_model.dart';
// import '../viewmodels/employee_profile_viewmodel.dart';

// // ─────────────────────────────────────────────────────────────
// // CONSTANTS
// // ─────────────────────────────────────────────────────────────

// abstract class PColors {
//   static const bg             = Color(0xFF080C18);
//   static const surface        = Color(0xFF0F1623);
//   static const card           = Color(0xFF131C2B);
//   static const cardElevated   = Color(0xFF172030);
//   static const border         = Color(0xFF1E2D42);
//   static const borderLight    = Color(0xFF243548);

//   static const accent         = Color(0xFF38BDF8);
//   static const accentDeep     = Color(0xFF0284C7);
//   static const accentSoft     = Color(0xFF0C2030);
//   static const accentGlow     = Color(0x2038BDF8);

//   static const success        = Color(0xFF10B981);
//   static const successSoft    = Color(0xFF082820);
//   static const warning        = Color(0xFFF59E0B);
//   static const warningSoft    = Color(0xFF231A06);
//   static const error          = Color(0xFFEF4444);
//   static const errorSoft      = Color(0xFF200A0A);

//   static const textPrimary    = Color(0xFFF1F5F9);
//   static const textSecondary  = Color(0xFF7A94B0);
//   static const textMuted      = Color(0xFF3D5470);
//   static const textInput      = Color(0xFFCBD5E1);

//   static const inputBg        = Color(0xFF0B1220);
//   static const inputBorder    = Color(0xFF1E2D42);
//   static const inputFocus     = Color(0xFF38BDF8);
//   static const inputLabel     = Color(0xFF5A7A96);

//   static const divider        = Color(0xFF162030);
//   static const shimmer1       = Color(0xFF141E2E);
//   static const shimmer2       = Color(0xFF1A2638);
// }

// abstract class PRadius {
//   static const double screen  = 0;
//   static const double card    = 18.0;
//   static const double cardSm  = 12.0;
//   static const double input   = 12.0;
//   static const double badge   = 20.0;
//   static const double btn     = 12.0;
//   static const double avatar  = 999.0;
//   static const double icon    = 10.0;
// }

// abstract class PSpacing {
//   static const double xs  = 4.0;
//   static const double sm  = 8.0;
//   static const double md  = 12.0;
//   static const double lg  = 16.0;
//   static const double xl  = 20.0;
//   static const double xxl = 28.0;
// }

// abstract class PDuration {
//   static const fast   = Duration(milliseconds: 180);
//   static const medium = Duration(milliseconds: 320);
//   static const slow   = Duration(milliseconds: 500);
// }

// // ─────────────────────────────────────────────────────────────
// // STATUS HELPERS
// // ─────────────────────────────────────────────────────────────

// class StatusMeta {
//   final String label;
//   final Color color;
//   final Color bg;
//   final Color border;
//   const StatusMeta(this.label, this.color, this.bg, this.border);
// }

// StatusMeta statusMeta(EmployeeStatus s) => switch (s) {
//       EmployeeStatus.active  => const StatusMeta('Active',   PColors.success, PColors.successSoft, PColors.success),
//       EmployeeStatus.onDuty  => const StatusMeta('On Duty',  PColors.accent,  PColors.accentSoft,  PColors.accent),
//       EmployeeStatus.onLeave => const StatusMeta('On Leave', PColors.warning, PColors.warningSoft, PColors.warning),
//       EmployeeStatus.offline => const StatusMeta('Offline',  PColors.error,   PColors.errorSoft,   PColors.error),
//     };

// // ─────────────────────────────────────────────────────────────
// // RESPONSIVE SCALE
// // ─────────────────────────────────────────────────────────────

// class _RS {
//   final double avatarOuter;
//   final double avatarInner;
//   final double nameFs;
//   final double subFs;
//   final double bodyFs;
//   final double labelFs;
//   final double hPad;
//   final bool compactTopBar;

//   const _RS({
//     required this.avatarOuter,
//     required this.avatarInner,
//     required this.nameFs,
//     required this.subFs,
//     required this.bodyFs,
//     required this.labelFs,
//     required this.hPad,
//     required this.compactTopBar,
//   });

//   factory _RS.of(double w) {
//     if (w < 350) {
//       return const _RS(avatarOuter: 80, avatarInner: 74, nameFs: 18,
//           subFs: 11, bodyFs: 12, labelFs: 10, hPad: 14, compactTopBar: true);
//     } else if (w < 400) {
//       return const _RS(avatarOuter: 90, avatarInner: 84, nameFs: 20,
//           subFs: 12, bodyFs: 13, labelFs: 10.5, hPad: 18, compactTopBar: false);
//     } else {
//       return const _RS(avatarOuter: 100, avatarInner: 93, nameFs: 22,
//           subFs: 13, bodyFs: 14, labelFs: 11, hPad: 20, compactTopBar: false);
//     }
//   }
// }

// // ─────────────────────────────────────────────────────────────
// // MAIN SCREEN
// // ─────────────────────────────────────────────────────────────

// class EmployeeProfileScreen extends StatefulWidget {
//   const EmployeeProfileScreen({super.key});

//   @override
//   State<EmployeeProfileScreen> createState() => _EmployeeProfileScreenState();
// }

// class _EmployeeProfileScreenState extends State<EmployeeProfileScreen>
//     with SingleTickerProviderStateMixin {
//   late AnimationController _fadeCtrl;
//   late Animation<double> _fadeAnim;

//   @override
//   void initState() {
//     super.initState();
//     _fadeCtrl = AnimationController(vsync: this, duration: PDuration.slow);
//     _fadeAnim = CurvedAnimation(parent: _fadeCtrl, curve: Curves.easeOut);
//     _fadeCtrl.forward();

//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       context.read<EmployeeProfileViewModel>().fetchEmployeeProfile();
//     });
//   }

//   @override
//   void dispose() {
//     _fadeCtrl.dispose();
//     super.dispose();
//   }

//   void _openEditSheet() async {
//     final vm = context.read<EmployeeProfileViewModel>();
//     await showModalBottomSheet<EmployeeData>(
//       context: context,
//       isScrollControlled: true,
//       backgroundColor: Colors.transparent,
//       builder: (_) => _EditProfileSheet(employee: vm.employee),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     final vm = Provider.of<EmployeeProfileViewModel>(context);
//     final employee = vm.employee;
//     final w = MediaQuery.of(context).size.width;
//     final rs = _RS.of(w);
//     final sm = statusMeta(employee.status);

//     Widget content;
//     if (vm.isLoading) {
//       content = const Center(
//         child: CircularProgressIndicator(
//           color: PColors.accent,
//           strokeWidth: 2,
//         ),
//       );
//     } else if (vm.error != null) {
//       content = Center(
//         child: Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 20),
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               Icon(Icons.error_outline_rounded, color: PColors.error, size: 26),
//               const SizedBox(height: 10),
//               Text(
//                 vm.error!,
//                 textAlign: TextAlign.center,
//                 style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
//               ),
//               const SizedBox(height: 16),
//               ElevatedButton(
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: PColors.accent,
//                   foregroundColor: Colors.black,
//                   padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
//                   shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//                 ),
//                 onPressed: () => vm.fetchEmployeeProfile(),
//                 child: const Text('Retry'),
//               ),
//             ],
//           ),
//         ),
//       );
//     } else {
//       content = FadeTransition(
//         opacity: _fadeAnim,
//         child: CustomScrollView(
//           physics: const BouncingScrollPhysics(),
//           slivers: [
//             // ── App Bar ───────────────────────────────────
//             _ProfileSliverAppBar(
//               employee: employee,
//               rs: rs,
//               sm: sm,
//               onEdit: _openEditSheet,
//             ),

//             // ── Content ───────────────────────────────────
//             SliverPadding(
//               padding: EdgeInsets.symmetric(
//                 horizontal: rs.hPad,
//                 vertical: PSpacing.xl,
//               ),
//               sliver: SliverList(
//                 delegate: SliverChildListDelegate([
//                   _QuickStatsRow(rs: rs),
//                   const SizedBox(height: PSpacing.xl),
//                   _InfoSection(
//                     title: 'Contact Information',
//                     icon: Icons.contact_phone_outlined,
//                     children: [
//                       _InfoTile(
//                         icon: Icons.mail_outline_rounded,
//                         label: 'Email',
//                         value: employee.email,
//                         rs: rs,
//                       ),
//                       _InfoTile(
//                         icon: Icons.phone_outlined,
//                         label: 'Phone',
//                         value: employee.phone,
//                         rs: rs,
//                       ),
//                       _InfoTile(
//                         icon: Icons.location_on_outlined,
//                         label: 'Location',
//                         value: employee.location,
//                         rs: rs,
//                       ),
//                     ],
//                   ),
//                   const SizedBox(height: PSpacing.lg),
//                   _InfoSection(
//                     title: 'Employment Details',
//                     icon: Icons.work_outline_rounded,
//                     children: [
//                       _InfoTile(
//                         icon: Icons.badge_outlined,
//                         label: 'Employee ID',
//                         value: employee.employeeId,
//                         rs: rs,
//                       ),
//                       _InfoTile(
//                         icon: Icons.business_center_outlined,
//                         label: 'Department',
//                         value: employee.department,
//                         rs: rs,
//                       ),
//                       _InfoTile(
//                         icon: Icons.calendar_today_outlined,
//                         label: 'Joined',
//                         value: employee.joinDate,
//                         rs: rs,
//                       ),
//                     ],
//                   ),
//                   const SizedBox(height: PSpacing.xxl),

//                   // Edit profile CTA
//                   _EditProfileCTA(onTap: _openEditSheet, rs: rs),
//                   const SizedBox(height: PSpacing.xxl),
//                 ]),
//               ),
//             ),
//           ],
//         ),
//       );
//     }

//     return AnnotatedRegion<SystemUiOverlayStyle>(
//       value: SystemUiOverlayStyle.light,
//       child: Scaffold(
//         backgroundColor: PColors.bg,
//         body: content,
//       ),
//     );
//   }
// }

// // ─────────────────────────────────────────────────────────────
// // SLIVER APP BAR  (hero header)
// // ─────────────────────────────────────────────────────────────

// class _ProfileSliverAppBar extends StatelessWidget {
//   final EmployeeData employee;
//   final _RS rs;
//   final StatusMeta sm;
//   final VoidCallback onEdit;

//   const _ProfileSliverAppBar({
//     required this.employee,
//     required this.rs,
//     required this.sm,
//     required this.onEdit,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return SliverAppBar(
//       expandedHeight: 280,
//       pinned: true,
//       backgroundColor: PColors.surface,
//       elevation: 0,
//       leading: GestureDetector(
//         onTap: () => Navigator.maybePop(context),
//         child: Container(
//           margin: const EdgeInsets.all(10),
//           decoration: BoxDecoration(
//             color: PColors.card,
//             borderRadius: BorderRadius.circular(10),
//             border: Border.all(color: PColors.border),
//           ),
//           child: const Icon(Icons.arrow_back_ios_new_rounded,
//               size: 15, color: PColors.textSecondary),
//         ),
//       ),
//       actions: [
//         GestureDetector(
//           onTap: onEdit,
//           child: Container(
//             margin: const EdgeInsets.only(right: 14, top: 10, bottom: 10),
//             padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 0),
//             decoration: BoxDecoration(
//               color: PColors.accentSoft,
//               borderRadius: BorderRadius.circular(10),
//               border: Border.all(color: PColors.accent.withOpacity(0.35)),
//             ),
//             child: const Row(
//               children: [
//                 Icon(Icons.edit_outlined, size: 14, color: PColors.accent),
//                 SizedBox(width: 6),
//                 Text('Edit Profile',
//                     style: TextStyle(
//                       color: PColors.accent,
//                       fontSize: 13,
//                       fontWeight: FontWeight.w600,
//                     )),
//               ],
//             ),
//           ),
//         ),
//       ],
//       flexibleSpace: FlexibleSpaceBar(
//         collapseMode: CollapseMode.parallax,
//         background: _HeroHeader(
//           employee: employee,
//           rs: rs,
//           sm: sm,
//         ),
//       ),
//       bottom: PreferredSize(
//         preferredSize: const Size.fromHeight(1),
//         child: Container(height: 1, color: PColors.border),
//       ),
//     );
//   }
// }

// // ─────────────────────────────────────────────────────────────
// // HERO HEADER (flexible space content)
// // ─────────────────────────────────────────────────────────────

// class _HeroHeader extends StatelessWidget {
//   final EmployeeData employee;
//   final _RS rs;
//   final StatusMeta sm;

//   const _HeroHeader({
//     required this.employee,
//     required this.rs,
//     required this.sm,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       decoration: const BoxDecoration(
//         color: PColors.surface,
//       ),
//       child: Stack(
//         children: [
//           // Background mesh gradient
//           Positioned.fill(
//             child: CustomPaint(painter: _MeshPainter()),
//           ),

//           // Content
//           Positioned.fill(
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 const SizedBox(height: 56), // appbar height offset

//                 // Avatar
//                 _HeroAvatar(employee: employee, rs: rs, sm: sm),

//                 const SizedBox(height: PSpacing.lg),

//                 // Name
//                 Padding(
//                   padding: EdgeInsets.symmetric(horizontal: rs.hPad),
//                   child: Text(
//                     employee.fullName,
//                     textAlign: TextAlign.center,
//                     maxLines: 1,
//                     overflow: TextOverflow.ellipsis,
//                     style: TextStyle(
//                       color: PColors.textPrimary,
//                       fontSize: rs.nameFs,
//                       fontWeight: FontWeight.w800,
//                       letterSpacing: -0.5,
//                     ),
//                   ),
//                 ),

//                 const SizedBox(height: PSpacing.xs),

//                 // Role + status row
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     Text(
//                       employee.role,
//                       style: TextStyle(
//                         color: PColors.textSecondary,
//                         fontSize: rs.subFs,
//                         fontWeight: FontWeight.w500,
//                       ),
//                     ),
//                     Container(
//                       width: 4,
//                       height: 4,
//                       margin: const EdgeInsets.symmetric(horizontal: 8),
//                       decoration: const BoxDecoration(
//                         color: PColors.textMuted,
//                         shape: BoxShape.circle,
//                       ),
//                     ),
//                     _StatusPill(sm: sm, fs: rs.subFs),
//                   ],
//                 ),

//                 const SizedBox(height: PSpacing.sm),

//                 // Department
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     const Icon(Icons.business_outlined,
//                         size: 12, color: PColors.textMuted),
//                     const SizedBox(width: 5),
//                     Text(
//                       employee.department,
//                       style: TextStyle(
//                         color: PColors.textMuted,
//                         fontSize: rs.labelFs,
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// /// Gradient avatar with status indicator ring
// class _HeroAvatar extends StatelessWidget {
//   final EmployeeData employee;
//   final _RS rs;
//   final StatusMeta sm;

//   const _HeroAvatar({
//     required this.employee,
//     required this.rs,
//     required this.sm,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Stack(
//       alignment: Alignment.center,
//       children: [
//         // Outer glow ring
//         Container(
//           width: rs.avatarOuter + 10,
//           height: rs.avatarOuter + 10,
//           decoration: BoxDecoration(
//             shape: BoxShape.circle,
//             gradient: RadialGradient(
//               colors: [
//                 PColors.accent.withOpacity(0.18),
//                 Colors.transparent,
//               ],
//             ),
//           ),
//         ),

//         // Gradient border ring
//         Container(
//           width: rs.avatarOuter,
//           height: rs.avatarOuter,
//           decoration: const BoxDecoration(
//             shape: BoxShape.circle,
//             gradient: LinearGradient(
//               begin: Alignment.topLeft,
//               end: Alignment.bottomRight,
//               colors: [Color(0xFF38BDF8), Color(0xFF818CF8), Color(0xFF10B981)],
//             ),
//           ),
//           padding: const EdgeInsets.all(3),
//           child: Container(
//             decoration: const BoxDecoration(
//               shape: BoxShape.circle,
//               color: PColors.surface,
//             ),
//             child: ClipOval(
//               child: employee.avatarUrl != null
//                   ? Image.network(employee.avatarUrl!, fit: BoxFit.cover,
//                       errorBuilder: (_, __, ___) =>
//                           _Initials(initials: employee.initials,
//                               size: rs.avatarInner))
//                   : _Initials(initials: employee.initials, size: rs.avatarInner),
//             ),
//           ),
//         ),

//         // Status dot — bottom right
//         Positioned(
//           bottom: 6,
//           right: 6,
//           child: Container(
//             width: 18,
//             height: 18,
//             decoration: BoxDecoration(
//               color: sm.bg,
//               shape: BoxShape.circle,
//               border: Border.all(color: PColors.surface, width: 2.5),
//             ),
//             child: Center(
//               child: Container(
//                 width: 8,
//                 height: 8,
//                 decoration: BoxDecoration(
//                   color: sm.color,
//                   shape: BoxShape.circle,
//                   boxShadow: [
//                     BoxShadow(
//                       color: sm.color.withOpacity(0.7),
//                       blurRadius: 5,
//                       spreadRadius: 1,
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         ),
//       ],
//     );
//   }
// }

// class _Initials extends StatelessWidget {
//   final String initials;
//   final double size;

//   const _Initials({required this.initials, required this.size});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: size,
//       height: size,
//       decoration: const BoxDecoration(
//         gradient: LinearGradient(
//           begin: Alignment.topLeft,
//           end: Alignment.bottomRight,
//           colors: [Color(0xFF1A3048), Color(0xFF0C1D2C)],
//         ),
//       ),
//       child: Center(
//         child: Text(
//           initials,
//           style: TextStyle(
//             color: PColors.accent,
//             fontSize: size * 0.30,
//             fontWeight: FontWeight.w800,
//             letterSpacing: 1,
//           ),
//         ),
//       ),
//     );
//   }
// }

// class _StatusPill extends StatelessWidget {
//   final StatusMeta sm;
//   final double fs;
//   const _StatusPill({required this.sm, required this.fs});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
//       decoration: BoxDecoration(
//         color: sm.bg,
//         borderRadius: BorderRadius.circular(PRadius.badge),
//         border: Border.all(color: sm.border.withOpacity(0.35)),
//       ),
//       child: Row(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Container(
//             width: 6,
//             height: 6,
//             decoration: BoxDecoration(
//               color: sm.color,
//               shape: BoxShape.circle,
//               boxShadow: [BoxShadow(color: sm.color.withOpacity(0.6), blurRadius: 4)],
//             ),
//           ),
//           const SizedBox(width: 5),
//           Text(sm.label,
//               style: TextStyle(
//                   color: sm.color, fontSize: fs - 1, fontWeight: FontWeight.w600)),
//         ],
//       ),
//     );
//   }
// }

// // ─────────────────────────────────────────────────────────────
// // QUICK STATS ROW
// // ─────────────────────────────────────────────────────────────

// class _QuickStatsRow extends StatelessWidget {
//   final _RS rs;
//   const _QuickStatsRow({required this.rs});

//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       children: [
//         _StatChip(label: 'EMP ID', value: 'EMP-00421', icon: Icons.badge_outlined, rs: rs),
//         const SizedBox(width: PSpacing.sm),
//         _StatChip(label: 'Joined', value: 'Jan 2022', icon: Icons.calendar_today_outlined, rs: rs),
//         const SizedBox(width: PSpacing.sm),
//         _StatChip(label: 'Visits', value: '142', icon: Icons.directions_walk_outlined, rs: rs),
//       ],
//     );
//   }
// }

// class _StatChip extends StatelessWidget {
//   final String label;
//   final String value;
//   final IconData icon;
//   final _RS rs;

//   const _StatChip({
//     required this.label,
//     required this.value,
//     required this.icon,
//     required this.rs,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Expanded(
//       child: Container(
//         padding: const EdgeInsets.symmetric(
//             vertical: PSpacing.md, horizontal: PSpacing.sm),
//         decoration: BoxDecoration(
//           color: PColors.card,
//           borderRadius: BorderRadius.circular(PRadius.cardSm),
//           border: Border.all(color: PColors.border),
//         ),
//         child: Column(
//           children: [
//             Icon(icon, size: 16, color: PColors.accent),
//             const SizedBox(height: PSpacing.xs),
//             Text(
//               value,
//               style: TextStyle(
//                 color: PColors.textPrimary,
//                 fontSize: rs.bodyFs - 1,
//                 fontWeight: FontWeight.w700,
//               ),
//             ),
//             const SizedBox(height: 2),
//             Text(
//               label,
//               style: TextStyle(
//                 color: PColors.textMuted,
//                 fontSize: rs.labelFs,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// // ─────────────────────────────────────────────────────────────
// // INFO SECTION + TILE
// // ─────────────────────────────────────────────────────────────

// class _InfoSection extends StatelessWidget {
//   final String title;
//   final IconData icon;
//   final List<Widget> children;

//   const _InfoSection({
//     required this.title,
//     required this.icon,
//     required this.children,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         // Section header
//         Row(
//           children: [
//             Container(
//               width: 28,
//               height: 28,
//               decoration: BoxDecoration(
//                 color: PColors.accentSoft,
//                 borderRadius: BorderRadius.circular(8),
//               ),
//               child: Icon(icon, size: 14, color: PColors.accent),
//             ),
//             const SizedBox(width: PSpacing.sm),
//             Text(
//               title,
//               style: const TextStyle(
//                 color: PColors.textPrimary,
//                 fontSize: 14,
//                 fontWeight: FontWeight.w700,
//                 letterSpacing: -0.2,
//               ),
//             ),
//           ],
//         ),
//         const SizedBox(height: PSpacing.md),
//         // Card container
//         Container(
//           decoration: BoxDecoration(
//             color: PColors.card,
//             borderRadius: BorderRadius.circular(PRadius.card),
//             border: Border.all(color: PColors.border),
//           ),
//           child: Column(
//             children: [
//               for (int i = 0; i < children.length; i++) ...[
//                 children[i],
//                 if (i < children.length - 1)
//                   const Divider(height: 1, color: PColors.divider,
//                       indent: 52, endIndent: 0),
//               ],
//             ],
//           ),
//         ),
//       ],
//     );
//   }
// }

// class _InfoTile extends StatelessWidget {
//   final IconData icon;
//   final String label;
//   final String value;
//   final _RS rs;

//   const _InfoTile({
//     required this.icon,
//     required this.label,
//     required this.value,
//     required this.rs,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(
//           horizontal: PSpacing.lg, vertical: PSpacing.md),
//       child: Row(
//         children: [
//           Container(
//             width: 32,
//             height: 32,
//             decoration: BoxDecoration(
//               color: PColors.accentSoft,
//               borderRadius: BorderRadius.circular(PRadius.icon),
//             ),
//             child: Icon(icon, size: 15, color: PColors.accent),
//           ),
//           const SizedBox(width: PSpacing.md),
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(label,
//                     style: TextStyle(
//                         color: PColors.textMuted, fontSize: rs.labelFs)),
//                 const SizedBox(height: 2),
//                 Text(value,
//                     maxLines: 1,
//                     overflow: TextOverflow.ellipsis,
//                     style: TextStyle(
//                       color: PColors.textPrimary,
//                       fontSize: rs.bodyFs,
//                       fontWeight: FontWeight.w500,
//                     )),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// // ─────────────────────────────────────────────────────────────
// // EDIT PROFILE CTA BUTTON
// // ─────────────────────────────────────────────────────────────

// class _EditProfileCTA extends StatefulWidget {
//   final VoidCallback onTap;
//   final _RS rs;
//   const _EditProfileCTA({required this.onTap, required this.rs});

//   @override
//   State<_EditProfileCTA> createState() => _EditProfileCTAState();
// }

// class _EditProfileCTAState extends State<_EditProfileCTA> {
//   bool _pressed = false;

//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTapDown: (_) => setState(() => _pressed = true),
//       onTapUp: (_) {
//         setState(() => _pressed = false);
//         widget.onTap();
//       },
//       onTapCancel: () => setState(() => _pressed = false),
//       child: AnimatedContainer(
//         duration: PDuration.fast,
//         width: double.infinity,
//         padding: const EdgeInsets.symmetric(vertical: PSpacing.lg),
//         decoration: BoxDecoration(
//           gradient: LinearGradient(
//             colors: _pressed
//                 ? [const Color(0xFF0284C7), const Color(0xFF0EA5E9)]
//                 : [const Color(0xFF0EA5E9), const Color(0xFF38BDF8)],
//           ),
//           borderRadius: BorderRadius.circular(PRadius.btn),
//           boxShadow: [
//             BoxShadow(
//               color: PColors.accent.withOpacity(_pressed ? 0.2 : 0.35),
//               blurRadius: _pressed ? 8 : 20,
//               offset: const Offset(0, 6),
//             ),
//           ],
//         ),
//         child: Row(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             const Icon(Icons.edit_outlined, color: Colors.white, size: 18),
//             const SizedBox(width: PSpacing.sm),
//             Text(
//               'Update My Profile',
//               style: TextStyle(
//                 color: Colors.white,
//                 fontSize: widget.rs.bodyFs,
//                 fontWeight: FontWeight.w700,
//                 letterSpacing: 0.2,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// // ─────────────────────────────────────────────────────────────
// // EDIT PROFILE BOTTOM SHEET
// // ─────────────────────────────────────────────────────────────

// class _EditProfileSheet extends StatefulWidget {
//   final EmployeeData employee;
//   const _EditProfileSheet({required this.employee});

//   @override
//   State<_EditProfileSheet> createState() => _EditProfileSheetState();
// }

// class _EditProfileSheetState extends State<_EditProfileSheet> {
//   late final TextEditingController _nameCtrl;
//   late final TextEditingController _roleCtrl;
//   late final TextEditingController _deptCtrl;
//   late final TextEditingController _emailCtrl;
//   late final TextEditingController _phoneCtrl;
//   late final TextEditingController _locationCtrl;
//   late EmployeeStatus _status;
//   final _formKey = GlobalKey<FormState>();
//   @override
//   void initState() {
//     super.initState();
//     final e = widget.employee;
//     _nameCtrl     = TextEditingController(text: e.fullName);
//     _roleCtrl     = TextEditingController(text: e.role);
//     _deptCtrl     = TextEditingController(text: e.department);
//     _emailCtrl    = TextEditingController(text: e.email);
//     _phoneCtrl    = TextEditingController(text: e.phone);
//     _locationCtrl = TextEditingController(text: e.location);
//     _status       = e.status;
//   }

//   @override
//   void dispose() {
//     for (final c in [_nameCtrl, _roleCtrl, _deptCtrl,
//                      _emailCtrl, _phoneCtrl, _locationCtrl]) {
//       c.dispose();
//     }
//     super.dispose();
//   }

//   Future<void> _save() async {
//     if (!_formKey.currentState!.validate()) return;
//     final vm = context.read<EmployeeProfileViewModel>();
//     final updated = widget.employee.copyWith(
//       fullName: _nameCtrl.text.trim(),
//       role: _roleCtrl.text.trim(),
//       department: _deptCtrl.text.trim(),
//       email: _emailCtrl.text.trim(),
//       phone: _phoneCtrl.text.trim(),
//       location: _locationCtrl.text.trim(),
//       status: _status,
//     );

//     final saved = await vm.updateEmployeeProfile(context, updated);
//     if (!mounted) return;
//     if (saved == null) return;
//     Navigator.pop(context, saved);
//   }

//   @override
//   Widget build(BuildContext context) {
//     final vm = Provider.of<EmployeeProfileViewModel>(context);
//     final bottom = MediaQuery.of(context).viewInsets.bottom;
//     final w = MediaQuery.of(context).size.width;
//     final rs = _RS.of(w);

//     return Container(
//       decoration: const BoxDecoration(
//         color: PColors.surface,
//         borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
//       ),
//       padding: EdgeInsets.only(bottom: bottom),
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           // Handle
//           const SizedBox(height: 12),
//           Container(
//             width: 40, height: 4,
//             decoration: BoxDecoration(
//               color: PColors.border,
//               borderRadius: BorderRadius.circular(2),
//             ),
//           ),
//           const SizedBox(height: PSpacing.lg),

//           // Sheet header
//           Padding(
//             padding: EdgeInsets.symmetric(horizontal: rs.hPad),
//             child: Row(
//               children: [
//                 Container(
//                   width: 36, height: 36,
//                   decoration: BoxDecoration(
//                     color: PColors.accentSoft,
//                     borderRadius: BorderRadius.circular(10),
//                     border: Border.all(color: PColors.accent.withOpacity(0.3)),
//                   ),
//                   child: const Icon(Icons.edit_outlined,
//                       size: 16, color: PColors.accent),
//                 ),
//                 const SizedBox(width: PSpacing.md),
//                 Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     const Text('Edit Profile',
//                         style: TextStyle(
//                           color: PColors.textPrimary,
//                           fontSize: 16,
//                           fontWeight: FontWeight.w700,
//                         )),
//                     Text('Update your personal details',
//                         style: TextStyle(
//                           color: PColors.textMuted,
//                           fontSize: rs.labelFs,
//                         )),
//                   ],
//                 ),
//                 const Spacer(),
//                 GestureDetector(
//                   onTap: () => Navigator.pop(context),
//                   child: Container(
//                     width: 32, height: 32,
//                     decoration: BoxDecoration(
//                       color: PColors.card,
//                       borderRadius: BorderRadius.circular(8),
//                       border: Border.all(color: PColors.border),
//                     ),
//                     child: const Icon(Icons.close_rounded,
//                         size: 16, color: PColors.textSecondary),
//                   ),
//                 ),
//               ],
//             ),
//           ),

//           const SizedBox(height: PSpacing.lg),
//           const Divider(height: 1, color: PColors.border),
//           const SizedBox(height: PSpacing.lg),

//           // Form — scrollable
//           Flexible(
//             child: SingleChildScrollView(
//               physics: const BouncingScrollPhysics(),
//               padding: EdgeInsets.symmetric(horizontal: rs.hPad),
//               child: Form(
//                 key: _formKey,
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     // Status selector
//                     _SheetSectionLabel(label: 'Status', rs: rs),
//                     const SizedBox(height: PSpacing.sm),
//                     _StatusSelector(
//                       current: _status,
//                       onChanged: (s) => setState(() => _status = s),
//                       rs: rs,
//                     ),
//                     const SizedBox(height: PSpacing.lg),

//                     // Fields
//                     _SheetSectionLabel(label: 'Personal', rs: rs),
//                     const SizedBox(height: PSpacing.sm),
//                     _FormField(
//                       ctrl: _nameCtrl,
//                       label: 'Full Name',
//                       icon: Icons.person_outline_rounded,
//                       validator: (v) => (v == null || v.trim().isEmpty)
//                           ? 'Name is required' : null,
//                       rs: rs,
//                     ),
//                     const SizedBox(height: PSpacing.md),
//                     _FormField(
//                       ctrl: _roleCtrl,
//                       label: 'Job Role',
//                       icon: Icons.work_outline_rounded,
//                       rs: rs,
//                     ),
//                     const SizedBox(height: PSpacing.md),
//                     _FormField(
//                       ctrl: _deptCtrl,
//                       label: 'Department',
//                       icon: Icons.business_center_outlined,
//                       rs: rs,
//                     ),
//                     const SizedBox(height: PSpacing.lg),

//                     _SheetSectionLabel(label: 'Contact', rs: rs),
//                     const SizedBox(height: PSpacing.sm),
//                     _FormField(
//                       ctrl: _emailCtrl,
//                       label: 'Email Address',
//                       icon: Icons.mail_outline_rounded,
//                       keyboardType: TextInputType.emailAddress,
//                       validator: (v) {
//                         if (v == null || v.trim().isEmpty) return 'Email required';
//                         if (!v.contains('@')) return 'Invalid email';
//                         return null;
//                       },
//                       rs: rs,
//                     ),
//                     const SizedBox(height: PSpacing.md),
//                     _FormField(
//                       ctrl: _phoneCtrl,
//                       label: 'Phone Number',
//                       icon: Icons.phone_outlined,
//                       keyboardType: TextInputType.phone,
//                       rs: rs,
//                     ),
//                     const SizedBox(height: PSpacing.md),
//                     _FormField(
//                       ctrl: _locationCtrl,
//                       label: 'Location',
//                       icon: Icons.location_on_outlined,
//                       rs: rs,
//                     ),
//                     const SizedBox(height: PSpacing.xxl),

//                     // Save button
//                     _SaveButton(saving: vm.isSaving, onTap: _save, rs: rs),
//                     const SizedBox(height: PSpacing.xl),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// // ─────────────────────────────────────────────────────────────
// // SHEET SUB-WIDGETS
// // ─────────────────────────────────────────────────────────────

// class _SheetSectionLabel extends StatelessWidget {
//   final String label;
//   final _RS rs;
//   const _SheetSectionLabel({required this.label, required this.rs});

//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       children: [
//         Container(
//           width: 3, height: 14,
//           decoration: BoxDecoration(
//             color: PColors.accent,
//             borderRadius: BorderRadius.circular(2),
//           ),
//         ),
//         const SizedBox(width: PSpacing.sm),
//         Text(
//           label.toUpperCase(),
//           style: TextStyle(
//             color: PColors.textMuted,
//             fontSize: rs.labelFs,
//             fontWeight: FontWeight.w700,
//             letterSpacing: 1.0,
//           ),
//         ),
//       ],
//     );
//   }
// }

// /// Status selector — horizontal scrollable chips
// class _StatusSelector extends StatelessWidget {
//   final EmployeeStatus current;
//   final ValueChanged<EmployeeStatus> onChanged;
//   final _RS rs;

//   const _StatusSelector({
//     required this.current,
//     required this.onChanged,
//     required this.rs,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       children: EmployeeStatus.values.map((s) {
//         final meta = statusMeta(s);
//         final isSelected = s == current;
//         return Expanded(
//           child: GestureDetector(
//             onTap: () => onChanged(s),
//             child: AnimatedContainer(
//               duration: PDuration.fast,
//               margin: EdgeInsets.only(
//                 right: s != EmployeeStatus.values.last ? PSpacing.sm : 0,
//               ),
//               padding: const EdgeInsets.symmetric(
//                   vertical: PSpacing.sm, horizontal: PSpacing.xs),
//               decoration: BoxDecoration(
//                 color: isSelected ? meta.bg : PColors.card,
//                 borderRadius: BorderRadius.circular(PRadius.cardSm),
//                 border: Border.all(
//                   color: isSelected
//                       ? meta.border.withOpacity(0.5)
//                       : PColors.border,
//                   width: isSelected ? 1.5 : 1,
//                 ),
//               ),
//               child: Column(
//                 children: [
//                   Container(
//                     width: 8, height: 8,
//                     decoration: BoxDecoration(
//                       color: meta.color,
//                       shape: BoxShape.circle,
//                       boxShadow: isSelected
//                           ? [BoxShadow(color: meta.color.withOpacity(0.6),
//                               blurRadius: 5)]
//                           : null,
//                     ),
//                   ),
//                   const SizedBox(height: 4),
//                   Text(
//                     meta.label,
//                     textAlign: TextAlign.center,
//                     style: TextStyle(
//                       color: isSelected ? meta.color : PColors.textMuted,
//                       fontSize: rs.labelFs - 0.5,
//                       fontWeight: isSelected ? FontWeight.w700 : FontWeight.w400,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         );
//       }).toList(),
//     );
//   }
// }

// /// Styled text field matching the dark SaaS theme
// class _FormField extends StatelessWidget {
//   final TextEditingController ctrl;
//   final String label;
//   final IconData icon;
//   final TextInputType? keyboardType;
//   final String? Function(String?)? validator;
//   final _RS rs;

//   const _FormField({
//     required this.ctrl,
//     required this.label,
//     required this.icon,
//     required this.rs,
//     this.keyboardType,
//     this.validator,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return TextFormField(
//       controller: ctrl,
//       keyboardType: keyboardType,
//       validator: validator,
//       style: TextStyle(
//         color: PColors.textInput,
//         fontSize: rs.bodyFs,
//         fontWeight: FontWeight.w500,
//       ),
//       decoration: InputDecoration(
//         labelText: label,
//         labelStyle: TextStyle(
//           color: PColors.inputLabel,
//           fontSize: rs.labelFs,
//         ),
//         prefixIcon: Icon(icon, size: 17, color: PColors.textMuted),
//         filled: true,
//         fillColor: PColors.inputBg,
//         contentPadding: const EdgeInsets.symmetric(
//             horizontal: PSpacing.lg, vertical: PSpacing.md),
//         enabledBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(PRadius.input),
//           borderSide: const BorderSide(color: PColors.inputBorder),
//         ),
//         focusedBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(PRadius.input),
//           borderSide: const BorderSide(color: PColors.inputFocus, width: 1.5),
//         ),
//         errorBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(PRadius.input),
//           borderSide: const BorderSide(color: PColors.error),
//         ),
//         focusedErrorBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(PRadius.input),
//           borderSide: const BorderSide(color: PColors.error, width: 1.5),
//         ),
//         errorStyle: const TextStyle(color: PColors.error, fontSize: 10),
//       ),
//     );
//   }
// }

// class _SaveButton extends StatelessWidget {
//   final bool saving;
//   final VoidCallback onTap;
//   final _RS rs;

//   const _SaveButton({
//     required this.saving,
//     required this.onTap,
//     required this.rs,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: saving ? null : onTap,
//       child: AnimatedContainer(
//         duration: PDuration.fast,
//         width: double.infinity,
//         padding: const EdgeInsets.symmetric(vertical: PSpacing.lg),
//         decoration: BoxDecoration(
//           gradient: LinearGradient(
//             colors: saving
//                 ? [const Color(0xFF1E3A4A), const Color(0xFF1E3A4A)]
//                 : [const Color(0xFF0EA5E9), const Color(0xFF38BDF8)],
//           ),
//           borderRadius: BorderRadius.circular(PRadius.btn),
//           boxShadow: [
//             if (!saving)
//               BoxShadow(
//                 color: PColors.accent.withOpacity(0.3),
//                 blurRadius: 16,
//                 offset: const Offset(0, 6),
//               ),
//           ],
//         ),
//         child: Row(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             if (saving) ...[
//               const SizedBox(
//                 width: 16, height: 16,
//                 child: CircularProgressIndicator(
//                   strokeWidth: 2,
//                   color: PColors.accent,
//                 ),
//               ),
//               const SizedBox(width: PSpacing.sm),
//               Text('Saving...',
//                   style: TextStyle(
//                     color: PColors.accent,
//                     fontSize: rs.bodyFs,
//                     fontWeight: FontWeight.w600,
//                   )),
//             ] else ...[
//               const Icon(Icons.check_rounded, color: Colors.white, size: 18),
//               const SizedBox(width: PSpacing.sm),
//               Text('Save Changes',
//                   style: TextStyle(
//                     color: Colors.white,
//                     fontSize: rs.bodyFs,
//                     fontWeight: FontWeight.w700,
//                     letterSpacing: 0.2,
//                   )),
//             ],
//           ],
//         ),
//       ),
//     );
//   }
// }

// // ─────────────────────────────────────────────────────────────
// // BACKGROUND MESH PAINTER
// // ─────────────────────────────────────────────────────────────

// class _MeshPainter extends CustomPainter {
//   @override
//   void paint(Canvas canvas, Size size) {
//     final paint = Paint()..style = PaintingStyle.fill;

//     // Top-left glow
//     paint.shader = RadialGradient(
//       colors: [
//         const Color(0xFF38BDF8).withOpacity(0.07),
//         Colors.transparent,
//       ],
//       radius: 0.6,
//     ).createShader(Rect.fromLTWH(0, 0, size.width * 0.7, size.height));
//     canvas.drawCircle(
//         Offset(size.width * 0.15, size.height * 0.2),
//         size.width * 0.5, paint);

//     // Bottom-right glow
//     paint.shader = RadialGradient(
//       colors: [
//         const Color(0xFF818CF8).withOpacity(0.06),
//         Colors.transparent,
//       ],
//       radius: 0.6,
//     ).createShader(Rect.fromLTWH(size.width * 0.4, 0, size.width * 0.6, size.height));
//     canvas.drawCircle(
//         Offset(size.width * 0.85, size.height * 0.75),
//         size.width * 0.45, paint);
//   }

//   @override
//   bool shouldRepaint(_MeshPainter old) => false;
// }
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../models/employee_profile_model.dart';
import '../viewmodels/employee_profile_viewmodel.dart';

// ─────────────────────────────────────────────────────────────────────────────
//  DESIGN TOKENS  (light-theme, matches AppColors / DC across all auth screens)
// ─────────────────────────────────────────────────────────────────────────────

abstract class PC {
  // Backgrounds
  static const Color scaffold   = Color(0xFFF4F6FA);
  static const Color card       = Color(0xFFFFFFFF);
  static const Color cardAlt    = Color(0xFFF8FAFC);

  // Brand / accent
  static const Color primary    = Color(0xFF0070F3);
  static const Color primaryLt  = Color(0xFF3B9EFF);
  static const Color primaryBg  = Color(0xFFE8F2FF);

  // Semantic
  static const Color green      = Color(0xFF10B981);
  static const Color greenBg    = Color(0xFFD1FAE5);
  static const Color amber      = Color(0xFFF59E0B);
  static const Color amberBg    = Color(0xFFFEF3C7);
  static const Color red        = Color(0xFFEF4444);
  static const Color redBg      = Color(0xFFFFE4E4);
  static const Color purple     = Color(0xFF7C3AED);
  static const Color purpleBg   = Color(0xFFEDE9FE);

  // Text
  static const Color textHigh   = Color(0xFF0F1629);
  static const Color textMid    = Color(0xFF64748B);
  static const Color textLow    = Color(0xFF94A3B8);

  // Borders
  static const Color border     = Color(0xFFE2E8F0);
  static const Color borderMd   = Color(0xFFCBD5E1);

  // Shadows
  static const Color shadow     = Color(0x10000000);
  static const Color shadowMd   = Color(0x18000000);
}

// ─────────────────────────────────────────────────────────────────────────────
//  STATUS HELPERS
// ─────────────────────────────────────────────────────────────────────────────

class _StatusMeta {
  final String label;
  final Color  color;
  final Color  bg;
  const _StatusMeta(this.label, this.color, this.bg);
}

_StatusMeta _statusMeta(EmployeeStatus s) => switch (s) {
  EmployeeStatus.active  => const _StatusMeta('Active',   PC.green,   PC.greenBg),
  EmployeeStatus.onDuty  => const _StatusMeta('On Duty',  PC.primary, PC.primaryBg),
  EmployeeStatus.onLeave => const _StatusMeta('On Leave', PC.amber,   PC.amberBg),
  EmployeeStatus.offline => const _StatusMeta('Offline',  PC.red,     PC.redBg),
};

// ─────────────────────────────────────────────────────────────────────────────
//  RESPONSIVE SCALE
// ─────────────────────────────────────────────────────────────────────────────

class _RS {
  final double avatarOuter;
  final double avatarInner;
  final double nameFs;
  final double subFs;
  final double bodyFs;
  final double labelFs;
  final double hPad;

  const _RS({
    required this.avatarOuter,
    required this.avatarInner,
    required this.nameFs,
    required this.subFs,
    required this.bodyFs,
    required this.labelFs,
    required this.hPad,
  });

  factory _RS.of(double w) {
    if (w < 350) {
      return const _RS(avatarOuter: 80, avatarInner: 74, nameFs: 18,
          subFs: 11, bodyFs: 12, labelFs: 10,   hPad: 14);
    } else if (w < 400) {
      return const _RS(avatarOuter: 90, avatarInner: 84, nameFs: 20,
          subFs: 12, bodyFs: 13, labelFs: 10.5, hPad: 16);
    } else {
      return const _RS(avatarOuter: 96, avatarInner: 90, nameFs: 22,
          subFs: 13, bodyFs: 14, labelFs: 11,   hPad: 20);
    }
  }
}

// ─────────────────────────────────────────────────────────────────────────────
//  MAIN SCREEN
// ─────────────────────────────────────────────────────────────────────────────

class EmployeeProfileScreen extends StatefulWidget {
  const EmployeeProfileScreen({super.key});

  @override
  State<EmployeeProfileScreen> createState() => _EmployeeProfileScreenState();
}

class _EmployeeProfileScreenState extends State<EmployeeProfileScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _fadeCtrl;
  late Animation<double>   _fadeAnim;

  @override
  void initState() {
    super.initState();
    _fadeCtrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 500));
    _fadeAnim = CurvedAnimation(parent: _fadeCtrl, curve: Curves.easeOut);
    _fadeCtrl.forward();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<EmployeeProfileViewModel>().fetchEmployeeProfile();
    });
  }

  @override
  void dispose() {
    _fadeCtrl.dispose();
    super.dispose();
  }

  void _openEditSheet() async {
    final vm = context.read<EmployeeProfileViewModel>();
    await showModalBottomSheet<EmployeeData>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _EditProfileSheet(employee: vm.employee),
    );
  }

  @override
  Widget build(BuildContext context) {
    final vm       = Provider.of<EmployeeProfileViewModel>(context);
    final employee = vm.employee;
    final w        = MediaQuery.of(context).size.width;
    final rs       = _RS.of(w);
    final sm       = _statusMeta(employee.status);

    Widget content;

    if (vm.isLoading) {
      content = const Center(
        child: CircularProgressIndicator(color: PC.primary, strokeWidth: 2.5),
      );
    } else if (vm.error != null) {
      content = Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 56, height: 56,
                decoration: BoxDecoration(
                  color: PC.redBg,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.error_outline_rounded,
                    color: PC.red, size: 26),
              ),
              const SizedBox(height: 14),
              Text(
                vm.error!,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color:      PC.textHigh,
                  fontWeight: FontWeight.w600,
                  fontSize:   14,
                ),
              ),
              const SizedBox(height: 20),
              _PrimaryButton(
                label:    'Retry',
                icon:     Icons.refresh_rounded,
                onTap:    () => vm.fetchEmployeeProfile(),
                isLoading: false,
              ),
            ],
          ),
        ),
      );
    } else {
      content = FadeTransition(
        opacity: _fadeAnim,
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            _ProfileSliverAppBar(
              employee: employee,
              rs:       rs,
              sm:       sm,
              onEdit:   _openEditSheet,
            ),
            SliverPadding(
              padding: EdgeInsets.symmetric(
                  horizontal: rs.hPad, vertical: 20),
              sliver: SliverList(
                delegate: SliverChildListDelegate([
                  _QuickStatsRow(rs: rs, employee: employee),
                  const SizedBox(height: 20),
                  _InfoSection(
                    title: 'Contact Information',
                    icon:  Icons.contact_phone_outlined,
                    children: [
                      _InfoTile(icon: Icons.mail_outline_rounded,
                          label: 'Email',    value: employee.email,    rs: rs),
                      _InfoTile(icon: Icons.phone_outlined,
                          label: 'Phone',    value: employee.phone,    rs: rs),
                      _InfoTile(icon: Icons.location_on_outlined,
                          label: 'Location', value: employee.location, rs: rs),
                    ],
                  ),
                  const SizedBox(height: 16),
                  _InfoSection(
                    title: 'Employment Details',
                    icon:  Icons.work_outline_rounded,
                    children: [
                      _InfoTile(icon: Icons.badge_outlined,
                          label: 'Employee ID', value: employee.employeeId,  rs: rs),
                      _InfoTile(icon: Icons.business_center_outlined,
                          label: 'Department',  value: employee.department,  rs: rs),
                      _InfoTile(icon: Icons.calendar_today_outlined,
                          label: 'Joined',      value: employee.joinDate,    rs: rs),
                    ],
                  ),
                  const SizedBox(height: 28),
                  _PrimaryButton(
                    label:     'Update My Profile',
                    icon:      Icons.edit_outlined,
                    onTap:     _openEditSheet,
                    isLoading: false,
                  ),
                  const SizedBox(height: 32),
                ]),
              ),
            ),
          ],
        ),
      );
    }

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: PC.scaffold,
        body: content,
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
//  SLIVER APP BAR
// ─────────────────────────────────────────────────────────────────────────────

class _ProfileSliverAppBar extends StatelessWidget {
  final EmployeeData  employee;
  final _RS           rs;
  final _StatusMeta   sm;
  final VoidCallback  onEdit;

  const _ProfileSliverAppBar({
    required this.employee,
    required this.rs,
    required this.sm,
    required this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      expandedHeight:  260,
      pinned:          true,
      backgroundColor: PC.card,
      elevation:       0,
      surfaceTintColor: Colors.transparent,
      leading: Padding(
        padding: const EdgeInsets.all(10),
        child: GestureDetector(
          onTap: () => Navigator.maybePop(context),
          child: Container(
            decoration: BoxDecoration(
              color:        PC.scaffold,
              borderRadius: BorderRadius.circular(10),
              border:       Border.all(color: PC.border),
            ),
            child: const Icon(Icons.arrow_back_ios_new_rounded,
                size: 15, color: PC.textMid),
          ),
        ),
      ),
      actions: [
        GestureDetector(
          onTap: onEdit,
          child: Container(
            margin:  const EdgeInsets.only(right: 14, top: 10, bottom: 10),
            padding: const EdgeInsets.symmetric(horizontal: 14),
            decoration: BoxDecoration(
              color:        PC.primaryBg,
              borderRadius: BorderRadius.circular(10),
              border:       Border.all(color: PC.primary.withOpacity(0.30)),
            ),
            child: const Row(
              children: [
                Icon(Icons.edit_outlined, size: 14, color: PC.primary),
                SizedBox(width: 5),
                Text(
                  'Edit',
                  style: TextStyle(
                    color:      PC.primary,
                    fontSize:   13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
      flexibleSpace: FlexibleSpaceBar(
        collapseMode: CollapseMode.parallax,
        background:   _HeroHeader(employee: employee, rs: rs, sm: sm),
      ),
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(1),
        child: Container(height: 1, color: PC.border),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
//  HERO HEADER
// ─────────────────────────────────────────────────────────────────────────────

class _HeroHeader extends StatelessWidget {
  final EmployeeData employee;
  final _RS          rs;
  final _StatusMeta  sm;

  const _HeroHeader({
    required this.employee,
    required this.rs,
    required this.sm,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: PC.card,
      child: Stack(
        children: [
          // Subtle background blobs
          Positioned(
            top: -40, right: -40,
            child: Container(
              width:  200, height: 200,
              decoration: BoxDecoration(
                shape:  BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    PC.primary.withOpacity(0.06),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            bottom: 0, left: -30,
            child: Container(
              width:  160, height: 160,
              decoration: BoxDecoration(
                shape:  BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    PC.primaryLt.withOpacity(0.05),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),

          // Content
          Positioned.fill(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(height: 56),

                // Avatar
                _HeroAvatar(employee: employee, rs: rs, sm: sm),
                const SizedBox(height: 14),

                // Name
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: rs.hPad),
                  child: Text(
                    employee.fullName,
                    textAlign: TextAlign.center,
                    maxLines:  1,
                    overflow:  TextOverflow.ellipsis,
                    style: TextStyle(
                      color:         PC.textHigh,
                      fontSize:      rs.nameFs,
                      fontWeight:    FontWeight.w800,
                      letterSpacing: -0.4,
                    ),
                  ),
                ),
                const SizedBox(height: 5),

                // Role · Status pill
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      employee.role,
                      style: TextStyle(
                        color:    PC.textMid,
                        fontSize: rs.subFs,
                      ),
                    ),
                    Container(
                      width:  4, height: 4,
                      margin: const EdgeInsets.symmetric(horizontal: 8),
                      decoration: const BoxDecoration(
                        color: PC.textLow, shape: BoxShape.circle),
                    ),
                    _StatusPill(sm: sm, fs: rs.subFs),
                  ],
                ),
                const SizedBox(height: 6),

                // Department
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.business_outlined,
                        size: 11, color: PC.textLow),
                    const SizedBox(width: 4),
                    Text(
                      employee.department,
                      style: TextStyle(
                          color: PC.textLow, fontSize: rs.labelFs),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
//  HERO AVATAR
// ─────────────────────────────────────────────────────────────────────────────

class _HeroAvatar extends StatelessWidget {
  final EmployeeData employee;
  final _RS          rs;
  final _StatusMeta  sm;

  const _HeroAvatar({
    required this.employee,
    required this.rs,
    required this.sm,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        // Soft halo
        Container(
          width:  rs.avatarOuter + 16,
          height: rs.avatarOuter + 16,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: PC.primary.withOpacity(0.07),
          ),
        ),

        // Gradient ring
        Container(
          width:   rs.avatarOuter,
          height:  rs.avatarOuter,
          padding: const EdgeInsets.all(3),
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            gradient: LinearGradient(
              colors: [PC.primary, PC.primaryLt, Color(0xFF10B981)],
              begin:  Alignment.topLeft,
              end:    Alignment.bottomRight,
            ),
          ),
          child: Container(
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: PC.card,
            ),
            child: ClipOval(
              child: employee.avatarUrl != null
                  ? Image.network(
                      employee.avatarUrl!,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) =>
                          _Initials(initials: employee.initials,
                              size: rs.avatarInner),
                    )
                  : _Initials(
                      initials: employee.initials,
                      size:     rs.avatarInner,
                    ),
            ),
          ),
        ),

        // Status dot
        Positioned(
          bottom: 4, right: 4,
          child: Container(
            width:  18, height: 18,
            decoration: BoxDecoration(
              color:  sm.bg,
              shape:  BoxShape.circle,
              border: Border.all(color: PC.card, width: 2.5),
            ),
            child: Center(
              child: Container(
                width:  8, height: 8,
                decoration: BoxDecoration(
                  color:  sm.color,
                  shape:  BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color:      sm.color.withOpacity(0.55),
                      blurRadius: 5,
                      spreadRadius: 1,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _Initials extends StatelessWidget {
  final String initials;
  final double size;

  const _Initials({required this.initials, required this.size});

  @override
  Widget build(BuildContext context) {
    return Container(
      width:  size,
      height: size,
      color:  PC.primaryBg,
      child: Center(
        child: Text(
          initials,
          style: TextStyle(
            color:      PC.primary,
            fontSize:   size * 0.30,
            fontWeight: FontWeight.w800,
            letterSpacing: 1,
          ),
        ),
      ),
    );
  }
}

class _StatusPill extends StatelessWidget {
  final _StatusMeta sm;
  final double      fs;
  const _StatusPill({required this.sm, required this.fs});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color:        sm.bg,
        borderRadius: BorderRadius.circular(20),
        border:       Border.all(color: sm.color.withOpacity(0.30)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width:  6, height: 6,
            decoration: BoxDecoration(
              color:  sm.color,
              shape:  BoxShape.circle,
              boxShadow: [
                BoxShadow(color: sm.color.withOpacity(0.5), blurRadius: 4),
              ],
            ),
          ),
          const SizedBox(width: 5),
          Text(
            sm.label,
            style: TextStyle(
              color:      sm.color,
              fontSize:   fs - 1,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
//  QUICK STATS ROW
// ─────────────────────────────────────────────────────────────────────────────

class _QuickStatsRow extends StatelessWidget {
  final _RS          rs;
  final EmployeeData employee;

  const _QuickStatsRow({required this.rs, required this.employee});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _StatChip(label: 'EMP ID',  value: employee.employeeId, icon: Icons.badge_outlined,          rs: rs),
        const SizedBox(width: 8),
        _StatChip(label: 'Joined',  value: employee.joinDate,   icon: Icons.calendar_today_outlined,  rs: rs),
        const SizedBox(width: 8),
        _StatChip(label: 'Visits',  value: '142',               icon: Icons.directions_walk_outlined, rs: rs),
      ],
    );
  }
}

class _StatChip extends StatelessWidget {
  final String   label, value;
  final IconData icon;
  final _RS      rs;

  const _StatChip({
    required this.label,
    required this.value,
    required this.icon,
    required this.rs,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
        decoration: BoxDecoration(
          color:        PC.card,
          borderRadius: BorderRadius.circular(12),
          border:       Border.all(color: PC.border),
          boxShadow: const [
            BoxShadow(color: PC.shadow, blurRadius: 8, offset: Offset(0, 2)),
          ],
        ),
        child: Column(
          children: [
            Container(
              width:  30, height: 30,
              decoration: BoxDecoration(
                color:        PC.primaryBg,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(icon, size: 14, color: PC.primary),
            ),
            const SizedBox(height: 6),
            FittedBox(
              child: Text(
                value,
                style: TextStyle(
                  color:      PC.textHigh,
                  fontSize:   rs.bodyFs - 1,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: TextStyle(color: PC.textLow, fontSize: rs.labelFs),
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
//  INFO SECTION + TILE
// ─────────────────────────────────────────────────────────────────────────────

class _InfoSection extends StatelessWidget {
  final String       title;
  final IconData     icon;
  final List<Widget> children;

  const _InfoSection({
    required this.title,
    required this.icon,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Header
        Row(
          children: [
            Container(
              width:  28, height: 28,
              decoration: BoxDecoration(
                color:        PC.primaryBg,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(icon, size: 14, color: PC.primary),
            ),
            const SizedBox(width: 8),
            Text(
              title,
              style: const TextStyle(
                color:      PC.textHigh,
                fontSize:   14,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),

        // Card
        Container(
          decoration: BoxDecoration(
            color:        PC.card,
            borderRadius: BorderRadius.circular(16),
            border:       Border.all(color: PC.border),
            boxShadow: const [
              BoxShadow(color: PC.shadow,   blurRadius: 10, offset: Offset(0, 3)),
              BoxShadow(color: PC.shadowMd, blurRadius: 20, offset: Offset(0, 6)),
            ],
          ),
          child: Column(
            children: [
              for (int i = 0; i < children.length; i++) ...[
                children[i],
                if (i < children.length - 1)
                  const Divider(
                    height:    1,
                    color:     PC.border,
                    indent:    56,
                    endIndent: 0,
                  ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

class _InfoTile extends StatelessWidget {
  final IconData icon;
  final String   label, value;
  final _RS      rs;

  const _InfoTile({
    required this.icon,
    required this.label,
    required this.value,
    required this.rs,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
      child: Row(
        children: [
          Container(
            width:  32, height: 32,
            decoration: BoxDecoration(
              color:        PC.primaryBg,
              borderRadius: BorderRadius.circular(9),
            ),
            child: Icon(icon, size: 15, color: PC.primary),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(color: PC.textLow, fontSize: rs.labelFs),
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color:      PC.textHigh,
                    fontSize:   rs.bodyFs,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
//  PRIMARY BUTTON (reusable)
// ─────────────────────────────────────────────────────────────────────────────

class _PrimaryButton extends StatefulWidget {
  final String   label;
  final IconData icon;
  final VoidCallback onTap;
  final bool     isLoading;

  const _PrimaryButton({
    required this.label,
    required this.icon,
    required this.onTap,
    required this.isLoading,
  });

  @override
  State<_PrimaryButton> createState() => _PrimaryButtonState();
}

class _PrimaryButtonState extends State<_PrimaryButton> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown:   (_) => setState(() => _pressed = true),
      onTapUp:     (_) { setState(() => _pressed = false); widget.onTap(); },
      onTapCancel: ()  => setState(() => _pressed = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 100),
        transform: Matrix4.identity()
            ..scale(_pressed ? 0.975 : 1.0),
        width:  double.infinity,
        height: 50,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          gradient: const LinearGradient(
            colors: [PC.primary, PC.primaryLt],
            begin:  Alignment.topLeft,
            end:    Alignment.bottomRight,
          ),
          boxShadow: [
            BoxShadow(
              color:      PC.primary.withOpacity(_pressed ? 0.18 : 0.28),
              blurRadius: _pressed ? 8 : 16,
              offset:     const Offset(0, 6),
            ),
          ],
        ),
        child: Center(
          child: widget.isLoading
              ? const SizedBox(
                  width: 20, height: 20,
                  child: CircularProgressIndicator(
                    color: Colors.white, strokeWidth: 2),
                )
              : Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(widget.icon, color: Colors.white, size: 18),
                    const SizedBox(width: 8),
                    Text(
                      widget.label,
                      style: const TextStyle(
                        color:         Colors.white,
                        fontSize:      15,
                        fontWeight:    FontWeight.w700,
                        letterSpacing: 0.3,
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
//  EDIT PROFILE BOTTOM SHEET
// ─────────────────────────────────────────────────────────────────────────────

class _EditProfileSheet extends StatefulWidget {
  final EmployeeData employee;
  const _EditProfileSheet({required this.employee});

  @override
  State<_EditProfileSheet> createState() => _EditProfileSheetState();
}

class _EditProfileSheetState extends State<_EditProfileSheet> {
  late final TextEditingController _nameCtrl;
  late final TextEditingController _roleCtrl;
  late final TextEditingController _deptCtrl;
  late final TextEditingController _emailCtrl;
  late final TextEditingController _phoneCtrl;
  late final TextEditingController _locationCtrl;
  late EmployeeStatus _status;
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    final e    = widget.employee;
    _nameCtrl     = TextEditingController(text: e.fullName);
    _roleCtrl     = TextEditingController(text: e.role);
    _deptCtrl     = TextEditingController(text: e.department);
    _emailCtrl    = TextEditingController(text: e.email);
    _phoneCtrl    = TextEditingController(text: e.phone);
    _locationCtrl = TextEditingController(text: e.location);
    _status       = e.status;
  }

  @override
  void dispose() {
    for (final c in [_nameCtrl, _roleCtrl, _deptCtrl,
                     _emailCtrl, _phoneCtrl, _locationCtrl]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    final vm      = context.read<EmployeeProfileViewModel>();
    final updated = widget.employee.copyWith(
      fullName:   _nameCtrl.text.trim(),
      role:       _roleCtrl.text.trim(),
      department: _deptCtrl.text.trim(),
      email:      _emailCtrl.text.trim(),
      phone:      _phoneCtrl.text.trim(),
      location:   _locationCtrl.text.trim(),
      status:     _status,
    );
    final saved = await vm.updateEmployeeProfile(context, updated);
    if (!mounted) return;
    if (saved == null) return;
    Navigator.pop(context, saved);
  }

  @override
  Widget build(BuildContext context) {
    final vm     = Provider.of<EmployeeProfileViewModel>(context);
    final bottom = MediaQuery.of(context).viewInsets.bottom;
    final w      = MediaQuery.of(context).size.width;
    final rs     = _RS.of(w);

    return Container(
      decoration: const BoxDecoration(
        color:        PC.card,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      padding: EdgeInsets.only(bottom: bottom),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // ── Handle ────────────────────────────────────────────
          const SizedBox(height: 12),
          Container(
            width:  40, height: 4,
            decoration: BoxDecoration(
              color:        PC.border,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: 16),

          // ── Sheet header ──────────────────────────────────────
          Padding(
            padding: EdgeInsets.symmetric(horizontal: rs.hPad),
            child: Row(
              children: [
                Container(
                  width:  36, height: 36,
                  decoration: BoxDecoration(
                    color:        PC.primaryBg,
                    borderRadius: BorderRadius.circular(10),
                    border:       Border.all(
                        color: PC.primary.withOpacity(0.25)),
                  ),
                  child: const Icon(Icons.edit_outlined,
                      size: 16, color: PC.primary),
                ),
                const SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Edit Profile',
                      style: TextStyle(
                        color:      PC.textHigh,
                        fontSize:   16,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      'Update your personal details',
                      style: TextStyle(
                          color: PC.textMid, fontSize: rs.labelFs),
                    ),
                  ],
                ),
                const Spacer(),
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Container(
                    width:  32, height: 32,
                    decoration: BoxDecoration(
                      color:        PC.scaffold,
                      borderRadius: BorderRadius.circular(8),
                      border:       Border.all(color: PC.border),
                    ),
                    child: const Icon(Icons.close_rounded,
                        size: 16, color: PC.textMid),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),
          const Divider(height: 1, color: PC.border),
          const SizedBox(height: 16),

          // ── Scrollable form ───────────────────────────────────
          Flexible(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: EdgeInsets.symmetric(horizontal: rs.hPad),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _SheetSectionLabel(label: 'Status', rs: rs),
                    const SizedBox(height: 8),
                    _StatusSelector(
                      current:   _status,
                      onChanged: (s) => setState(() => _status = s),
                      rs:        rs,
                    ),
                    const SizedBox(height: 18),

                    _SheetSectionLabel(label: 'Personal', rs: rs),
                    const SizedBox(height: 8),
                    _LightFormField(
                      ctrl:      _nameCtrl,
                      label:     'Full Name',
                      icon:      Icons.person_outline_rounded,
                      rs:        rs,
                      validator: (v) => (v == null || v.trim().isEmpty)
                          ? 'Name is required' : null,
                    ),
                    const SizedBox(height: 12),
                    _LightFormField(
                      ctrl:  _roleCtrl,
                      label: 'Job Role',
                      icon:  Icons.work_outline_rounded,
                      rs:    rs,
                    ),
                    const SizedBox(height: 12),
                    _LightFormField(
                      ctrl:  _deptCtrl,
                      label: 'Department',
                      icon:  Icons.business_center_outlined,
                      rs:    rs,
                    ),
                    const SizedBox(height: 18),

                    _SheetSectionLabel(label: 'Contact', rs: rs),
                    const SizedBox(height: 8),
                    _LightFormField(
                      ctrl:         _emailCtrl,
                      label:        'Email Address',
                      icon:         Icons.mail_outline_rounded,
                      keyboardType: TextInputType.emailAddress,
                      rs:           rs,
                      validator: (v) {
                        if (v == null || v.trim().isEmpty) return 'Email required';
                        if (!v.contains('@')) return 'Invalid email';
                        return null;
                      },
                    ),
                    const SizedBox(height: 12),
                    _LightFormField(
                      ctrl:         _phoneCtrl,
                      label:        'Phone Number',
                      icon:         Icons.phone_outlined,
                      keyboardType: TextInputType.phone,
                      rs:           rs,
                    ),
                    const SizedBox(height: 12),
                    _LightFormField(
                      ctrl:  _locationCtrl,
                      label: 'Location',
                      icon:  Icons.location_on_outlined,
                      rs:    rs,
                    ),
                    const SizedBox(height: 28),

                    // Save button
                    _SaveButton(saving: vm.isSaving, onTap: _save, rs: rs),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
//  SHEET SUB-WIDGETS
// ─────────────────────────────────────────────────────────────────────────────

class _SheetSectionLabel extends StatelessWidget {
  final String label;
  final _RS    rs;
  const _SheetSectionLabel({required this.label, required this.rs});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width:  3, height: 14,
          decoration: BoxDecoration(
            color:        PC.primary,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        const SizedBox(width: 8),
        Text(
          label.toUpperCase(),
          style: TextStyle(
            color:         PC.textLow,
            fontSize:      rs.labelFs,
            fontWeight:    FontWeight.w700,
            letterSpacing: 1.0,
          ),
        ),
      ],
    );
  }
}

class _StatusSelector extends StatelessWidget {
  final EmployeeStatus               current;
  final ValueChanged<EmployeeStatus> onChanged;
  final _RS                          rs;

  const _StatusSelector({
    required this.current,
    required this.onChanged,
    required this.rs,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: EmployeeStatus.values.map((s) {
        final meta       = _statusMeta(s);
        final isSelected = s == current;
        final isLast     = s == EmployeeStatus.values.last;

        return Expanded(
          child: GestureDetector(
            onTap: () => onChanged(s),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 160),
              margin: EdgeInsets.only(right: isLast ? 0 : 8),
              padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 4),
              decoration: BoxDecoration(
                color:        isSelected ? meta.bg : PC.scaffold,
                borderRadius: BorderRadius.circular(10),
                border:       Border.all(
                  color: isSelected
                      ? meta.color.withOpacity(0.40)
                      : PC.border,
                  width: isSelected ? 1.5 : 1.0,
                ),
              ),
              child: Column(
                children: [
                  Container(
                    width: 8, height: 8,
                    decoration: BoxDecoration(
                      color:  meta.color,
                      shape:  BoxShape.circle,
                      boxShadow: isSelected
                          ? [BoxShadow(
                              color:      meta.color.withOpacity(0.5),
                              blurRadius: 5)]
                          : null,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    meta.label,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color:      isSelected ? meta.color : PC.textLow,
                      fontSize:   rs.labelFs - 0.5,
                      fontWeight: isSelected
                          ? FontWeight.w700
                          : FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}

/// Light-theme styled form field matching login/signup input style
class _LightFormField extends StatefulWidget {
  final TextEditingController      ctrl;
  final String                     label;
  final IconData                   icon;
  final TextInputType?             keyboardType;
  final String? Function(String?)? validator;
  final _RS                        rs;

  const _LightFormField({
    required this.ctrl,
    required this.label,
    required this.icon,
    required this.rs,
    this.keyboardType,
    this.validator,
  });

  @override
  State<_LightFormField> createState() => _LightFormFieldState();
}

class _LightFormFieldState extends State<_LightFormField> {
  bool _focused = false;

  @override
  Widget build(BuildContext context) {
    return Focus(
      onFocusChange: (f) => setState(() => _focused = f),
      child: TextFormField(
        controller:   widget.ctrl,
        keyboardType: widget.keyboardType,
        validator:    widget.validator,
        style: TextStyle(
          color:      PC.textHigh,
          fontSize:   widget.rs.bodyFs,
          fontWeight: FontWeight.w500,
        ),
        decoration: InputDecoration(
          labelText:  widget.label,
          labelStyle: TextStyle(
            color:    _focused ? PC.primary : PC.textLow,
            fontSize: widget.rs.labelFs,
          ),
          prefixIcon: Padding(
            padding: const EdgeInsets.only(left: 12, right: 10),
            child: Icon(
              widget.icon,
              size:  17,
              color: _focused ? PC.primary : PC.textLow,
            ),
          ),
          prefixIconConstraints: const BoxConstraints(
              minWidth: 44, minHeight: 0),
          filled:      true,
          fillColor:   PC.card,
          contentPadding: const EdgeInsets.symmetric(
              horizontal: 14, vertical: 13),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide:   const BorderSide(color: PC.border),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide:   const BorderSide(color: PC.primary, width: 1.5),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide:   const BorderSide(color: PC.red),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide:   const BorderSide(color: PC.red, width: 1.5),
          ),
          errorStyle: const TextStyle(color: PC.red, fontSize: 10),
        ),
      ),
    );
  }
}

class _SaveButton extends StatelessWidget {
  final bool         saving;
  final VoidCallback onTap;
  final _RS          rs;

  const _SaveButton({
    required this.saving,
    required this.onTap,
    required this.rs,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: saving ? null : onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 100),
        width:  double.infinity,
        height: 50,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          gradient: saving
              ? null
              : const LinearGradient(
                  colors: [PC.primary, PC.primaryLt],
                  begin:  Alignment.topLeft,
                  end:    Alignment.bottomRight,
                ),
          color: saving ? PC.border : null,
          boxShadow: saving ? [] : [
            BoxShadow(
              color:      PC.primary.withOpacity(0.28),
              blurRadius: 16,
              offset:     const Offset(0, 6),
            ),
          ],
        ),
        child: Center(
          child: saving
              ? Row(
                  mainAxisSize: MainAxisSize.min,
                  children: const [
                    SizedBox(
                      width:  18, height: 18,
                      child: CircularProgressIndicator(
                          strokeWidth: 2, color: PC.primary),
                    ),
                    SizedBox(width: 8),
                    Text('Saving...',
                        style: TextStyle(
                          color:      PC.primary,
                          fontSize:   14,
                          fontWeight: FontWeight.w600,
                        )),
                  ],
                )
              : Row(
                  mainAxisSize: MainAxisSize.min,
                  children: const [
                    Icon(Icons.check_rounded, color: Colors.white, size: 18),
                    SizedBox(width: 8),
                    Text(
                      'Save Changes',
                      style: TextStyle(
                        color:         Colors.white,
                        fontSize:      15,
                        fontWeight:    FontWeight.w700,
                        letterSpacing: 0.3,
                      ),
                    ),
                  ],
                ),
        ),
      ),
    );
  }
}