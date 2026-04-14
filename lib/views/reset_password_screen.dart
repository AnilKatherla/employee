

// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import '../../viewmodels/auth_viewmodel.dart';
// import '../../models/auth_model.dart';

// class ResetPasswordScreen extends StatefulWidget {
//   final String email;

//   const ResetPasswordScreen({super.key, required this.email});

//   @override
//   State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
// }

// class _ResetPasswordScreenState extends State<ResetPasswordScreen>
//     with SingleTickerProviderStateMixin {
//   final passwordController = TextEditingController();
//   final confirmPasswordController = TextEditingController();

//   late final AnimationController _pulseCtrl = AnimationController(
//     vsync: this,
//     duration: const Duration(seconds: 2),
//   )..repeat(reverse: true);

//   // Password strength
//   int _strengthLevel = 0; // 0-4
//   String _strengthLabel = '';
//   Color _strengthColor = Colors.transparent;

//   void _evalStrength(String val) {
//     int score = 0;
//     if (val.length >= 8) score++;
//     if (val.contains(RegExp(r'[A-Z]'))) score++;
//     if (val.contains(RegExp(r'[0-9]'))) score++;
//     if (val.contains(RegExp(r'[!@#\$%^&*]'))) score++;

//     setState(() {
//       _strengthLevel = score;
//       switch (score) {
//         case 1:
//           _strengthLabel = 'Weak';
//           _strengthColor = const Color(0xFFEF4444);
//           break;
//         case 2:
//           _strengthLabel = 'Fair';
//           _strengthColor = const Color(0xFFF59E0B);
//           break;
//         case 3:
//           _strengthLabel = 'Good';
//           _strengthColor = const Color(0xFF38BDF8);
//           break;
//         case 4:
//           _strengthLabel = 'Strong';
//           _strengthColor = const Color(0xFF22C55E);
//           break;
//         default:
//           _strengthLabel = '';
//           _strengthColor = Colors.transparent;
//       }
//     });
//   }

//   @override
//   void dispose() {
//     passwordController.dispose();
//     confirmPasswordController.dispose();
//     _pulseCtrl.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     final viewModel = Provider.of<AuthViewModel>(context);

//     return Scaffold(
//       body: Stack(
//         fit: StackFit.expand,
//         children: [
//           // ── BACKGROUND ────────────────────────────────────────────
//           Container(color: const Color(0xFF0B0F1C)),

//           // ── RADIAL GLOW ───────────────────────────────────────────
//           Positioned(
//             top: -80,
//             left: 0,
//             right: 0,
//             child: Center(
//               child: AnimatedBuilder(
//                 animation: _pulseCtrl,
//                 builder: (_, __) => Container(
//                   width: 300,
//                   height: 300,
//                   decoration: BoxDecoration(
//                     shape: BoxShape.circle,
//                     gradient: RadialGradient(
//                       colors: [
//                         const Color(0xFF38BDF8).withOpacity(
//                             0.04 + _pulseCtrl.value * 0.04),
//                         Colors.transparent,
//                       ],
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//           ),

//           // ── CARD ──────────────────────────────────────────────────
//           Center(
//             child: SingleChildScrollView(
//               padding: const EdgeInsets.symmetric(
//                   horizontal: 24, vertical: 40),
//               child: Container(
//                 constraints: const BoxConstraints(maxWidth: 420),
//                 decoration: BoxDecoration(
//                   color: const Color(0xFF111827),
//                   borderRadius: BorderRadius.circular(20),
//                   border: Border.all(
//                     color: const Color(0xFF1E3A5F),
//                     width: 1.0,
//                   ),
//                   boxShadow: [
//                     BoxShadow(
//                       color: Colors.black.withOpacity(0.55),
//                       blurRadius: 30,
//                       offset: const Offset(0, 12),
//                     ),
//                     BoxShadow(
//                       color: const Color(0xFF38BDF8).withOpacity(0.06),
//                       blurRadius: 40,
//                       spreadRadius: 2,
//                     ),
//                   ],
//                 ),
//                 child: Stack(
//                   children: [
//                     // top cyan glow line
//                     Positioned(
//                       top: 0,
//                       left: 60,
//                       right: 60,
//                       child: Container(
//                         height: 1.5,
//                         decoration: BoxDecoration(
//                           gradient: LinearGradient(
//                             colors: [
//                               Colors.transparent,
//                               const Color(0xFF38BDF8).withOpacity(0.6),
//                               Colors.transparent,
//                             ],
//                           ),
//                           borderRadius: BorderRadius.circular(2),
//                         ),
//                       ),
//                     ),

