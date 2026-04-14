

// import 'dart:ui';
// import 'package:flutter/gestures.dart';
// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:saas/views/reset_password_screen.dart';
// import 'package:saas/views/signup_screen.dart';
// import '../../viewmodels/auth_viewmodel.dart';
// import '../../models/auth_model.dart';

// // ── APP COLORS ──────────────────────────────────────────────────────────────────
// // Central color palette — swap any token here to retheme the entire screen.
// abstract class AppColors {
//   // Backgrounds
//   static const Color scaffoldBg   = Color(0xFFF4F6FA);  // off-white canvas
//   static const Color cardBg       = Color(0xFFFFFFFF);  // pure-white card

//   // Brand / accent  (sky-blue family)
//   static const Color primary      = Color(0xFF0070F3);  // main CTA blue
//   static const Color primaryLight = Color(0xFF3B9EFF);  // gradient end
//   static const Color primaryGlow  = Color(0xFFD0E8FF);  // soft focus ring

//   // Text
//   static const Color textPrimary   = Color(0xFF0F1629);  // headings
//   static const Color textSecondary = Color(0xFF64748B);  // body / placeholders
//   static const Color textMuted     = Color(0xFF94A3B8);  // hint text

//   // Borders / dividers
//   static const Color borderDefault = Color(0xFFE2E8F0);
//   static const Color borderFocus   = Color(0xFF0070F3);

//   // Semantic
//   static const Color error         = Color(0xFFEF4444);
//   static const Color success       = Color(0xFF22C55E);

//   // Shadows
//   static const Color shadowSoft    = Color(0x14000000); // 8 % black
//   static const Color shadowMedium  = Color(0x1F000000); // 12 % black
// }

// // ── LOGIN SCREEN ────────────────────────────────────────────────────────────────
// class LoginScreen extends StatefulWidget {
//   const LoginScreen({super.key});

//   @override
//   State<LoginScreen> createState() => _LoginScreenState();
// }

// class _LoginScreenState extends State<LoginScreen> {
//   final emailController    = TextEditingController();
//   final passwordController = TextEditingController();

//   String selectedRole  = "Select Role";
//   bool isDropdownOpen  = false;

//   final List<String> roles = ["Manager", "Employee", "Tanent", "superadmin"];

//   @override
//   Widget build(BuildContext context) {
//     final viewModel = Provider.of<AuthViewModel>(context);

//     return Scaffold(
//       backgroundColor: AppColors.scaffoldBg,
//       body: Stack(
//         fit: StackFit.expand,
//         children: [
//           // ── SUBTLE BACKGROUND PATTERN ─────────────────────────────
//           _BackgroundDecoration(),

//           // ── SCROLLABLE CARD ───────────────────────────────────────
//           Center(
//             child: SingleChildScrollView(
//               padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 48),
//               child: Container(
//                 constraints: const BoxConstraints(maxWidth: 440),
//                 decoration: BoxDecoration(
//                   color: AppColors.cardBg,
//                   borderRadius: BorderRadius.circular(20),
//                   border: Border.all(
//                     color: AppColors.borderDefault,
//                     width: 1.0,
//                   ),
//                   boxShadow: const [
//                     BoxShadow(
//                       color: AppColors.shadowSoft,
//                       blurRadius: 24,
//                       offset: Offset(0, 8),
//                     ),
//                     BoxShadow(
//                       color: AppColors.shadowMedium,
//                       blurRadius: 48,
//                       offset: Offset(0, 24),
//                     ),
//                   ],
//                 ),
//                 child: Padding(
//                   padding: const EdgeInsets.fromLTRB(36, 44, 36, 40),
//                   child: Column(
//                     mainAxisSize: MainAxisSize.min,
//                     children: [
//                       // ── LOGO ────────────────────────────────────
//                       _LogoBadge(),
//                       const SizedBox(height: 12),

//                       // ── BRAND NAME ───────────────────────────────
//                       RichText(
//                         text: const TextSpan(
//                           children: [
//                             TextSpan(
//                               text: 'Track',
//                               style: TextStyle(
//                                 fontSize: 22,
//                                 fontWeight: FontWeight.w300,
//                                 color: AppColors.textPrimary,
//                                 letterSpacing: 0.5,
//                               ),
//                             ),
//                             TextSpan(
//                               text: 'Force',
//                               style: TextStyle(
//                                 fontSize: 22,
//                                 fontWeight: FontWeight.w800,
//                                 color: AppColors.primary,
//                                 letterSpacing: 0.5,
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                       const SizedBox(height: 6),

//                       // ── SUBTITLE ─────────────────────────────────
//                       const Text(
//                         'Sign in to your workspace',
//                         style: TextStyle(
//                           color: AppColors.textSecondary,
//                           fontSize: 13.5,
//                           fontWeight: FontWeight.w400,
//                           letterSpacing: 0.1,
//                         ),
//                       ),
//                       const SizedBox(height: 32),

