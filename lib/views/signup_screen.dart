
// import 'package:flutter/gestures.dart';
// import 'package:flutter/material.dart';

// class SignUpScreen extends StatefulWidget {
//   const SignUpScreen({super.key});

//   @override
//   State<SignUpScreen> createState() => _SignUpScreenState();
// }

// class _SignUpScreenState extends State<SignUpScreen> {
//   final nameController = TextEditingController();
//   final emailController = TextEditingController();
//   final confirmEmailController = TextEditingController();
//   final companyController = TextEditingController();

//   @override
//   void dispose() {
//     nameController.dispose();
//     emailController.dispose();
//     confirmEmailController.dispose();
//     companyController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Stack(
//         fit: StackFit.expand,
//         children: [
//           // ── BACKGROUND ──────────────────────────────────────────────
//           Container(color: const Color(0xFF0B0F1C)),

//           // ── SUBTLE GLOW ─────────────────────────────────────────────
//           Positioned(
//             top: -100,
//             left: 0,
//             right: 0,
//             child: Center(
//               child: Container(
//                 width: 320,
//                 height: 320,
//                 decoration: BoxDecoration(
//                   shape: BoxShape.circle,
//                   gradient: RadialGradient(
//                     colors: [
//                       const Color(0xFF818CF8).withOpacity(0.07),
//                       Colors.transparent,
//                     ],
//                   ),
//                 ),
//               ),
//             ),
//           ),

//           // ── CARD ────────────────────────────────────────────────────
//           Center(
//             child: SingleChildScrollView(
//               padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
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
//                       color: const Color(0xFF818CF8).withOpacity(0.07),
//                       blurRadius: 40,
//                       spreadRadius: 2,
//                     ),
//                   ],
//                 ),
//                 child: Stack(
//                   children: [
//                     // top purple glow line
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
//                               const Color(0xFF818CF8).withOpacity(0.7),
//                               Colors.transparent,
//                             ],
//                           ),
//                           borderRadius: BorderRadius.circular(2),
//                         ),
//                       ),
//                     ),

//                     Padding(
//                       padding: const EdgeInsets.fromLTRB(32, 40, 32, 36),
//                       child: Column(
//                         mainAxisSize: MainAxisSize.min,
//                         children: [
//                           // ── LOGO ──────────────────────────────────
//                           _TrackForceLogo(),
//                           const SizedBox(height: 24),

//                           // ── TITLE ─────────────────────────────────
//                           const Text(
//                             'CREATE ACCOUNT',
//                             style: TextStyle(
//                               color: Colors.white,
//                               fontSize: 17,
//                               fontWeight: FontWeight.w600,
//                               letterSpacing: 3,
//                             ),
//                           ),
//                           const SizedBox(height: 6),
//                           const Text(
//                             'Sign up to start using the platform',
//                             style: TextStyle(
//                               color: Color(0xFF5A6A8A),
//                               fontSize: 13,
//                             ),
//                           ),
//                           const SizedBox(height: 28),

//                           // ── FULL NAME ─────────────────────────────
//                           _buildLabel('Full Name'),
//                           const SizedBox(height: 7),
//                           _GlowField(
//                             controller: nameController,
//                             hint: 'John Doe',
//                             icon: Icons.person_outline_rounded,
//                           ),
//                           const SizedBox(height: 18),

//                           // ── COMPANY ───────────────────────────────
//                           _buildLabel('Company Name'),
//                           const SizedBox(height: 7),
//                           _GlowField(
//                             controller: companyController,
//                             hint: 'Acme Corp',
//                             icon: Icons.business_outlined,
//                           ),
//                           const SizedBox(height: 18),

//                           // ── EMAIL ─────────────────────────────────
//                           _buildLabel('Email Address'),
//                           const SizedBox(height: 7),
//                           _GlowField(
//                             controller: emailController,
//                             hint: 'you@company.com',
//                             icon: Icons.email_outlined,
//                             keyboardType: TextInputType.emailAddress,
//                           ),
//                           const SizedBox(height: 18),

//                           // ── CONFIRM EMAIL ─────────────────────────
//                           _buildLabel('Confirm Email'),
//                           const SizedBox(height: 7),
//                           _GlowField(
//                             controller: confirmEmailController,
//                             hint: 'you@company.com',
//                             icon: Icons.mark_email_read_outlined,
//                             keyboardType: TextInputType.emailAddress,
//                           ),
//                           const SizedBox(height: 28),

