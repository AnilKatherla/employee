


// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:provider/provider.dart';
// import '../../viewmodels/auth_viewmodel.dart';
// import '../../models/auth_model.dart';

// class OTPScreen extends StatefulWidget {
//   final String email;
// 

//   const OTPScreen({super.key, required this.email, required this.role});

//   @override
//   State<OTPScreen> createState() => _OTPScreenState();
// }

// class _OTPScreenState extends State<OTPScreen>
//     with SingleTickerProviderStateMixin {
//   // 4 individual OTP box controllers
//   final List<TextEditingController> _controllers =
//       List.generate(4, (_) => TextEditingController());
//   final List<FocusNode> _focusNodes = List.generate(4, (_) => FocusNode());

//   // Resend countdown
//   int _secondsLeft = 60;
//   bool _canResend = false;
//   late final AnimationController _pulseCtrl;

//   @override
//   void initState() {
//     super.initState();
//     _pulseCtrl = AnimationController(
//       vsync: this,
//       duration: const Duration(seconds: 2),
//     )..repeat(reverse: true);
//     _startCountdown();
//   }

//   void _startCountdown() {
//     setState(() {
//       _secondsLeft = 60;
//       _canResend = false;
//     });
//     Future.doWhile(() async {
//       await Future.delayed(const Duration(seconds: 1));
//       if (!mounted) return false;
//       setState(() {
//         _secondsLeft--;
//         if (_secondsLeft <= 0) _canResend = true;
//       });
//       return _secondsLeft > 0;
//     });
//   }

//   String get _otpValue =>
//       _controllers.map((c) => c.text).join();

//   @override
//   void dispose() {
//     for (final c in _controllers) c.dispose();
//     for (final f in _focusNodes) f.dispose();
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
//                             0.05 + _pulseCtrl.value * 0.04),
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
//                           _OTPIconBadge(pulseCtrl: _pulseCtrl),
//                           const SizedBox(height: 22),

//                           // ── TITLE ────────────────────────────────
//                           const Text(
//                             'OTP VERIFICATION',
//                             style: TextStyle(
//                               color: Colors.white,
//                               fontSize: 17,
//                               fontWeight: FontWeight.w600,
//                               letterSpacing: 3,
//                             ),
//                           ),
//                           const SizedBox(height: 8),
//                           const Text(
//                             'Enter the 4-digit code sent to',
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
//                           const SizedBox(height: 32),

//                           // ── OTP BOXES ────────────────────────────
//                           LayoutBuilder(
//                             builder: (context, constraints) {
//                               // Responsive box size: 4 boxes + 3 gaps fit in available width
//                               final boxSize = ((constraints.maxWidth - 48) / 4)
//                                   .clamp(48.0, 64.0);
//                               return Row(
//                                 mainAxisAlignment:
//                                     MainAxisAlignment.spaceBetween,
//                                 children: List.generate(4, (i) {
//                                   return _OTPBox(
//                                     controller: _controllers[i],
//                                     focusNode: _focusNodes[i],
//                                     size: boxSize,
//                                     onChanged: (val) {
//                                       if (val.isNotEmpty && i < 3) {
//                                         _focusNodes[i + 1].requestFocus();
//                                       } else if (val.isEmpty && i > 0) {
//                                         _focusNodes[i - 1].requestFocus();
//                                       }
//                                       setState(() {});
//                                     },
//                                   );
//                                 }),
//                               );
//                             },
//                           ),
//                           const SizedBox(height: 32),

//                           // ── VERIFY BUTTON ─────────────────────────
//                           _VerifyButton(
//                             isLoading: viewModel.isLoading,
//                             isEnabled: _otpValue.length == 4,
//                             onTap: () {
//                               final model = OTPModel(
//                                 email: widget.email,
//                                 otp: _otpValue,
//                               );
//                               // ✅ CHANGE 2: pass role to verifyOTP
//                               viewModel.verifyOTP(
//                                 context,
//                                 model,
// 
//                               );
//                             },
//                           ),
//                           const SizedBox(height: 20),