//                       // ── DIVIDER ──────────────────────────────────
//                       _SectionDivider(label: 'ACCOUNT LOGIN'),
//                       const SizedBox(height: 24),

//                       // ── ROLE DROPDOWN ────────────────────────────
//                       _FieldLabel(text: "Role"),
//                       const SizedBox(height: 6),
//                       _RoleDropdown(
//                         selectedRole:  selectedRole,
//                         isOpen:        isDropdownOpen,
//                         roles:         roles,
//                         onToggle:      () => setState(() => isDropdownOpen = !isDropdownOpen),
//                         onSelect:      (r) => setState(() {
//                           selectedRole   = r;
//                           isDropdownOpen = false;
//                         }),
//                       ),
//                       const SizedBox(height: 18),

//                       // ── EMAIL ────────────────────────────────────
//                       _FieldLabel(text: "Email Address"),
//                       const SizedBox(height: 6),
//                       _LightGlowField(
//                         controller: emailController,
//                         hint:       "you@company.com",
//                         prefixIcon: Icons.mail_outline_rounded,
//                       ),
//                       const SizedBox(height: 18),

//                       // ── PASSWORD ─────────────────────────────────
//                       _FieldLabel(text: "Password"),
//                       const SizedBox(height: 6),
//                       _LightGlowField(
//                         controller: passwordController,
//                         hint:       "••••••••••",
//                         obscure:    true,
//                         prefixIcon: Icons.lock_outline_rounded,
//                       ),
//                       const SizedBox(height: 10),

//                       // ── FORGOT PASSWORD ──────────────────────────
//                       Align(
//                         alignment: Alignment.centerRight,
//                         child: TextButton(
//                           style: TextButton.styleFrom(
//                             padding: EdgeInsets.zero,
//                             minimumSize: Size.zero,
//                             tapTargetSize: MaterialTapTargetSize.shrinkWrap,
//                           ),
//                           onPressed: () {
//                             if (emailController.text.isEmpty) {
//                               ScaffoldMessenger.of(context).showSnackBar(
//                                 SnackBar(
//                                   content: const Text("Enter your email first"),
//                                   backgroundColor: AppColors.error,
//                                   behavior: SnackBarBehavior.floating,
//                                   shape: RoundedRectangleBorder(
//                                     borderRadius: BorderRadius.circular(8),
//                                   ),
//                                 ),
//                               );
//                               return;
//                             }
//                             Navigator.push(
//                               context,
//                               MaterialPageRoute(
//                                 builder: (_) => ResetPasswordScreen(
//                                   email: emailController.text,
//                                 ),
//                               ),
//                             );
//                           },
//                           child: const Text(
//                             "Forgot password?",
//                             style: TextStyle(
//                               color: AppColors.primary,
//                               fontSize: 13,
//                               fontWeight: FontWeight.w500,
//                             ),
//                           ),
//                         ),
//                       ),
//                       const SizedBox(height: 26),

//                       // ── LOGIN BUTTON ─────────────────────────────
//                       _LoginButton(
//                         isLoading: viewModel.isLoading,
//                         onTap: () {
//                           final model = LoginModel(
//                             email:    emailController.text,
//                             password: passwordController.text,
//                           );
//                           viewModel.login(context, model);
//                         },
//                       ),
//                       const SizedBox(height: 22),

//                       // ── SIGN UP ──────────────────────────────────
//                       Text.rich(
//                         TextSpan(
//                           text: "Don't have an account? ",
//                           style: const TextStyle(
//                             color: AppColors.textSecondary,
//                             fontSize: 13,
//                           ),
//                           children: [
//                             TextSpan(
//                               text: "Sign up",
//                               style: const TextStyle(
//                                 color: AppColors.primary,
//                                 fontWeight: FontWeight.w600,
//                                 fontSize: 13,
//                               ),
//                               recognizer: TapGestureRecognizer()
//                                 ..onTap = () {
//                                   Navigator.push(
//                                     context,
//                                     MaterialPageRoute(
//                                       builder: (_) => const SignUpScreen(),
//                                     ),
//                                   );
//                                 },
//                             ),
//                           ],
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// // ── BACKGROUND DECORATION ───────────────────────────────────────────────────────
// // Adds a very subtle blue blob top-right and grid lines for depth.
// class _BackgroundDecoration extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Stack(
//       children: [
//         // top-right soft blob
//         Positioned(
//           top: -80,
//           right: -80,
//           child: Container(
//             width: 320,
//             height: 320,
//             decoration: BoxDecoration(
//               shape: BoxShape.circle,
//               gradient: RadialGradient(
//                 colors: [
//                   AppColors.primary.withOpacity(0.07),
//                   Colors.transparent,
//                 ],
//               ),
//             ),
//           ),
//         ),
//         // bottom-left soft blob
//         Positioned(
//           bottom: -60,
//           left: -60,
//           child: Container(
//             width: 260,
//             height: 260,
//             decoration: BoxDecoration(
//               shape: BoxShape.circle,
//               gradient: RadialGradient(
//                 colors: [
//                   AppColors.primaryLight.withOpacity(0.06),
//                   Colors.transparent,
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ],
//     );
//   }
// }