//                           // ── SIGN UP BUTTON ────────────────────────
//                           _SignUpButton(
//                             onTap: () {
//                               if (emailController.text !=
//                                   confirmEmailController.text) {
//                                 ScaffoldMessenger.of(context).showSnackBar(
//                                   SnackBar(
//                                     content:
//                                         const Text('Emails do not match'),
//                                     backgroundColor: const Color(0xFF7C3AED)
//                                         .withOpacity(0.9),
//                                     behavior: SnackBarBehavior.floating,
//                                     shape: RoundedRectangleBorder(
//                                       borderRadius: BorderRadius.circular(8),
//                                     ),
//                                   ),
//                                 );
//                                 return;
//                               }
//                               // TODO: Handle SignUp
//                             },
//                           ),
//                           const SizedBox(height: 18),

//                           // ── LOGIN LINK ────────────────────────────
//                           Text.rich(
//                             TextSpan(
//                               text: 'Already have an account? ',
//                               style: const TextStyle(
//                                 color: Color(0xFF5A6A8A),
//                                 fontSize: 13,
//                               ),
//                               children: [
//                                 TextSpan(
//                                   text: 'Login',
//                                   style: const TextStyle(
//                                     color: Color(0xFF38BDF8),
//                                     fontWeight: FontWeight.w600,
//                                     fontSize: 13,
//                                   ),
//                                   recognizer: TapGestureRecognizer()
//                                     ..onTap = () => Navigator.pop(context),
//                                 ),
//                               ],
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

// // ── LOGO WIDGET ────────────────────────────────────────────────────────────────

// class _TrackForceLogo extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         // Icon badge
//         Container(
//           width: 64,
//           height: 64,
//           decoration: BoxDecoration(
//             color: const Color(0xFF0F172A),
//             borderRadius: BorderRadius.circular(16),
//             border: Border.all(color: const Color(0xFF1E3A5F), width: 1),
//             boxShadow: [
//               BoxShadow(
//                 color: const Color(0xFF38BDF8).withOpacity(0.10),
//                 blurRadius: 16,
//                 spreadRadius: 1,
//               ),
//             ],
//           ),
//           child: CustomPaint(painter: _ChevronPainter()),
//         ),
//         const SizedBox(height: 12),
//         RichText(
//           text: const TextSpan(
//             children: [
//               TextSpan(
//                 text: 'Track',
//                 style: TextStyle(
//                   fontSize: 22,
//                   fontWeight: FontWeight.w300,
//                   color: Colors.white,
//                   letterSpacing: 1,
//                 ),
//               ),
//               TextSpan(
//                 text: 'Force',
//                 style: TextStyle(
//                   fontSize: 22,
//                   fontWeight: FontWeight.w700,
//                   color: Colors.white,
//                   letterSpacing: 1,
//                 ),
//               ),
//             ],
//           ),
//         ),
//         const SizedBox(height: 4),
//         const Text(
//           'WORKFORCE MANAGEMENT',
//           style: TextStyle(
//             color: Color(0xFF334155),
//             fontSize: 9,
//             letterSpacing: 3,
//             fontWeight: FontWeight.w500,
//           ),
//         ),
//       ],
//     );
//   }
// }

// class _ChevronPainter extends CustomPainter {
//   @override
//   void paint(Canvas canvas, Size size) {
//     final w = size.width;
//     final h = size.height;

//     final leftPaint = Paint()
//       ..shader = LinearGradient(
//         begin: Alignment.topLeft,
//         end: Alignment.bottomRight,
//         colors: [const Color(0xFF38BDF8), const Color(0xFF0284C7)],
//       ).createShader(Rect.fromLTWH(0, 0, w * 0.6, h));

//     final leftPath = Path()
//       ..moveTo(w * 0.10, h * 0.18)
//       ..lineTo(w * 0.44, h * 0.18)
//       ..lineTo(w * 0.56, h * 0.50)
//       ..lineTo(w * 0.44, h * 0.82)
//       ..lineTo(w * 0.10, h * 0.82)
//       ..lineTo(w * 0.22, h * 0.50)
//       ..close();
//     canvas.drawPath(leftPath, leftPaint);

//     final rightPaint = Paint()
//       ..shader = LinearGradient(
//         begin: Alignment.topRight,
//         end: Alignment.bottomLeft,
//         colors: [const Color(0xFFC4B5FD), const Color(0xFF7C3AED)],
//       ).createShader(Rect.fromLTWH(w * 0.38, 0, w * 0.62, h));

//     final rightPath = Path()
//       ..moveTo(w * 0.44, h * 0.18)
//       ..lineTo(w * 0.78, h * 0.18)
//       ..lineTo(w * 0.90, h * 0.50)
//       ..lineTo(w * 0.78, h * 0.82)
//       ..lineTo(w * 0.44, h * 0.82)
//       ..lineTo(w * 0.56, h * 0.50)
//       ..close();
//     canvas.drawPath(rightPath, rightPaint);
//   }

//   @override
//   bool shouldRepaint(_ChevronPainter old) => false;
// }