//                           // ── RESEND ───────────────────────────────
//                           _canResend
//                               ? GestureDetector(
//                                   onTap: () {
//                                     for (final c in _controllers) {
//                                       c.clear();
//                                     }
//                                     _focusNodes[0].requestFocus();
//                                     _startCountdown();
//                                   },
//                                   child: Container(
//                                     padding: const EdgeInsets.symmetric(
//                                         horizontal: 20, vertical: 10),
//                                     decoration: BoxDecoration(
//                                       border: Border.all(
//                                         color: const Color(0xFF38BDF8)
//                                             .withOpacity(0.4),
//                                       ),
//                                       borderRadius:
//                                           BorderRadius.circular(8),
//                                     ),
//                                     child: const Text(
//                                       'Resend OTP',
//                                       style: TextStyle(
//                                         color: Color(0xFF38BDF8),
//                                         fontSize: 13,
//                                         fontWeight: FontWeight.w600,
//                                       ),
//                                     ),
//                                   ),
//                                 )
//                               : Row(
//                                   mainAxisAlignment:
//                                       MainAxisAlignment.center,
//                                   children: [
//                                     const Text(
//                                       'Resend code in ',
//                                       style: TextStyle(
//                                         color: Color(0xFF5A6A8A),
//                                         fontSize: 13,
//                                       ),
//                                     ),
//                                     Text(
//                                       '${_secondsLeft}s',
//                                       style: const TextStyle(
//                                         color: Color(0xFF38BDF8),
//                                         fontSize: 13,
//                                         fontWeight: FontWeight.w600,
//                                       ),
//                                     ),
//                                   ],
//                                 ),

//                           const SizedBox(height: 16),

//                           // ── BACK TO LOGIN ─────────────────────────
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
// }

// // ── OTP ICON BADGE ─────────────────────────────────────────────────────────────

// class _OTPIconBadge extends StatelessWidget {
//   final AnimationController pulseCtrl;

//   const _OTPIconBadge({required this.pulseCtrl});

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
//                   .withOpacity(0.08 + pulseCtrl.value * 0.08),
//               blurRadius: 16,
//               spreadRadius: 1,
//             ),
//           ],
//         ),
//         child: const Icon(
//           Icons.mark_email_read_outlined,
//           color: Color(0xFF38BDF8),
//           size: 28,
//         ),
//       ),
//     );
//   }
// }

// // ── OTP SINGLE BOX ─────────────────────────────────────────────────────────────

// class _OTPBox extends StatefulWidget {
//   final TextEditingController controller;
//   final FocusNode focusNode;
//   final ValueChanged<String> onChanged;
//   final double size; // ← responsive size passed from LayoutBuilder

//   const _OTPBox({
//     required this.controller,
//     required this.focusNode,
//     required this.onChanged,
//     required this.size,
//   });

//   @override
//   State<_OTPBox> createState() => _OTPBoxState();
// }

// class _OTPBoxState extends State<_OTPBox> {
//   bool _focused = false;

//   @override
//   void initState() {
//     super.initState();
//     widget.focusNode.addListener(() {
//       setState(() => _focused = widget.focusNode.hasFocus);
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     final bool filled = widget.controller.text.isNotEmpty;