// // ── LOGO BADGE ──────────────────────────────────────────────────────────────────
// class _LogoBadge extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: 68,
//       height: 68,
//       decoration: BoxDecoration(
//         color: AppColors.primaryGlow,
//         borderRadius: BorderRadius.circular(18),
//         border: Border.all(color: AppColors.primary.withOpacity(0.15)),
//       ),
//       child: ClipRRect(
//         borderRadius: BorderRadius.circular(18),
//         child: Padding(
//           padding: const EdgeInsets.all(10),
//           child: Image.asset(
//             "assets/images/tflogo.png",
//             fit: BoxFit.contain,
//           ),
//         ),
//       ),
//     );
//   }
// }

// // ── SECTION DIVIDER ─────────────────────────────────────────────────────────────
// class _SectionDivider extends StatelessWidget {
//   final String label;
//   const _SectionDivider({required this.label});

//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       children: [
//         Expanded(
//           child: Divider(color: AppColors.borderDefault, thickness: 1),
//         ),
//         Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 12),
//           child: Text(
//             label,
//             style: const TextStyle(
//               color: AppColors.textMuted,
//               fontSize: 10.5,
//               letterSpacing: 1.6,
//               fontWeight: FontWeight.w600,
//             ),
//           ),
//         ),
//         Expanded(
//           child: Divider(color: AppColors.borderDefault, thickness: 1),
//         ),
//       ],
//     );
//   }
// }

// // ── FIELD LABEL ─────────────────────────────────────────────────────────────────
// class _FieldLabel extends StatelessWidget {
//   final String text;
//   const _FieldLabel({required this.text});

//   @override
//   Widget build(BuildContext context) {
//     return Align(
//       alignment: Alignment.centerLeft,
//       child: Text(
//         text,
//         style: const TextStyle(
//           color: AppColors.textPrimary,
//           fontSize: 13,
//           fontWeight: FontWeight.w500,
//           letterSpacing: 0.2,
//         ),
//       ),
//     );
//   }
// }


// class _RoleDropdown extends StatelessWidget {
//   final String       selectedRole;
//   final bool         isOpen;
//   final List<String> roles;
//   final VoidCallback onToggle;
//   final ValueChanged<String> onSelect;

//   const _RoleDropdown({
//     required this.selectedRole,
//     required this.isOpen,
//     required this.roles,
//     required this.onToggle,
//     required this.onSelect,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final bool isPlaceholder = selectedRole == "Select Role";

//     return Column(
//       children: [
//         // ── trigger ──
//         GestureDetector(
//           onTap: onToggle,
//           child: AnimatedContainer(
//             duration: const Duration(milliseconds: 180),
//             padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
//             decoration: BoxDecoration(
//               color: AppColors.cardBg,
//               borderRadius: BorderRadius.circular(10),
//               border: Border.all(
//                 color: isOpen ? AppColors.borderFocus : AppColors.borderDefault,
//                 width: isOpen ? 1.5 : 1.0,
//               ),
//               boxShadow: isOpen
//                   ? [
//                       BoxShadow(
//                         color: AppColors.primary.withOpacity(0.10),
//                         blurRadius: 0,
//                         spreadRadius: 3,
//                       ),
//                     ]
//                   : [
//                       const BoxShadow(
//                         color: AppColors.shadowSoft,
//                         blurRadius: 4,
//                         offset: Offset(0, 1),
//                       ),
//                     ],
//             ),
//             child: Row(
//               children: [
//                 // leading icon
//                 Icon(
//                   Icons.badge_outlined,
//                   size: 18,
//                   color: isPlaceholder ? AppColors.textMuted : AppColors.primary,
//                 ),
//                 const SizedBox(width: 10),
//                 Expanded(
//                   child: Text(
//                     selectedRole,
//                     style: TextStyle(
//                       color: isPlaceholder
//                           ? AppColors.textMuted
//                           : AppColors.textPrimary,
//                       fontSize: 15,
//                       fontWeight: isPlaceholder
//                           ? FontWeight.w400
//                           : FontWeight.w500,
//                     ),
//                   ),
//                 ),
//                 AnimatedRotation(
//                   turns:    isOpen ? 0.5 : 0,
//                   duration: const Duration(milliseconds: 180),
//                   child: const Icon(
//                     Icons.keyboard_arrow_down_rounded,
//                     color: AppColors.textSecondary,
//                     size: 20,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),