// // ── GLOW TEXT FIELD ────────────────────────────────────────────────────────────

// class _GlowField extends StatefulWidget {
//   final TextEditingController controller;
//   final String hint;
//   final IconData icon;
//   final TextInputType keyboardType;

//   const _GlowField({
//     required this.controller,
//     required this.hint,
//     required this.icon,
//     this.keyboardType = TextInputType.text,
//   });

//   @override
//   State<_GlowField> createState() => _GlowFieldState();
// }

// class _GlowFieldState extends State<_GlowField> {
//   bool _focused = false;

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
//                   )
//                 ]
//               : [],
//         ),
//         child: TextField(
//           controller: widget.controller,
//           keyboardType: widget.keyboardType,
//           style: const TextStyle(color: Colors.white, fontSize: 15),
//           decoration: InputDecoration(
//             hintText: widget.hint,
//             hintStyle:
//                 const TextStyle(color: Color(0xFF334155), fontSize: 14),
//             prefixIcon: Icon(widget.icon,
//                 color: _focused
//                     ? const Color(0xFF38BDF8)
//                     : const Color(0xFF475569),
//                 size: 19),
//             border: InputBorder.none,
//             contentPadding: const EdgeInsets.symmetric(
//                 horizontal: 14, vertical: 15),
//           ),
//         ),
//       ),
//     );
//   }
// }

// // ── SIGN UP BUTTON ─────────────────────────────────────────────────────────────

// class _SignUpButton extends StatefulWidget {
//   final VoidCallback onTap;

//   const _SignUpButton({required this.onTap});

//   @override
//   State<_SignUpButton> createState() => _SignUpButtonState();
// }

// class _SignUpButtonState extends State<_SignUpButton>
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
//               colors: [Color(0xFF6D28D9), Color(0xFF818CF8)],
//             ),
//             boxShadow: [
//               BoxShadow(
//                 color: const Color(0xFF818CF8).withOpacity(0.28),
//                 blurRadius: 16,
//                 offset: const Offset(0, 5),
//               ),
//             ],
//           ),
//           alignment: Alignment.center,
//           child: const Text(
//             'CREATE ACCOUNT',
//             style: TextStyle(
//               color: Colors.white,
//               fontSize: 13,
//               fontWeight: FontWeight.w700,
//               letterSpacing: 2.5,
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

// ── Re-use the same AppColors from login_screen_light.dart ──────────────────────
// (If AppColors is already defined in a shared file, remove this block.)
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
}