//     return AnimatedContainer(
//       duration: const Duration(milliseconds: 200),
//       width: widget.size,
//       height: widget.size,
//       decoration: BoxDecoration(
//         color: const Color(0xFF0F172A),
//         borderRadius: BorderRadius.circular(12),
//         border: Border.all(
//           color: _focused
//               ? const Color(0xFF38BDF8)
//               : filled
//                   ? const Color(0xFF38BDF8).withOpacity(0.4)
//                   : const Color(0xFF1E3A5F),
//           width: _focused ? 1.8 : 1.0,
//         ),
//         boxShadow: _focused
//             ? [
//                 BoxShadow(
//                   color: const Color(0xFF38BDF8).withOpacity(0.18),
//                   blurRadius: 12,
//                   spreadRadius: 1,
//                 ),
//               ]
//             : [],
//       ),
//       child: TextField(
//         controller: widget.controller,
//         focusNode: widget.focusNode,
//         textAlign: TextAlign.center,
//         keyboardType: TextInputType.number,
//         maxLength: 1,
//         style: TextStyle(
//           color: Colors.white,
//           fontSize: widget.size * 0.35, // font scales with box
//           fontWeight: FontWeight.w600,
//           letterSpacing: 0,
//         ),
//         inputFormatters: [FilteringTextInputFormatter.digitsOnly],
//         decoration: const InputDecoration(
//           counterText: '',
//           border: InputBorder.none,
//           contentPadding: EdgeInsets.zero,
//         ),
//         onChanged: widget.onChanged,
//       ),
//     );
//   }
// }

// // ── VERIFY BUTTON ──────────────────────────────────────────────────────────────

// class _VerifyButton extends StatefulWidget {
//   final bool isLoading;
//   final bool isEnabled;
//   final VoidCallback onTap;

//   const _VerifyButton({
//     required this.isLoading,
//     required this.isEnabled,
//     required this.onTap,
//   });

//   @override
//   State<_VerifyButton> createState() => _VerifyButtonState();
// }

// class _VerifyButtonState extends State<_VerifyButton>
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
//       onTapDown: widget.isEnabled ? (_) => _ctrl.forward() : null,
//       onTapUp: widget.isEnabled
//           ? (_) {
//               _ctrl.reverse();
//               widget.onTap();
//             }
//           : null,
//       onTapCancel: () => _ctrl.reverse(),
//       child: ScaleTransition(
//         scale: _scale,
//         child: AnimatedContainer(
//           duration: const Duration(milliseconds: 250),
//           width: double.infinity,
//           height: 50,
//           decoration: BoxDecoration(
//             borderRadius: BorderRadius.circular(10),
//             gradient: widget.isEnabled
//                 ? const LinearGradient(
//                     colors: [Color(0xFF0284C7), Color(0xFF38BDF8)],
//                   )
//                 : null,
//             color: widget.isEnabled ? null : const Color(0xFF1C2333),
//             boxShadow: widget.isEnabled
//                 ? [
//                     BoxShadow(
//                       color: const Color(0xFF38BDF8).withOpacity(0.28),
//                       blurRadius: 16,
//                       offset: const Offset(0, 5),
//                     ),
//                   ]
//                 : [],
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
//               : Text(
//                   'VERIFY OTP',
//                   style: TextStyle(
//                     color: widget.isEnabled
//                         ? Colors.white
//                         : const Color(0xFF334155),
//                     fontSize: 14,
//                     fontWeight: FontWeight.w700,
//                     letterSpacing: 3,
//                   ),
//                 ),
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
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
}

// ── OTP SCREEN ───────────────────────────────────────────────────────────────────
class OTPScreen extends StatefulWidget {
  final String email;

  const OTPScreen({super.key, required this.email});

  @override
  State<OTPScreen> createState() => _OTPScreenState();
}