//         // ── options list ──
//         AnimatedCrossFade(
//           duration: const Duration(milliseconds: 180),
//           crossFadeState: isOpen
//               ? CrossFadeState.showFirst
//               : CrossFadeState.showSecond,
//           firstChild: Container(
//             margin: const EdgeInsets.only(top: 4),
//             decoration: BoxDecoration(
//               color: AppColors.cardBg,
//               borderRadius: BorderRadius.circular(10),
//               border: Border.all(color: AppColors.borderDefault),
//               boxShadow: const [
//                 BoxShadow(
//                   color: AppColors.shadowMedium,
//                   blurRadius: 16,
//                   offset: Offset(0, 6),
//                 ),
//               ],
//             ),
//             child: Column(
//               children: roles.asMap().entries.map((e) {
//                 final idx      = e.key;
//                 final role     = e.value;
//                 final isActive = role == selectedRole;
//                 final isLast   = idx == roles.length - 1;

//                 return InkWell(
//                   onTap: () => onSelect(role),
//                   borderRadius: BorderRadius.vertical(
//                     top:    idx == 0 ? const Radius.circular(10) : Radius.zero,
//                     bottom: isLast ? const Radius.circular(10) : Radius.zero,
//                   ),
//                   child: Container(
//                     width: double.infinity,
//                     padding: const EdgeInsets.symmetric(
//                       horizontal: 14,
//                       vertical: 13,
//                     ),
//                     decoration: BoxDecoration(
//                       color: isActive
//                           ? AppColors.primaryGlow.withOpacity(0.5)
//                           : Colors.transparent,
//                       border: isLast
//                           ? null
//                           : const Border(
//                               bottom: BorderSide(
//                                 color: AppColors.borderDefault,
//                                 width: 0.8,
//                               ),
//                             ),
//                     ),
//                     child: Row(
//                       children: [
//                         Icon(
//                           isActive
//                               ? Icons.check_circle_rounded
//                               : Icons.circle_outlined,
//                           size: 16,
//                           color: isActive
//                               ? AppColors.primary
//                               : AppColors.textMuted,
//                         ),
//                         const SizedBox(width: 10),
//                         Text(
//                           role,
//                           style: TextStyle(
//                             color: isActive
//                                 ? AppColors.primary
//                                 : AppColors.textPrimary,
//                             fontSize: 14.5,
//                             fontWeight: isActive
//                                 ? FontWeight.w600
//                                 : FontWeight.w400,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 );
//               }).toList(),
//             ),
//           ),
//           secondChild: const SizedBox.shrink(),
//         ),
//       ],
//     );
//   }
// }

// // ── LIGHT GLOW FIELD ─────────────────────────────────────────────────────────────
// class _LightGlowField extends StatefulWidget {
//   final TextEditingController controller;
//   final String hint;
//   final bool   obscure;
//   final IconData prefixIcon;

//   const _LightGlowField({
//     required this.controller,
//     required this.hint,
//     this.obscure    = false,
//     required this.prefixIcon,
//   });

//   @override
//   State<_LightGlowField> createState() => _LightGlowFieldState();
// }

// class _LightGlowFieldState extends State<_LightGlowField> {
//   bool _focused  = false;
//   bool _showText = false;

//   @override
//   Widget build(BuildContext context) {
//     return Focus(
//       onFocusChange: (f) => setState(() => _focused = f),
//       child: AnimatedContainer(
//         duration: const Duration(milliseconds: 180),
//         decoration: BoxDecoration(
//           color:        AppColors.cardBg,
//           borderRadius: BorderRadius.circular(10),
//           border: Border.all(
//             color: _focused ? AppColors.borderFocus : AppColors.borderDefault,
//             width: _focused ? 1.5 : 1.0,
//           ),
//           boxShadow: _focused
//               ? [
//                   BoxShadow(
//                     color:       AppColors.primary.withOpacity(0.10),
//                     blurRadius:  0,
//                     spreadRadius: 3,
//                   ),
//                   const BoxShadow(
//                     color:      AppColors.shadowSoft,
//                     blurRadius: 4,
//                     offset:     Offset(0, 1),
//                   ),
//                 ]
//               : [
//                   const BoxShadow(
//                     color:      AppColors.shadowSoft,
//                     blurRadius: 4,
//                     offset:     Offset(0, 1),
//                   ),
//                 ],
//         ),
//         child: TextField(
//           controller:  widget.controller,
//           obscureText: widget.obscure && !_showText,
//           style: const TextStyle(
//             color:      AppColors.textPrimary,
//             fontSize:   15,
//             fontWeight: FontWeight.w400,
//           ),
//           decoration: InputDecoration(
//             hintText: widget.hint,
//             hintStyle: const TextStyle(
//               color:    AppColors.textMuted,
//               fontSize: 15,
//             ),
//             border:         InputBorder.none,
//             contentPadding: const EdgeInsets.symmetric(
//               horizontal: 14,
//               vertical:   15,
//             ),
//             prefixIcon: Padding(
//               padding: const EdgeInsets.only(left: 14, right: 10),
//               child: Icon(
//                 widget.prefixIcon,
//                 size:  18,
//                 color: _focused ? AppColors.primary : AppColors.textMuted,
//               ),
//             ),
//             prefixIconConstraints: const BoxConstraints(
//               minWidth:  44,
//               minHeight: 0,
//             ),
//             suffixIcon: widget.obscure
//                 ? IconButton(
//                     icon: Icon(
//                       _showText
//                           ? Icons.visibility_off_outlined
//                           : Icons.visibility_outlined,
//                       color: AppColors.textSecondary,
//                       size:  18,
//                     ),
//                     onPressed: () =>
//                         setState(() => _showText = !_showText),
//                   )
//                 : null,
//           ),
//         ),
//       ),
//     );
//   }
// }