// ── SIGN UP SCREEN ───────────────────────────────────────────────────────────────
class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final nameController         = TextEditingController();
  final emailController        = TextEditingController();
  final confirmEmailController = TextEditingController();
  final companyController      = TextEditingController();

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    confirmEmailController.dispose();
    companyController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBg,
      body: Stack(
        fit: StackFit.expand,
        children: [
          // ── BACKGROUND BLOBS ──────────────────────────────────────
          _BackgroundDecoration(),

          // ── SCROLLABLE CARD ───────────────────────────────────────
          Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 48),
              child: Container(
                constraints: const BoxConstraints(maxWidth: 440),
                decoration: BoxDecoration(
                  color:        AppColors.cardBg,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: AppColors.borderDefault,
                    width: 1.0,
                  ),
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
                      // ── LOGO BADGE ─────────────────────────────
                      _LogoBadge(),
                      const SizedBox(height: 12),

                      // ── BRAND NAME ──────────────────────────────
                      RichText(
                        text: const TextSpan(
                          children: [
                            TextSpan(
                              text: 'Track',
                              style: TextStyle(
                                fontSize:   22,
                                fontWeight: FontWeight.w300,
                                color:      AppColors.textPrimary,
                                letterSpacing: 0.5,
                              ),
                            ),
                            TextSpan(
                              text: 'Force',
                              style: TextStyle(
                                fontSize:   22,
                                fontWeight: FontWeight.w800,
                                color:      AppColors.primary,
                                letterSpacing: 0.5,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 6),

                      const Text(
                        'Create your workspace account',
                        style: TextStyle(
                          color:      AppColors.textSecondary,
                          fontSize:   13.5,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      const SizedBox(height: 32),

                      // ── SECTION DIVIDER ─────────────────────────
                      _SectionDivider(label: 'NEW ACCOUNT'),
                      const SizedBox(height: 24),

                      // ── FULL NAME ───────────────────────────────
                      _FieldLabel(text: 'Full Name'),
                      const SizedBox(height: 6),
                      _LightGlowField(
                        controller: nameController,
                        hint:       'John Doe',
                        prefixIcon: Icons.person_outline_rounded,
                      ),
                      const SizedBox(height: 18),

                      // ── COMPANY ─────────────────────────────────
                      _FieldLabel(text: 'Company Name'),
                      const SizedBox(height: 6),
                      _LightGlowField(
                        controller: companyController,
                        hint:       'Acme Corp',
                        prefixIcon: Icons.business_outlined,
                      ),
                      const SizedBox(height: 18),

                      // ── EMAIL ───────────────────────────────────
                      _FieldLabel(text: 'Email Address'),
                      const SizedBox(height: 6),
                      _LightGlowField(
                        controller:   emailController,
                        hint:         'you@company.com',
                        prefixIcon:   Icons.mail_outline_rounded,
                        keyboardType: TextInputType.emailAddress,
                      ),
                      const SizedBox(height: 18),

                      // ── CONFIRM EMAIL ───────────────────────────
                      _FieldLabel(text: 'Confirm Email'),
                      const SizedBox(height: 6),
                      _LightGlowField(
                        controller:   confirmEmailController,
                        hint:         'you@company.com',
                        prefixIcon:   Icons.mark_email_read_outlined,
                        keyboardType: TextInputType.emailAddress,
                      ),
                      const SizedBox(height: 28),

                      // ── SIGN UP BUTTON ──────────────────────────
                      _SignUpButton(
                        onTap: () {
                          if (nameController.text.trim().isEmpty ||
                              companyController.text.trim().isEmpty ||
                              emailController.text.trim().isEmpty) {
                            _showSnack(context, 'Please fill in all fields');
                            return;
                          }
                          if (emailController.text !=
                              confirmEmailController.text) {
                            _showSnack(context, 'Emails do not match');
                            return;
                          }
                          // TODO: Handle sign-up
                        },
                      ),
                      const SizedBox(height: 22),

                      // ── LOGIN LINK ──────────────────────────────
                      Text.rich(
                        TextSpan(
                          text: 'Already have an account? ',
                          style: const TextStyle(
                            color:    AppColors.textSecondary,
                            fontSize: 13,
                          ),
                          children: [
                            TextSpan(
                              text: 'Sign in',
                              style: const TextStyle(
                                color:      AppColors.primary,
                                fontWeight: FontWeight.w600,
                                fontSize:   13,
                              ),
                              recognizer: TapGestureRecognizer()
                                ..onTap = () => Navigator.pop(context),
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
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
    );
  }
}

// ── BACKGROUND DECORATION ───────────────────────────────────────────────────────
class _BackgroundDecoration extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned(
          top:   -80,
          right: -80,
          child: Container(
            width:  320,
            height: 320,
            decoration: BoxDecoration(
              shape:  BoxShape.circle,
              gradient: RadialGradient(
                colors: [
                  AppColors.primary.withOpacity(0.07),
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
            width:  260,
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

// ── LOGO BADGE (3-D Shield + Check — identical to LoginScreen) ──────────────────
class _LogoBadge extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        // depth layer
        Transform.translate(
          offset: const Offset(0, 5),
          child: Container(
            width:  76,
            height: 76,
            decoration: BoxDecoration(
              color:        const Color(0xFF1A3DBF),
              borderRadius: BorderRadius.circular(22),
            ),
          ),
        ),
        // main face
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

// ── SECTION DIVIDER ─────────────────────────────────────────────────────────────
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
              color:      AppColors.textMuted,
              fontSize:   10.5,
              letterSpacing: 1.6,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        Expanded(child: Divider(color: AppColors.borderDefault, thickness: 1)),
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
          color:      AppColors.textPrimary,
          fontSize:   13,
          fontWeight: FontWeight.w500,
          letterSpacing: 0.2,
        ),
      ),
    );
  }
}

// ── LIGHT GLOW FIELD ─────────────────────────────────────────────────────────────
class _LightGlowField extends StatefulWidget {
  final TextEditingController controller;
  final String                hint;
  final IconData              prefixIcon;
  final TextInputType         keyboardType;

  const _LightGlowField({
    required this.controller,
    required this.hint,
    required this.prefixIcon,
    this.keyboardType = TextInputType.text,
  });

  @override
  State<_LightGlowField> createState() => _LightGlowFieldState();
}

class _LightGlowFieldState extends State<_LightGlowField> {
  bool _focused = false;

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
          controller:   widget.controller,
          keyboardType: widget.keyboardType,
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
          ),
        ),
      ),
    );
  }
}

// ── SIGN UP BUTTON ───────────────────────────────────────────────────────────────
class _SignUpButton extends StatefulWidget {
  final VoidCallback onTap;
  const _SignUpButton({required this.onTap});

  @override
  State<_SignUpButton> createState() => _SignUpButtonState();
}

class _SignUpButtonState extends State<_SignUpButton>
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
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: const [
              Icon(
                Icons.person_add_outlined,
                color: Colors.white,
                size:  18,
              ),
              SizedBox(width: 8),
              Text(
                'Create Account',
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