//                     Padding(
//                       padding:
//                           const EdgeInsets.fromLTRB(32, 40, 32, 36),
//                       child: Column(
//                         mainAxisSize: MainAxisSize.min,
//                         children: [
//                           // ── ICON BADGE ──────────────────────────
//                           _LockIconBadge(pulseCtrl: _pulseCtrl),
//                           const SizedBox(height: 22),

//                           // ── TITLE ────────────────────────────────
//                           const Text(
//                             'RESET PASSWORD',
//                             style: TextStyle(
//                               color: Colors.white,
//                               fontSize: 17,
//                               fontWeight: FontWeight.w600,
//                               letterSpacing: 3,
//                             ),
//                           ),
//                           const SizedBox(height: 8),
//                           const Text(
//                             'Create a new password for',
//                             style: TextStyle(
//                               color: Color(0xFF5A6A8A),
//                               fontSize: 13,
//                             ),
//                           ),
//                           const SizedBox(height: 4),
//                           Text(
//                             widget.email,
//                             style: const TextStyle(
//                               color: Color(0xFF38BDF8),
//                               fontSize: 13,
//                               fontWeight: FontWeight.w600,
//                             ),
//                           ),
//                           const SizedBox(height: 30),

//                           // ── NEW PASSWORD ─────────────────────────
//                           _buildLabel('New Password'),
//                           const SizedBox(height: 7),
//                           _GlowField(
//                             controller: passwordController,
//                             hint: 'Min. 8 characters',
//                             icon: Icons.lock_outline_rounded,
//                             obscure: true,
//                             onChanged: _evalStrength,
//                           ),

//                           // ── STRENGTH METER ───────────────────────
//                           if (_strengthLevel > 0) ...[
//                             const SizedBox(height: 10),
//                             _StrengthMeter(
//                               level: _strengthLevel,
//                               label: _strengthLabel,
//                               color: _strengthColor,
//                             ),
//                           ],

//                           const SizedBox(height: 18),

//                           // ── CONFIRM PASSWORD ─────────────────────
//                           _buildLabel('Confirm Password'),
//                           const SizedBox(height: 7),
//                           _GlowField(
//                             controller: confirmPasswordController,
//                             hint: 'Re-enter password',
//                             icon: Icons.lock_reset_outlined,
//                             obscure: true,
//                           ),
//                           const SizedBox(height: 28),

//                           // ── RESET BUTTON ─────────────────────────
//                           _ResetButton(
//                             isLoading: viewModel.isLoading,
//                             onTap: () {
//                               if (passwordController.text !=
//                                   confirmPasswordController.text) {
//                                 ScaffoldMessenger.of(context)
//                                     .showSnackBar(
//                                   SnackBar(
//                                     content: const Text(
//                                         'Passwords do not match'),
//                                     backgroundColor: const Color(
//                                             0xFFEF4444)
//                                         .withOpacity(0.9),
//                                     behavior: SnackBarBehavior.floating,
//                                     shape: RoundedRectangleBorder(
//                                       borderRadius:
//                                           BorderRadius.circular(8),
//                                     ),
//                                   ),
//                                 );
//                                 return;
//                               }

//                               final model = ResetPasswordModel(
//                                 email: widget.email,
//                                 newPassword: passwordController.text,
//                               );
//                               viewModel.resetPassword(model);
//                             },
//                           ),
//                           const SizedBox(height: 18),