// // ── LOGIN BUTTON ─────────────────────────────────────────────────────────────────
// class _LoginButton extends StatefulWidget {
//   final bool         isLoading;
//   final VoidCallback onTap;

//   const _LoginButton({required this.isLoading, required this.onTap});

//   @override
//   State<_LoginButton> createState() => _LoginButtonState();
// }

// class _LoginButtonState extends State<_LoginButton>
//     with SingleTickerProviderStateMixin {
//   late final AnimationController _ctrl = AnimationController(
//     vsync:    this,
//     duration: const Duration(milliseconds: 100),
//   );
//   late final Animation<double> _scale =
//       Tween(begin: 1.0, end: 0.975)
//           .animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOut));

//   @override
//   void dispose() {
//     _ctrl.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTapDown:  (_) => _ctrl.forward(),
//       onTapUp:    (_) { _ctrl.reverse(); widget.onTap(); },
//       onTapCancel: () => _ctrl.reverse(),
//       child: ScaleTransition(
//         scale: _scale,
//         child: Container(
//           width:  double.infinity,
//           height: 50,
//           decoration: BoxDecoration(
//             borderRadius: BorderRadius.circular(10),
//             gradient: const LinearGradient(
//               colors: [AppColors.primary, AppColors.primaryLight],
//               begin:  Alignment.topLeft,
//               end:    Alignment.bottomRight,
//             ),
//             boxShadow: [
//               BoxShadow(
//                 color:      AppColors.primary.withOpacity(0.28),
//                 blurRadius: 16,
//                 offset:     const Offset(0, 6),
//               ),
//             ],
//           ),
//           alignment: Alignment.center,
//           child: widget.isLoading
//               ? const SizedBox(
//                   width:  20,
//                   height: 20,
//                   child: CircularProgressIndicator(
//                     color:       Colors.white,
//                     strokeWidth: 2.0,
//                   ),
//                 )
//               : Row(
//                   mainAxisSize: MainAxisSize.min,
//                   children: const [
//                     Text(
//                       'Sign In',
//                       style: TextStyle(
//                         color:       Colors.white,
//                         fontSize:    15,
//                         fontWeight:  FontWeight.w700,
//                         letterSpacing: 0.6,
//                       ),
//                     ),
//                     SizedBox(width: 8),
//                     Icon(
//                       Icons.arrow_forward_rounded,
//                       color: Colors.white,
//                       size:  18,
//                     ),
//                   ],
//                 ),
//         ),
//       ),
//     );
//   }
// }
import 'dart:ui';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:saas/views/reset_password_screen.dart';
import 'package:saas/views/signup_screen.dart';
import '../../viewmodels/auth_viewmodel.dart';
import '../../models/auth_model.dart';

// ── APP COLORS ──────────────────────────────────────────────────────────────────
// Central color palette — swap any token here to retheme the entire screen.
abstract class AppColors {
  // Backgrounds
  static const Color scaffoldBg   = Color(0xFFF4F6FA);  // off-white canvas
  static const Color cardBg       = Color(0xFFFFFFFF);  // pure-white card

  // Brand / accent  (sky-blue family)
  static const Color primary      = Color(0xFF0070F3);  // main CTA blue
  static const Color primaryLight = Color(0xFF3B9EFF);  // gradient end
  static const Color primaryGlow  = Color(0xFFD0E8FF);  // soft focus ring

  // Text
  static const Color textPrimary   = Color(0xFF0F1629);  // headings
  static const Color textSecondary = Color(0xFF64748B);  // body / placeholders
  static const Color textMuted     = Color(0xFF94A3B8);  // hint text

  // Borders / dividers
  static const Color borderDefault = Color(0xFFE2E8F0);
  static const Color borderFocus   = Color(0xFF0070F3);

  // Semantic
  static const Color error         = Color(0xFFEF4444);
  static const Color success       = Color(0xFF22C55E);