class _OTPScreenState extends State<OTPScreen>
    with SingleTickerProviderStateMixin {
  final List<TextEditingController> _controllers =
      List.generate(4, (_) => TextEditingController());
  final List<FocusNode> _focusNodes = List.generate(4, (_) => FocusNode());

  int  _secondsLeft = 60;
  bool _canResend   = false;

  late final AnimationController _pulseCtrl = AnimationController(
    vsync:    this,
    duration: const Duration(seconds: 2),
  )..repeat(reverse: true);

  @override
  void initState() {
    super.initState();
    _startCountdown();
    // rebuild when any box changes (enables/disables verify button)
    for (final c in _controllers) {
      c.addListener(() => setState(() {}));
    }
  }

  void _startCountdown() {
    setState(() { _secondsLeft = 60; _canResend = false; });
    Future.doWhile(() async {
      await Future.delayed(const Duration(seconds: 1));
      if (!mounted) return false;
      setState(() {
        _secondsLeft--;
        if (_secondsLeft <= 0) _canResend = true;
      });
      return _secondsLeft > 0;
    });
  }

  String get _otpValue => _controllers.map((c) => c.text).join();

  @override
  void dispose() {
    for (final c in _controllers) c.dispose();
    for (final f in _focusNodes) f.dispose();
    _pulseCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final viewModel   = Provider.of<AuthViewModel>(context);
    final bool filled = _otpValue.length == 4;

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
                      _OTPIconBadge(pulseCtrl: _pulseCtrl),
                      const SizedBox(height: 20),

                      // ── TITLE ───────────────────────────────────
                      const Text(
                        'OTP Verification',
                        style: TextStyle(
                          color:      AppColors.textPrimary,
                          fontSize:   20,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.2,
                        ),
                      ),
                      const SizedBox(height: 8),

                      const Text(
                        'Enter the 4-digit code sent to',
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
                      _SectionDivider(label: 'ENTER CODE'),
                      const SizedBox(height: 28),

                      // ── OTP BOXES ───────────────────────────────
                      LayoutBuilder(
                        builder: (context, constraints) {
                          final boxSize =
                              ((constraints.maxWidth - 48) / 4).clamp(52.0, 68.0);
                          return Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: List.generate(4, (i) {
                              return _OTPBox(
                                controller: _controllers[i],
                                focusNode:  _focusNodes[i],
                                size:       boxSize,
                                onChanged: (val) {
                                  if (val.isNotEmpty && i < 3) {
                                    _focusNodes[i + 1].requestFocus();
                                  } else if (val.isEmpty && i > 0) {
                                    _focusNodes[i - 1].requestFocus();
                                  }
                                },
                              );
                            }),
                          );
                        },
                      ),
                      const SizedBox(height: 32),

                      // ── VERIFY BUTTON ───────────────────────────
                      _VerifyButton(
                        isLoading: viewModel.isLoading,
                        isEnabled: filled,
                        onTap: () {
                          viewModel.verifyOTP(
                            context,
                            OTPModel(email: widget.email, otp: _otpValue),
                          );
                        },
                      ),
                      const SizedBox(height: 24),

                      // ── RESEND ──────────────────────────────────
                      _canResend
                          ? _ResendButton(
                              onTap: () {
                                for (final c in _controllers) c.clear();
                                _focusNodes[0].requestFocus();
                                _startCountdown();
                              },
                            )
                          : _CountdownText(seconds: _secondsLeft),
                      const SizedBox(height: 20),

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
                shape:  BoxShape.circle,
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
                shape:  BoxShape.circle,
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

// ── OTP ICON BADGE ───────────────────────────────────────────────────────────────
class _OTPIconBadge extends StatelessWidget {
  final AnimationController pulseCtrl;
  const _OTPIconBadge({required this.pulseCtrl});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: pulseCtrl,
      builder: (_, __) => Stack(
        alignment: Alignment.center,
        children: [
          // pulsing halo ring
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
              Icons.mark_email_read_outlined,
              color: Colors.white,
              size:  30,
            ),
          ),
        ],
      ),
    );
  }
}

// ── OTP SINGLE BOX ───────────────────────────────────────────────────────────────
class _OTPBox extends StatefulWidget {
  final TextEditingController controller;
  final FocusNode             focusNode;
  final ValueChanged<String>  onChanged;
  final double                size;

  const _OTPBox({
    required this.controller,
    required this.focusNode,
    required this.onChanged,
    required this.size,
  });

  @override
  State<_OTPBox> createState() => _OTPBoxState();
}

class _OTPBoxState extends State<_OTPBox> {
  bool _focused = false;