//                           // ── BACK ─────────────────────────────────
//                           GestureDetector(
//                             onTap: () => Navigator.pop(context),
//                             child: const Text(
//                               '← Back to login',
//                               style: TextStyle(
//                                 color: Color(0xFF475569),
//                                 fontSize: 13,
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildLabel(String text) {
//     return Align(
//       alignment: Alignment.centerLeft,
//       child: Text(
//         text,
//         style: const TextStyle(
//           color: Color(0xFFB0BEC5),
//           fontSize: 13,
//           letterSpacing: 0.4,
//         ),
//       ),
//     );
//   }
// }

// // ── LOCK ICON BADGE ────────────────────────────────────────────────────────────

// class _LockIconBadge extends StatelessWidget {
//   final AnimationController pulseCtrl;

//   const _LockIconBadge({required this.pulseCtrl});

//   @override
//   Widget build(BuildContext context) {
//     return AnimatedBuilder(
//       animation: pulseCtrl,
//       builder: (_, __) => Container(
//         width: 64,
//         height: 64,
//         decoration: BoxDecoration(
//           color: const Color(0xFF0F172A),
//           borderRadius: BorderRadius.circular(16),
//           border: Border.all(
//             color: Color.lerp(
//               const Color(0xFF1E3A5F),
//               const Color(0xFF38BDF8),
//               pulseCtrl.value * 0.5,
//             )!,
//             width: 1,
//           ),
//           boxShadow: [
//             BoxShadow(
//               color: const Color(0xFF38BDF8)
//                   .withOpacity(0.07 + pulseCtrl.value * 0.08),
//               blurRadius: 16,
//               spreadRadius: 1,
//             ),
//           ],
//         ),
//         child: const Icon(
//           Icons.lock_reset_outlined,
//           color: Color(0xFF38BDF8),
//           size: 28,
//         ),
//       ),
//     );
//   }
// }

// // ── PASSWORD STRENGTH METER ────────────────────────────────────────────────────

// class _StrengthMeter extends StatelessWidget {
//   final int level;
//   final String label;
//   final Color color;

//   const _StrengthMeter({
//     required this.level,
//     required this.label,
//     required this.color,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Row(
//           children: List.generate(4, (i) {
//             return Expanded(
//               child: AnimatedContainer(
//                 duration: const Duration(milliseconds: 300),
//                 height: 3,
//                 margin: EdgeInsets.only(right: i < 3 ? 4 : 0),
//                 decoration: BoxDecoration(
//                   color: i < level ? color : const Color(0xFF1E3A5F),
//                   borderRadius: BorderRadius.circular(2),
//                 ),
//               ),
//             );
//           }),
//         ),
//         const SizedBox(height: 5),
//         Row(
//           children: [
//             const Text(
//               'Password strength: ',
//               style: TextStyle(color: Color(0xFF5A6A8A), fontSize: 11),
//             ),
//             Text(
//               label,
//               style: TextStyle(
//                 color: color,
//                 fontSize: 11,
//                 fontWeight: FontWeight.w600,
//               ),
//             ),
//           ],
//         ),
//       ],
//     );
//   }
// }

// // ── GLOW TEXT FIELD ────────────────────────────────────────────────────────────

// class _GlowField extends StatefulWidget {
//   final TextEditingController controller;
//   final String hint;
//   final IconData icon;
//   final bool obscure;
//   final ValueChanged<String>? onChanged;

//   const _GlowField({
//     required this.controller,
//     required this.hint,
//     required this.icon,
//     this.obscure = false,
//     this.onChanged,
//   });

//   @override
//   State<_GlowField> createState() => _GlowFieldState();
// }

// class _GlowFieldState extends State<_GlowField> {
//   bool _focused = false;
//   bool _showText = false;

//   @override
//   Widget build(BuildContext context) {
//     return Focus(
//       onFocusChange: (f) => setState(() => _focused = f),
//       child: AnimatedContainer(
//         duration: const Duration(milliseconds: 200),
//         decoration: BoxDecoration(
//           color: const Color(0xFF0F172A),
//           borderRadius: BorderRadius.circular(10),
//           border: Border.all(
//             color: _focused
//                 ? const Color(0xFF38BDF8)
//                 : const Color(0xFF1E3A5F),
//             width: _focused ? 1.5 : 1.0,
//           ),
//           boxShadow: _focused
//               ? [
//                   BoxShadow(
//                     color: const Color(0xFF38BDF8).withOpacity(0.12),
//                     blurRadius: 10,
//                     spreadRadius: 1,
//                   ),
//                 ]
//               : [],
//         ),
//         child: TextField(
//           controller: widget.controller,
//           obscureText: widget.obscure && !_showText,
//           style: const TextStyle(color: Colors.white, fontSize: 15),
//           onChanged: widget.onChanged,
//           decoration: InputDecoration(
//             hintText: widget.hint,
//             hintStyle: const TextStyle(
//                 color: Color(0xFF334155), fontSize: 14),
//             prefixIcon: Icon(
//               widget.icon,
//               color: _focused
//                   ? const Color(0xFF38BDF8)
//                   : const Color(0xFF475569),
//               size: 19,
//             ),
//             suffixIcon: widget.obscure
//                 ? IconButton(
//                     icon: Icon(
//                       _showText
//                           ? Icons.visibility_off_outlined
//                           : Icons.visibility_outlined,
//                       color: const Color(0xFF5A6A8A),
//                       size: 19,
//                     ),
//                     onPressed: () =>
//                         setState(() => _showText = !_showText),
//                   )
//                 : null,
//             border: InputBorder.none,
//             contentPadding: const EdgeInsets.symmetric(
//                 horizontal: 14, vertical: 15),
//           ),
//         ),
//       ),
//     );
//   }
// }

// // ── RESET BUTTON ───────────────────────────────────────────────────────────────

// class _ResetButton extends StatefulWidget {
//   final bool isLoading;
//   final VoidCallback onTap;

//   const _ResetButton({required this.isLoading, required this.onTap});

//   @override
//   State<_ResetButton> createState() => _ResetButtonState();
// }

// class _ResetButtonState extends State<_ResetButton>
//     with SingleTickerProviderStateMixin {
//   late final AnimationController _ctrl = AnimationController(
//     vsync: this,
//     duration: const Duration(milliseconds: 110),
//   );
//   late final Animation<double> _scale =
//       Tween(begin: 1.0, end: 0.97).animate(
//           CurvedAnimation(parent: _ctrl, curve: Curves.easeOut));

//   @override
//   void dispose() {
//     _ctrl.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTapDown: (_) => _ctrl.forward(),
//       onTapUp: (_) {
//         _ctrl.reverse();
//         widget.onTap();
//       },
//       onTapCancel: () => _ctrl.reverse(),
//       child: ScaleTransition(
//         scale: _scale,
//         child: Container(
//           width: double.infinity,
//           height: 50,
//           decoration: BoxDecoration(
//             borderRadius: BorderRadius.circular(10),
//             gradient: const LinearGradient(
//               colors: [Color(0xFF0284C7), Color(0xFF38BDF8)],
//             ),
//             boxShadow: [
//               BoxShadow(
//                 color: const Color(0xFF38BDF8).withOpacity(0.28),
//                 blurRadius: 16,
//                 offset: const Offset(0, 5),
//               ),
//             ],
//           ),
//           alignment: Alignment.center,
//           child: widget.isLoading
//               ? const SizedBox(
//                   width: 22,
//                   height: 22,
//                   child: CircularProgressIndicator(
//                     color: Colors.white,
//                     strokeWidth: 2.2,
//                   ),
//                 )
//               : const Text(
//                   'RESET PASSWORD',
//                   style: TextStyle(
//                     color: Colors.white,
//                     fontSize: 13,
//                     fontWeight: FontWeight.w700,
//                     letterSpacing: 2.5,
//                   ),
//                 ),
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../viewmodels/auth_viewmodel.dart';
import '../../models/auth_model.dart';

// ── AppColors (shared — remove if imported from a central file) ─────────────────
abstract class AppColors {
  static const Color scaffoldBg    = Color(0xFFF4F6FA);
  static const Color cardBg        = Color(0xFFFFFFFF);
  static const Color primary       = Color(0xFF0070F3);
  static const Color primaryLight  = Color(0xFF3B9EFF);
  static const Color primaryGlow   = Color(0xFFD0E8FF);
  static const Color textPrimary   = Color(0xFF0F1629);
  static const Color textSecondary = Color(0xFF64748B);
  static const Color textMuted     = Color(0xFF94A3B8);
  static const Color borderDefault = Color(0xFFE2E8F0);
  static const Color borderFocus   = Color(0xFF0070F3);
  static const Color error         = Color(0xFFEF4444);
  static const Color shadowSoft    = Color(0x14000000);
  static const Color shadowMedium  = Color(0x1F000000);

  // Strength meter colors — kept semantic, not brand-overridden
  static const Color strengthWeak   = Color(0xFFEF4444);
  static const Color strengthFair   = Color(0xFFF59E0B);
  static const Color strengthGood   = Color(0xFF0070F3);
  static const Color strengthStrong = Color(0xFF22C55E);
}

// ── RESET PASSWORD SCREEN ────────────────────────────────────────────────────────
class ResetPasswordScreen extends StatefulWidget {
  final String email;
  const ResetPasswordScreen({super.key, required this.email});

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen>
    with SingleTickerProviderStateMixin {
  final passwordController        = TextEditingController();
  final confirmPasswordController = TextEditingController();

  late final AnimationController _pulseCtrl = AnimationController(
    vsync:    this,
    duration: const Duration(seconds: 2),
  )..repeat(reverse: true);

  // Password strength
  int    _strengthLevel = 0;
  String _strengthLabel = '';
  Color  _strengthColor = Colors.transparent;

  void _evalStrength(String val) {
    int score = 0;
    if (val.length >= 8)                              score++;
    if (val.contains(RegExp(r'[A-Z]')))               score++;
    if (val.contains(RegExp(r'[0-9]')))               score++;
    if (val.contains(RegExp(r'[!@#\$%^&*]')))         score++;

    setState(() {
      _strengthLevel = score;
      switch (score) {
        case 1:
          _strengthLabel = 'Weak';
          _strengthColor = AppColors.strengthWeak;
          break;
        case 2:
          _strengthLabel = 'Fair';
          _strengthColor = AppColors.strengthFair;
          break;
        case 3:
          _strengthLabel = 'Good';
          _strengthColor = AppColors.strengthGood;
          break;
        case 4:
          _strengthLabel = 'Strong';
          _strengthColor = AppColors.strengthStrong;
          break;
        default:
          _strengthLabel = '';
          _strengthColor = Colors.transparent;
      }
    });
  }

  @override
  void dispose() {
    passwordController.dispose();
    confirmPasswordController.dispose();
    _pulseCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = Provider.of<AuthViewModel>(context);

    return Scaffold(
      backgroundColor: AppColors.scaffoldBg,
      body: Stack(
        fit: StackFit.expand,
        children: [
          // ── BACKGROUND BLOBS ──────────────────────────────────────
          _BackgroundDecoration(pulseCtrl: _pulseCtrl),

          // ── CARD ──────────────────────────────────────────────────
          Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 48),
              child: Container(
                constraints: const BoxConstraints(maxWidth: 440),
                decoration: BoxDecoration(
                  color:        AppColors.cardBg,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: AppColors.borderDefault),
                  boxShadow: const [
                    BoxShadow(
                      color:      AppColors.shadowSoft,
                      blurRadius: 24,
                      offset:     Offset(0, 8),
                    ),
                    BoxShadow(
                      color:      AppColors.shadowMedium,
                      blurRadius: 48,
                      offset:     Offset(0, 24),
                    ),
                  ],
                ),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(36, 44, 36, 40),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // ── ICON BADGE ─────────────────────────────
                      _LockIconBadge(pulseCtrl: _pulseCtrl),
                      const SizedBox(height: 20),

                      // ── TITLE ───────────────────────────────────
                      const Text(
                        'Reset Password',
                        style: TextStyle(
                          color:      AppColors.textPrimary,
                          fontSize:   20,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.2,
                        ),
                      ),
                      const SizedBox(height: 8),

                      const Text(
                        'Create a new password for',
                        style: TextStyle(
                          color:    AppColors.textSecondary,
                          fontSize: 13.5,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        widget.email,
                        style: const TextStyle(
                          color:      AppColors.primary,
                          fontSize:   13.5,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 32),

                      // ── SECTION DIVIDER ─────────────────────────
                      _SectionDivider(label: 'NEW PASSWORD'),
                      const SizedBox(height: 24),

                      // ── NEW PASSWORD ────────────────────────────
                      _FieldLabel(text: 'New Password'),
                      const SizedBox(height: 6),
                      _LightGlowField(
                        controller: passwordController,
                        hint:       'Min. 8 characters',
                        prefixIcon: Icons.lock_outline_rounded,
                        obscure:    true,
                        onChanged:  _evalStrength,
                      ),

                      // ── STRENGTH METER ──────────────────────────
                      if (_strengthLevel > 0) ...[
                        const SizedBox(height: 10),
                        _StrengthMeter(
                          level: _strengthLevel,
                          label: _strengthLabel,
                          color: _strengthColor,
                        ),
                      ],

                      const SizedBox(height: 18),

                      // ── CONFIRM PASSWORD ────────────────────────
                      _FieldLabel(text: 'Confirm Password'),
                      const SizedBox(height: 6),
                      _LightGlowField(
                        controller: confirmPasswordController,
                        hint:       'Re-enter password',
                        prefixIcon: Icons.lock_reset_outlined,
                        obscure:    true,
                      ),
                      const SizedBox(height: 28),

                      // ── RESET BUTTON ────────────────────────────
                      _ResetButton(
                        isLoading: viewModel.isLoading,
                        onTap: () {
                          if (passwordController.text.isEmpty) {
                            _showSnack(context, 'Please enter a password');
                            return;
                          }
                          if (passwordController.text !=
                              confirmPasswordController.text) {
                            _showSnack(context, 'Passwords do not match');
                            return;
                          }
                          final model = ResetPasswordModel(
                            email:       widget.email,
                            newPassword: passwordController.text,
                          );
                          viewModel.resetPassword(model);
                        },
                      ),
                      const SizedBox(height: 22),

                      // ── BACK LINK ────────────────────────────────
                      GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: const [
                            Icon(
                              Icons.arrow_back_rounded,
                              size:  14,
                              color: AppColors.textSecondary,
                            ),
                            SizedBox(width: 4),
                            Text(
                              'Back to login',
                              style: TextStyle(
                                color:      AppColors.textSecondary,
                                fontSize:   13,
                                fontWeight: FontWeight.w500,
                              ),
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

  void _showSnack(BuildContext ctx, String msg) {
    ScaffoldMessenger.of(ctx).showSnackBar(
      SnackBar(
        content:         Text(msg),
        backgroundColor: AppColors.error,
        behavior:        SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
  }
}

// ── BACKGROUND DECORATION ───────────────────────────────────────────────────────
class _BackgroundDecoration extends StatelessWidget {
  final AnimationController pulseCtrl;
  const _BackgroundDecoration({required this.pulseCtrl});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: pulseCtrl,
      builder: (_, __) => Stack(
        children: [
          Positioned(
            top:   -80,
            right: -80,
            child: Container(
              width:  300,
              height: 300,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    AppColors.primary.withOpacity(0.05 + pulseCtrl.value * 0.03),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            bottom: -60,
            left:   -60,
            child: Container(
              width:  240,
              height: 240,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    AppColors.primaryLight.withOpacity(0.05 + pulseCtrl.value * 0.02),
                    Colors.transparent,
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

// ── LOCK ICON BADGE ───────────────────────────────────────────────────────────────
class _LockIconBadge extends StatelessWidget {
  final AnimationController pulseCtrl;
  const _LockIconBadge({required this.pulseCtrl});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: pulseCtrl,
      builder: (_, __) => Stack(
        alignment: Alignment.center,
        children: [
          // pulsing halo
          Container(
            width:  88,
            height: 88,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.primary.withOpacity(0.06 + pulseCtrl.value * 0.04),
            ),
          ),
          // depth layer
          Transform.translate(
            offset: const Offset(0, 4),
            child: Container(
              width:  68,
              height: 68,
              decoration: BoxDecoration(
                color:        const Color(0xFF1A3DBF),
                borderRadius: BorderRadius.circular(20),
              ),
            ),
          ),
          // main face
          Container(
            width:  68,
            height: 68,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              gradient: const LinearGradient(
                colors: [Color(0xFF4B6EF5), Color(0xFF2A4FE8)],
                begin:  Alignment.topLeft,
                end:    Alignment.bottomRight,
              ),
              boxShadow: [
                BoxShadow(
                  color:      AppColors.primary.withOpacity(0.30 + pulseCtrl.value * 0.15),
                  blurRadius: 16,
                  offset:     const Offset(0, 6),
                ),
              ],
            ),
            child: const Icon(
              Icons.lock_reset_outlined,
              color: Colors.white,
              size:  30,
            ),
          ),
        ],
      ),
    );
  }
}

// ── PASSWORD STRENGTH METER ───────────────────────────────────────────────────────
class _StrengthMeter extends StatelessWidget {
  final int    level;
  final String label;
  final Color  color;

  const _StrengthMeter({
    required this.level,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // four segmented bars
        Row(
          children: List.generate(4, (i) {
            return Expanded(
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 280),
                height: 4,
                margin: EdgeInsets.only(right: i < 3 ? 5 : 0),
                decoration: BoxDecoration(
                  color:        i < level ? color : AppColors.borderDefault,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            );
          }),
        ),
        const SizedBox(height: 6),
        Row(
          children: [
            // leading dot
            AnimatedContainer(
              duration: const Duration(milliseconds: 280),
              width:  7,
              height: 7,
              decoration: BoxDecoration(
                color:  color,
                shape:  BoxShape.circle,
              ),
            ),
            const SizedBox(width: 6),
            const Text(
              'Password strength: ',
              style: TextStyle(
                color:    AppColors.textMuted,
                fontSize: 11.5,
              ),
            ),
            Text(
              label,
              style: TextStyle(
                color:      color,
                fontSize:   11.5,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

// ── SECTION DIVIDER ───────────────────────────────────────────────────────────────
class _SectionDivider extends StatelessWidget {
  final String label;
  const _SectionDivider({required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: Divider(color: AppColors.borderDefault, thickness: 1)),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Text(
            label,
            style: const TextStyle(
              color:         AppColors.textMuted,
              fontSize:      10.5,
              letterSpacing: 1.6,
              fontWeight:    FontWeight.w600,
            ),
          ),
        ),
        Expanded(child: Divider(color: AppColors.borderDefault, thickness: 1)),
      ],
    );
  }
}

// ── FIELD LABEL ───────────────────────────────────────────────────────────────────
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
          color:         AppColors.textPrimary,
          fontSize:      13,
          fontWeight:    FontWeight.w500,
          letterSpacing: 0.2,
        ),
      ),
    );
  }
}

// ── LIGHT GLOW FIELD ──────────────────────────────────────────────────────────────
class _LightGlowField extends StatefulWidget {
  final TextEditingController  controller;
  final String                 hint;
  final IconData               prefixIcon;
  final bool                   obscure;
  final ValueChanged<String>?  onChanged;

  const _LightGlowField({
    required this.controller,
    required this.hint,
    required this.prefixIcon,
    this.obscure   = false,
    this.onChanged,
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
          onChanged:   widget.onChanged,
          style: const TextStyle(
            color:      AppColors.textPrimary,
            fontSize:   15,
            fontWeight: FontWeight.w400,
          ),
          decoration: InputDecoration(
            hintText:  widget.hint,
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
                    onPressed: () => setState(() => _showText = !_showText),
                  )
                : null,
          ),
        ),
      ),
    );
  }
}

// ── RESET BUTTON ──────────────────────────────────────────────────────────────────
class _ResetButton extends StatefulWidget {
  final bool         isLoading;
  final VoidCallback onTap;

  const _ResetButton({required this.isLoading, required this.onTap});

  @override
  State<_ResetButton> createState() => _ResetButtonState();
}

class _ResetButtonState extends State<_ResetButton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl = AnimationController(
    vsync:    this,
    duration: const Duration(milliseconds: 100),
  );
  late final Animation<double> _scale =
      Tween(begin: 1.0, end: 0.975)
          .animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOut));

  @override
  void dispose() { _ctrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown:   (_) => _ctrl.forward(),
      onTapUp:     (_) { _ctrl.reverse(); widget.onTap(); },
      onTapCancel: ()  => _ctrl.reverse(),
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
                    Icon(
                      Icons.lock_open_outlined,
                      color: Colors.white,
                      size:  18,
                    ),
                    SizedBox(width: 8),
                    Text(
                      'Reset Password',
                      style: TextStyle(
                        color:         Colors.white,
                        fontSize:      15,
                        fontWeight:    FontWeight.w700,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ],
                ),
        ),
      ),
    );
  }
}