  // Shadows
  static const Color shadowSoft    = Color(0x14000000); // 8 % black
  static const Color shadowMedium  = Color(0x1F000000); // 12 % black
}

// ── LOGIN SCREEN ────────────────────────────────────────────────────────────────
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final emailController    = TextEditingController();
  final passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final viewModel = Provider.of<AuthViewModel>(context);

    return Scaffold(
      backgroundColor: AppColors.scaffoldBg,
      body: Stack(
        fit: StackFit.expand,
        children: [
          // ── SUBTLE BACKGROUND PATTERN ─────────────────────────────
          _BackgroundDecoration(),

          // ── SCROLLABLE CARD ───────────────────────────────────────
          Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 48),
              child: Container(
                constraints: const BoxConstraints(maxWidth: 440),
                decoration: BoxDecoration(
                  color: AppColors.cardBg,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: AppColors.borderDefault,
                    width: 1.0,
                  ),
                  boxShadow: const [
                    BoxShadow(
                      color: AppColors.shadowSoft,
                      blurRadius: 24,
                      offset: Offset(0, 8),
                    ),
                    BoxShadow(
                      color: AppColors.shadowMedium,
                      blurRadius: 48,
                      offset: Offset(0, 24),
                    ),
                  ],
                ),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(36, 44, 36, 40),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // ── LOGO ────────────────────────────────────
                      _LogoBadge(),
                      const SizedBox(height: 12),

                      // ── BRAND NAME ───────────────────────────────
                      RichText(
                        text: const TextSpan(
                          children: [
                            TextSpan(
                              text: 'Track',
                              style: TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.w300,
                                color: AppColors.textPrimary,
                                letterSpacing: 0.5,
                              ),
                            ),
                            TextSpan(
                              text: 'Force',
                              style: TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.w800,
                                color: AppColors.primary,
                                letterSpacing: 0.5,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 6),

                      // ── SUBTITLE ─────────────────────────────────
                      const Text(
                        'Sign in to your workspace',
                        style: TextStyle(
                          color: AppColors.textSecondary,
                          fontSize: 13.5,
                          fontWeight: FontWeight.w400,
                          letterSpacing: 0.1,
                        ),
                      ),
                      const SizedBox(height: 32),

                      // ── DIVIDER ──────────────────────────────────
                      _SectionDivider(label: 'ACCOUNT LOGIN'),
                      const SizedBox(height: 24),

                      // ── ROLE DROPDOWN ────────────────────────────

                      // ── EMAIL ────────────────────────────────────
                      _FieldLabel(text: "Email Address"),
                      const SizedBox(height: 6),
                      _LightGlowField(
                        controller: emailController,
                        hint:       "you@company.com",
                        prefixIcon: Icons.mail_outline_rounded,
                      ),
                      const SizedBox(height: 18),

                      // ── PASSWORD ─────────────────────────────────
                      _FieldLabel(text: "Password"),
                      const SizedBox(height: 6),
                      _LightGlowField(
                        controller: passwordController,
                        hint:       "••••••••••",
                        obscure:    true,
                        prefixIcon: Icons.lock_outline_rounded,
                      ),
                      const SizedBox(height: 10),

                      // ── FORGOT PASSWORD ──────────────────────────
                      Align(
                        alignment: Alignment.centerRight,
                        child: TextButton(
                          style: TextButton.styleFrom(
                            padding: EdgeInsets.zero,
                            minimumSize: Size.zero,
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          ),
                          onPressed: () {
                            if (emailController.text.isEmpty) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: const Text("Enter your email first"),
                                  backgroundColor: AppColors.error,
                                  behavior: SnackBarBehavior.floating,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                ),
                              );
                              return;
                            }
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => ResetPasswordScreen(
                                  email: emailController.text,
                                ),
                              ),
                            );
                          },
                          child: const Text(
                            "Forgot password?",
                            style: TextStyle(
                              color: AppColors.primary,
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 26),

                      // ── LOGIN BUTTON ─────────────────────────────
                      _LoginButton(
                        isLoading: viewModel.isLoading,
                        onTap: () {
                          if (selectedRole == "Select Role") {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: const Text("Please select your role"),
                                backgroundColor: AppColors.error,
                                behavior: SnackBarBehavior.floating,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                            );
                            return;
                          }
                          final model = LoginModel(
                            email:    emailController.text,
                            password: passwordController.text,
                          );
                          viewModel.login(context, model, role: selectedRole);
                        },
                      ),
                      const SizedBox(height: 22),

                      // ── SIGN UP ──────────────────────────────────
                      Text.rich(
                        TextSpan(
                          text: "Don't have an account? ",
                          style: const TextStyle(
                            color: AppColors.textSecondary,
                            fontSize: 13,
                          ),
                          children: [
                            TextSpan(
                              text: "Sign up",
                              style: const TextStyle(
                                color: AppColors.primary,
                                fontWeight: FontWeight.w600,
                                fontSize: 13,
                              ),
                              recognizer: TapGestureRecognizer()
                                ..onTap = () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) => const SignUpScreen(),
                                    ),
                                  );
                                },
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ── BACKGROUND DECORATION ───────────────────────────────────────────────────────
// Adds a very subtle blue blob top-right and grid lines for depth.
class _BackgroundDecoration extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // top-right soft blob
        Positioned(
          top: -80,
          right: -80,
          child: Container(
            width: 320,
            height: 320,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [
                  AppColors.primary.withOpacity(0.07),
                  Colors.transparent,
                ],
              ),
            ),
          ),
        ),
        // bottom-left soft blob
        Positioned(
          bottom: -60,
          left: -60,
          child: Container(
            width: 260,
            height: 260,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [
                  AppColors.primaryLight.withOpacity(0.06),
                  Colors.transparent,
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

// ── LOGO BADGE ──────────────────────────────────────────────────────────────────
// Replicates the 3-D blue rounded-square with a shield+checkmark icon.
class _LogoBadge extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        // ── outer 3-D base (slightly larger, darker, offset downward) ──
        Transform.translate(
          offset: const Offset(0, 5),
          child: Container(
            width:  76,
            height: 76,
            decoration: BoxDecoration(
              color:         const Color(0xFF1A3DBF), // dark-blue "depth" face
              borderRadius:  BorderRadius.circular(22),
            ),
          ),
        ),

        // ── main face ──
        Container(
          width:  76,
          height: 76,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(22),
            gradient: const LinearGradient(
              colors: [Color(0xFF4B6EF5), Color(0xFF2A4FE8)],
              begin:  Alignment.topLeft,
              end:    Alignment.bottomRight,
            ),
            boxShadow: [
              BoxShadow(
                color:      const Color(0xFF2A4FE8).withOpacity(0.45),
                blurRadius: 18,
                offset:     const Offset(0, 8),
              ),
              BoxShadow(
                color:      Colors.white.withOpacity(0.18),
                blurRadius: 1,
                offset:     const Offset(0, -1),
              ),
            ],
          ),
          child: const Center(
            child: _ShieldCheckIcon(size: 40),
          ),
        ),
      ],
    );
  }
}