  @override
  void initState() {
    super.initState();
    widget.focusNode.addListener(
      () => setState(() => _focused = widget.focusNode.hasFocus),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bool filled = widget.controller.text.isNotEmpty;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 180),
      width:  widget.size,
      height: widget.size,
      decoration: BoxDecoration(
        color:        _focused ? AppColors.primaryGlow.withOpacity(0.4) : AppColors.cardBg,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: _focused
              ? AppColors.borderFocus
              : filled
                  ? AppColors.primary.withOpacity(0.45)
                  : AppColors.borderDefault,
          width: _focused ? 1.8 : 1.2,
        ),
        boxShadow: _focused
            ? [
                BoxShadow(
                  color:       AppColors.primary.withOpacity(0.12),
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
        controller:       widget.controller,
        focusNode:        widget.focusNode,
        textAlign:        TextAlign.center,
        keyboardType:     TextInputType.number,
        maxLength:        1,
        style: TextStyle(
          color:      AppColors.textPrimary,
          fontSize:   widget.size * 0.36,
          fontWeight: FontWeight.w700,
        ),
        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        decoration: const InputDecoration(
          counterText:    '',
          border:         InputBorder.none,
          contentPadding: EdgeInsets.zero,
        ),
        onChanged: widget.onChanged,
      ),
    );
  }
}

// ── VERIFY BUTTON ─────────────────────────────────────────────────────────────────
class _VerifyButton extends StatefulWidget {
  final bool         isLoading;
  final bool         isEnabled;
  final VoidCallback onTap;

  const _VerifyButton({
    required this.isLoading,
    required this.isEnabled,
    required this.onTap,
  });

  @override
  State<_VerifyButton> createState() => _VerifyButtonState();
}

class _VerifyButtonState extends State<_VerifyButton>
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
      onTapDown:   widget.isEnabled ? (_) => _ctrl.forward() : null,
      onTapUp:     widget.isEnabled ? (_) { _ctrl.reverse(); widget.onTap(); } : null,
      onTapCancel: () => _ctrl.reverse(),
      child: ScaleTransition(
        scale: _scale,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          width:  double.infinity,
          height: 50,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            gradient: widget.isEnabled
                ? const LinearGradient(
                    colors: [AppColors.primary, AppColors.primaryLight],
                    begin:  Alignment.topLeft,
                    end:    Alignment.bottomRight,
                  )
                : null,
            color:      widget.isEnabled ? null : AppColors.borderDefault,
            boxShadow: widget.isEnabled
                ? [
                    BoxShadow(
                      color:      AppColors.primary.withOpacity(0.28),
                      blurRadius: 16,
                      offset:     const Offset(0, 6),
                    ),
                  ]
                : [],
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
                  children: [
                    Icon(
                      Icons.verified_outlined,
                      size:  18,
                      color: widget.isEnabled
                          ? Colors.white
                          : AppColors.textMuted,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'Verify Code',
                      style: TextStyle(
                        color:         widget.isEnabled
                            ? Colors.white
                            : AppColors.textMuted,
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

// ── RESEND BUTTON ─────────────────────────────────────────────────────────────────
class _ResendButton extends StatelessWidget {
  final VoidCallback onTap;
  const _ResendButton({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
        decoration: BoxDecoration(
          color:        AppColors.primaryGlow,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: AppColors.primary.withOpacity(0.30),
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: const [
            Icon(
              Icons.refresh_rounded,
              size:  15,
              color: AppColors.primary,
            ),
            SizedBox(width: 6),
            Text(
              'Resend OTP',
              style: TextStyle(
                color:      AppColors.primary,
                fontSize:   13,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── COUNTDOWN TEXT ────────────────────────────────────────────────────────────────
class _CountdownText extends StatelessWidget {
  final int seconds;
  const _CountdownText({required this.seconds});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Icon(
          Icons.timer_outlined,
          size:  14,
          color: AppColors.textMuted,
        ),
        const SizedBox(width: 5),
        const Text(
          'Resend code in ',
          style: TextStyle(
            color:    AppColors.textSecondary,
            fontSize: 13,
          ),
        ),
        Text(
          '${seconds}s',
          style: const TextStyle(
            color:      AppColors.primary,
            fontSize:   13,
            fontWeight: FontWeight.w700,
          ),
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