// ── SHIELD + CHECK CUSTOM PAINTER ───────────────────────────────────────────────
class _ShieldCheckIcon extends StatelessWidget {
  final double size;
  const _ShieldCheckIcon({required this.size});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size:    Size(size, size),
      painter: _ShieldCheckPainter(),
    );
  }
}

class _ShieldCheckPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final paintShield = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = w * 0.10
      ..strokeCap   = StrokeCap.round
      ..strokeJoin  = StrokeJoin.round;

    // ── Shield path ──────────────────────────────────────────────────
    // Classic shield: starts at top-center, arcs down to a point.
    final shield = Path();
    shield.moveTo(w * 0.50, h * 0.04);           // top-center
    shield.lineTo(w * 0.93, h * 0.22);           // top-right
    shield.cubicTo(
      w * 0.93, h * 0.60,
      w * 0.72, h * 0.86,
      w * 0.50, h * 0.97,
    );                                             // bottom tip via right curve
    shield.cubicTo(
      w * 0.28, h * 0.86,
      w * 0.07, h * 0.60,
      w * 0.07, h * 0.22,
    );                                             // left curve back up
    shield.close();

    canvas.drawPath(shield, paintShield);

    // ── Check-mark ───────────────────────────────────────────────────
    final paintCheck = Paint()
      ..color     = Colors.white
      ..style     = PaintingStyle.stroke
      ..strokeWidth = w * 0.115
      ..strokeCap  = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final check = Path();
    check.moveTo(w * 0.28, h * 0.53);
    check.lineTo(w * 0.44, h * 0.68);
    check.lineTo(w * 0.72, h * 0.38);

    canvas.drawPath(check, paintCheck);
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}

// ── SECTION DIVIDER ─────────────────────────────────────────────────────────────
class _SectionDivider extends StatelessWidget {
  final String label;
  const _SectionDivider({required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Divider(color: AppColors.borderDefault, thickness: 1),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Text(
            label,
            style: const TextStyle(
              color: AppColors.textMuted,
              fontSize: 10.5,
              letterSpacing: 1.6,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        Expanded(
          child: Divider(color: AppColors.borderDefault, thickness: 1),
        ),
      ],
    );
  }
}

// ── FIELD LABEL ─────────────────────────────────────────────────────────────────
class _FieldLabel extends StatelessWidget {
  final String text;
  const _FieldLabel({required this.text});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        text,
        style: const TextStyle(
          color: AppColors.textPrimary,
          fontSize: 13,
          fontWeight: FontWeight.w500,
          letterSpacing: 0.2,
        ),
      ),
    );
  }
}

// ── ROLE DROPDOWN ────────────────────────────────────────────────────────────────


// ── LIGHT GLOW FIELD ─────────────────────────────────────────────────────────────
class _LightGlowField extends StatefulWidget {
  final TextEditingController controller;
  final String hint;
  final bool   obscure;
  final IconData prefixIcon;

  const _LightGlowField({
    required this.controller,
    required this.hint,
    this.obscure    = false,
    required this.prefixIcon,
  });

  @override
  State<_LightGlowField> createState() => _LightGlowFieldState();
}

class _LightGlowFieldState extends State<_LightGlowField> {
  bool _focused  = false;
  bool _showText = false;

  @override
  Widget build(BuildContext context) {
    return Focus(
      onFocusChange: (f) => setState(() => _focused = f),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        decoration: BoxDecoration(
          color:        AppColors.cardBg,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: _focused ? AppColors.borderFocus : AppColors.borderDefault,
            width: _focused ? 1.5 : 1.0,
          ),
          boxShadow: _focused
              ? [
                  BoxShadow(
                    color:       AppColors.primary.withOpacity(0.10),
                    blurRadius:  0,
                    spreadRadius: 3,
                  ),
                  const BoxShadow(
                    color:      AppColors.shadowSoft,
                    blurRadius: 4,
                    offset:     Offset(0, 1),
                  ),
                ]
              : [
                  const BoxShadow(
                    color:      AppColors.shadowSoft,
                    blurRadius: 4,
                    offset:     Offset(0, 1),
                  ),
                ],
        ),
        child: TextField(
          controller:  widget.controller,
          obscureText: widget.obscure && !_showText,
          style: const TextStyle(
            color:      AppColors.textPrimary,
            fontSize:   15,
            fontWeight: FontWeight.w400,
          ),
          decoration: InputDecoration(
            hintText: widget.hint,
            hintStyle: const TextStyle(
              color:    AppColors.textMuted,
              fontSize: 15,
            ),
            border:         InputBorder.none,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 14,
              vertical:   15,
            ),
            prefixIcon: Padding(
              padding: const EdgeInsets.only(left: 14, right: 10),
              child: Icon(
                widget.prefixIcon,
                size:  18,
                color: _focused ? AppColors.primary : AppColors.textMuted,
              ),
            ),
            prefixIconConstraints: const BoxConstraints(
              minWidth:  44,
              minHeight: 0,
            ),
            suffixIcon: widget.obscure
                ? IconButton(
                    icon: Icon(
                      _showText
                          ? Icons.visibility_off_outlined
                          : Icons.visibility_outlined,
                      color: AppColors.textSecondary,
                      size:  18,
                    ),
                    onPressed: () =>
                        setState(() => _showText = !_showText),
                  )
                : null,
          ),
        ),
      ),
    );
  }
}

// ── LOGIN BUTTON ─────────────────────────────────────────────────────────────────
class _LoginButton extends StatefulWidget {
  final bool         isLoading;
  final VoidCallback onTap;

  const _LoginButton({required this.isLoading, required this.onTap});

  @override
  State<_LoginButton> createState() => _LoginButtonState();
}

class _LoginButtonState extends State<_LoginButton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl = AnimationController(
    vsync:    this,
    duration: const Duration(milliseconds: 100),
  );
  late final Animation<double> _scale =
      Tween(begin: 1.0, end: 0.975)
          .animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOut));

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown:  (_) => _ctrl.forward(),
      onTapUp:    (_) { _ctrl.reverse(); widget.onTap(); },
      onTapCancel: () => _ctrl.reverse(),
      child: ScaleTransition(
        scale: _scale,
        child: Container(
          width:  double.infinity,
          height: 50,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            gradient: const LinearGradient(
              colors: [AppColors.primary, AppColors.primaryLight],
              begin:  Alignment.topLeft,
              end:    Alignment.bottomRight,
            ),
            boxShadow: [
              BoxShadow(
                color:      AppColors.primary.withOpacity(0.28),
                blurRadius: 16,
                offset:     const Offset(0, 6),
              ),
            ],
          ),
          alignment: Alignment.center,
          child: widget.isLoading
              ? const SizedBox(
                  width:  20,
                  height: 20,
                  child: CircularProgressIndicator(
                    color:       Colors.white,
                    strokeWidth: 2.0,
                  ),
                )
              : Row(
                  mainAxisSize: MainAxisSize.min,
                  children: const [
                    Text(
                      'Sign In',
                      style: TextStyle(
                        color:       Colors.white,
                        fontSize:    15,
                        fontWeight:  FontWeight.w700,
                        letterSpacing: 0.6,
                      ),
                    ),
                    SizedBox(width: 8),
                    Icon(
                      Icons.arrow_forward_rounded,
                      color: Colors.white,
                      size:  18,
                    ),
                  ],
                ),
        ),
      ),
    );
  }
}