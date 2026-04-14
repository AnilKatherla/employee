// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'dart:math' as math;

// import 'package:saas/views/login_screen.dart';

// void main() {
//   WidgetsFlutterBinding.ensureInitialized();
//   SystemChrome.setSystemUIOverlayStyle(
//     const SystemUiOverlayStyle(
//       statusBarColor: Colors.transparent,
//       statusBarIconBrightness: Brightness.light,
//     ),
//   );
//   runApp(const TrackForceApp());
// }

// // ════════════════════════════════════════════════════════════════════════════════
// // COLORS
// // ════════════════════════════════════════════════════════════════════════════════
// const Color kBg         = Color(0xFF0F0E1A);   // deep dark background
// const Color kPurple     = Color(0xFF8B5CF6);   // chevron purple
// const Color kBlue       = Color(0xFF3B82F6);   // chevron blue
// const Color kAccent     = Color(0xFF6C63FF);   // accent / glow
// const Color kWhite      = Colors.white;
// const Color kSub        = Color(0xFFB0B8D1);

// // ════════════════════════════════════════════════════════════════════════════════
// // APP ROOT
// // ════════════════════════════════════════════════════════════════════════════════
// class TrackForceApp extends StatelessWidget {
//   const TrackForceApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'TrackForce',
//       debugShowCheckedModeBanner: false,
//       theme: ThemeData(
//         useMaterial3: true,
//         scaffoldBackgroundColor: kBg,
//       ),
//       home: const SplashScreen(),
//     );
//   }
// }

// // ════════════════════════════════════════════════════════════════════════════════
// // SPLASH SCREEN
// // ════════════════════════════════════════════════════════════════════════════════
// class SplashScreen extends StatefulWidget {
//   const SplashScreen({super.key});

//   @override
//   State<SplashScreen> createState() => _SplashScreenState();
// }

// class _SplashScreenState extends State<SplashScreen>
//     with TickerProviderStateMixin {

//   // ── Controllers ──────────────────────────────────────────────────────────────

//   // Phase 1 (0–0.5s): Pulse rings expand from center
//   late AnimationController _pulseCtrl;
//   late Animation<double>    _pulse1Scale;
//   late Animation<double>    _pulse1Opacity;
//   late Animation<double>    _pulse2Scale;
//   late Animation<double>    _pulse2Opacity;
//   late Animation<double>    _pulse3Scale;
//   late Animation<double>    _pulse3Opacity;

//   // Phase 2 (0.3–1.2s): Logo draws / scales in
//   late AnimationController _logoCtrl;
//   late Animation<double>    _logoScale;
//   late Animation<double>    _logoOpacity;
//   late Animation<double>    _glowBlur;

//   // Phase 3 (1.0–1.6s): "TrackForce" slides up + fades in
//   late AnimationController _textCtrl;
//   late Animation<double>    _textOpacity;
//   late Animation<Offset>    _textSlide;
//   late Animation<double>    _taglineOpacity;

//   // Phase 4 (1.6–2.0s): Loader bar fills
//   late AnimationController _loaderCtrl;
//   late Animation<double>    _loaderProgress;
//   late Animation<double>    _loaderOpacity;

//   // Phase 5 (2.0–2.4s): Whole screen fades out
//   late AnimationController _exitCtrl;
//   late Animation<double>    _exitOpacity;

//   // Continuous slow rotation for background glow orbs
//   late AnimationController _orbCtrl;

//   @override
//   void initState() {
//     super.initState();

//     // ── Orb (continuous) ──────────────────────────────────────────────────
//     _orbCtrl = AnimationController(
//       vsync: this,
//       duration: const Duration(seconds: 8),
//     )..repeat();

//     // ── Phase 1: Pulse rings (0–700ms) ────────────────────────────────────
//     _pulseCtrl = AnimationController(
//       vsync: this,
//       duration: const Duration(milliseconds: 700),
//     );

//     _pulse1Scale   = Tween(begin: 0.0, end: 2.2).animate(
//         CurvedAnimation(parent: _pulseCtrl, curve: const Interval(0.0, 0.8, curve: Curves.easeOut)));
//     _pulse1Opacity = Tween(begin: 0.5, end: 0.0).animate(
//         CurvedAnimation(parent: _pulseCtrl, curve: const Interval(0.0, 0.9, curve: Curves.easeOut)));

//     _pulse2Scale   = Tween(begin: 0.0, end: 1.7).animate(
//         CurvedAnimation(parent: _pulseCtrl, curve: const Interval(0.1, 0.85, curve: Curves.easeOut)));
//     _pulse2Opacity = Tween(begin: 0.4, end: 0.0).animate(
//         CurvedAnimation(parent: _pulseCtrl, curve: const Interval(0.1, 0.95, curve: Curves.easeOut)));

//     _pulse3Scale   = Tween(begin: 0.0, end: 1.2).animate(
//         CurvedAnimation(parent: _pulseCtrl, curve: const Interval(0.2, 0.9, curve: Curves.easeOut)));
//     _pulse3Opacity = Tween(begin: 0.3, end: 0.0).animate(
//         CurvedAnimation(parent: _pulseCtrl, curve: const Interval(0.2, 1.0, curve: Curves.easeOut)));

//     // ── Phase 2: Logo (300–1200ms) ─────────────────────────────────────────
//     _logoCtrl = AnimationController(
//       vsync: this,
//       duration: const Duration(milliseconds: 900),
//     );

//     _logoScale   = Tween(begin: 0.3, end: 1.0).animate(
//         CurvedAnimation(parent: _logoCtrl, curve: Curves.elasticOut));
//     _logoOpacity = Tween(begin: 0.0, end: 1.0).animate(
//         CurvedAnimation(parent: _logoCtrl, curve: const Interval(0.0, 0.4, curve: Curves.easeIn)));
//     _glowBlur    = Tween(begin: 0.0, end: 40.0).animate(
//         CurvedAnimation(parent: _logoCtrl, curve: const Interval(0.4, 1.0, curve: Curves.easeOut)));

//     // ── Phase 3: Text (1000–1600ms) ────────────────────────────────────────
//     _textCtrl = AnimationController(
//       vsync: this,
//       duration: const Duration(milliseconds: 600),
//     );

//     _textOpacity    = Tween(begin: 0.0, end: 1.0).animate(
//         CurvedAnimation(parent: _textCtrl, curve: const Interval(0.0, 0.6, curve: Curves.easeOut)));
//     _textSlide      = Tween<Offset>(begin: const Offset(0, 0.4), end: Offset.zero).animate(
//         CurvedAnimation(parent: _textCtrl, curve: Curves.easeOutCubic));
//     _taglineOpacity = Tween(begin: 0.0, end: 1.0).animate(
//         CurvedAnimation(parent: _textCtrl, curve: const Interval(0.4, 1.0, curve: Curves.easeOut)));

//     // ── Phase 4: Loader (1600–2000ms) ──────────────────────────────────────
//     _loaderCtrl = AnimationController(
//       vsync: this,
//       duration: const Duration(milliseconds: 500),
//     );

//     _loaderProgress = Tween(begin: 0.0, end: 1.0).animate(
//         CurvedAnimation(parent: _loaderCtrl, curve: Curves.easeInOutCubic));
//     _loaderOpacity  = Tween(begin: 0.0, end: 1.0).animate(
//         CurvedAnimation(parent: _loaderCtrl, curve: const Interval(0.0, 0.3, curve: Curves.easeIn)));

//     // ── Phase 5: Exit (2000–2400ms) ────────────────────────────────────────
//     _exitCtrl = AnimationController(
//       vsync: this,
//       duration: const Duration(milliseconds: 400),
//     );
//     _exitOpacity = Tween(begin: 1.0, end: 0.0).animate(
//         CurvedAnimation(parent: _exitCtrl, curve: Curves.easeInCubic));

//     // ── Sequence ───────────────────────────────────────────────────────────
//     _runSequence();
//   }

//   Future<void> _runSequence() async {
//     // Phase 1: Pulse rings
//     _pulseCtrl.forward();
//     await Future.delayed(const Duration(milliseconds: 300));

//     // Phase 2: Logo draws in
//     _logoCtrl.forward();
//     await Future.delayed(const Duration(milliseconds: 700));

//     // Phase 3: Text slides up
//     _textCtrl.forward();
//     await Future.delayed(const Duration(milliseconds: 600));

//     // Phase 4: Loader fills
//     _loaderCtrl.forward();
//     await Future.delayed(const Duration(milliseconds: 500));

//     // Phase 5: Fade out
//     _exitCtrl.forward();
//     await Future.delayed(const Duration(milliseconds: 400));

//     // → Navigate to your home screen here
//     Navigator.of(context).pushReplacement(
//       MaterialPageRoute(builder: (_) => const LoginScreen()),
//     );
//   }

//   @override
//   void dispose() {
//     _pulseCtrl.dispose();
//     _logoCtrl.dispose();
//     _textCtrl.dispose();
//     _loaderCtrl.dispose();
//     _exitCtrl.dispose();
//     _orbCtrl.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     final Size screen = MediaQuery.of(context).size;
//     const double logoSize = 90.0;

//     return Scaffold(
//       backgroundColor: kBg,
//       body: AnimatedBuilder(
//         animation: Listenable.merge([
//           _pulseCtrl, _logoCtrl, _textCtrl, _loaderCtrl, _exitCtrl, _orbCtrl,
//         ]),
//         builder: (context, _) {
//           return FadeTransition(
//             opacity: _exitOpacity,
//             child: Stack(
//               alignment: Alignment.center,
//               children: [

//                 // ── Background: animated gradient orbs ──────────────────────
//                 Positioned(
//                   top: screen.height * 0.10,
//                   left: screen.width * 0.15,
//                   child: Transform.rotate(
//                     angle: _orbCtrl.value * 2 * math.pi,
//                     child: Container(
//                       width: 260,
//                       height: 260,
//                       decoration: BoxDecoration(
//                         shape: BoxShape.circle,
//                         gradient: RadialGradient(
//                           colors: [
//                             kPurple.withOpacity(0.18),
//                             kPurple.withOpacity(0.0),
//                           ],
//                         ),
//                       ),
//                     ),
//                   ),
//                 ),
//                 Positioned(
//                   bottom: screen.height * 0.12,
//                   right: screen.width * 0.05,
//                   child: Transform.rotate(
//                     angle: -_orbCtrl.value * 2 * math.pi * 0.7,
//                     child: Container(
//                       width: 220,
//                       height: 220,
//                       decoration: BoxDecoration(
//                         shape: BoxShape.circle,
//                         gradient: RadialGradient(
//                           colors: [
//                             kBlue.withOpacity(0.15),
//                             kBlue.withOpacity(0.0),
//                           ],
//                         ),
//                       ),
//                     ),
//                   ),
//                 ),

//                 // ── Subtle dot grid background ───────────────────────────────
//                 CustomPaint(
//                   size: Size(screen.width, screen.height),
//                   painter: _DotGridPainter(),
//                 ),

//                 // ── Pulse rings ──────────────────────────────────────────────
//                 _PulseRing(scale: _pulse1Scale.value, opacity: _pulse1Opacity.value, baseRadius: logoSize * 0.72, color: kPurple),
//                 _PulseRing(scale: _pulse2Scale.value, opacity: _pulse2Opacity.value, baseRadius: logoSize * 0.72, color: kAccent),
//                 _PulseRing(scale: _pulse3Scale.value, opacity: _pulse3Opacity.value, baseRadius: logoSize * 0.72, color: kBlue),

//                 // ── Glow behind logo ─────────────────────────────────────────
//                 if (_logoCtrl.value > 0.4)
//                   Container(
//                     width:  logoSize * 1.6,
//                     height: logoSize * 1.6,
//                     decoration: BoxDecoration(
//                       shape: BoxShape.circle,
//                       boxShadow: [
//                         BoxShadow(
//                           color: kAccent.withOpacity(0.30 * _logoCtrl.value),
//                           blurRadius: _glowBlur.value,
//                           spreadRadius: 10,
//                         ),
//                       ],
//                     ),
//                   ),

//                 // ── Main content: logo + text + loader ───────────────────────
//                 Column(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     // Logo
//                     Opacity(
//                       opacity: _logoOpacity.value.clamp(0.0, 1.0),
//                       child: Transform.scale(
//                         scale: _logoScale.value.clamp(0.0, 1.05),
//                         child: SizedBox(
//                           width: logoSize,
//                           height: logoSize,
//                           child: CustomPaint(painter: _SplashLogoPainter()),
//                         ),
//                       ),
//                     ),

//                     const SizedBox(height: 28),

//                     // "TrackForce" text
//                     FadeTransition(
//                       opacity: _textOpacity,
//                       child: SlideTransition(
//                         position: _textSlide,
//                         child: Column(
//                           children: [
//                             ShaderMask(
//                               shaderCallback: (bounds) => const LinearGradient(
//                                 colors: [kWhite, Color(0xFFD0CDFF)],
//                                 begin: Alignment.topLeft,
//                                 end: Alignment.bottomRight,
//                               ).createShader(bounds),
//                               child: const Text(
//                                 'TrackForce',
//                                 style: TextStyle(
//                                   color: Colors.white,
//                                   fontSize: 34,
//                                   fontWeight: FontWeight.w900,
//                                   letterSpacing: -0.8,
//                                   height: 1,
//                                 ),
//                               ),
//                             ),
//                             const SizedBox(height: 8),
//                             Opacity(
//                               opacity: _taglineOpacity.value.clamp(0.0, 1.0),
//                               child: const Text(
//                                 'Workforce • Tracking • Intelligence',
//                                 style: TextStyle(
//                                   color: kSub,
//                                   fontSize: 12,
//                                   fontWeight: FontWeight.w400,
//                                   letterSpacing: 1.5,
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                     ),

//                     const SizedBox(height: 52),

//                     // Loader bar
//                     Opacity(
//                       opacity: _loaderOpacity.value.clamp(0.0, 1.0),
//                       child: Column(
//                         children: [
//                           // Bar
//                           Container(
//                             width: 180,
//                             height: 3,
//                             decoration: BoxDecoration(
//                               color: Colors.white.withOpacity(0.08),
//                               borderRadius: BorderRadius.circular(10),
//                             ),
//                             child: FractionallySizedBox(
//                               alignment: Alignment.centerLeft,
//                               widthFactor: _loaderProgress.value.clamp(0.0, 1.0),
//                               child: Container(
//                                 decoration: BoxDecoration(
//                                   borderRadius: BorderRadius.circular(10),
//                                   gradient: const LinearGradient(
//                                     colors: [kPurple, kBlue],
//                                   ),
//                                   boxShadow: [
//                                     BoxShadow(
//                                       color: kAccent.withOpacity(0.6),
//                                       blurRadius: 6,
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             ),
//                           ),
//                           const SizedBox(height: 14),
//                           // Percentage
//                           Text(
//                             '${(_loaderProgress.value * 100).toInt()}%',
//                             style: TextStyle(
//                               color: Colors.white.withOpacity(0.35),
//                               fontSize: 11,
//                               fontWeight: FontWeight.w600,
//                               letterSpacing: 1.2,
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ],
//                 ),

//                 // ── Bottom powered-by text ────────────────────────────────────
//                 Positioned(
//                   bottom: 36,
//                   child: Opacity(
//                     opacity: (_textOpacity.value).clamp(0.0, 1.0),
//                     child: const Text(
//                       'Platform Admin v1.0',
//                       style: TextStyle(
//                         color: Color(0xFF3A3A5C),
//                         fontSize: 11,
//                         letterSpacing: 1.5,
//                         fontWeight: FontWeight.w500,
//                       ),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           );
//         },
//       ),
//     );
//   }
// }

// // ════════════════════════════════════════════════════════════════════════════════
// // PULSE RING WIDGET
// // ════════════════════════════════════════════════════════════════════════════════
// class _PulseRing extends StatelessWidget {
//   final double scale;
//   final double opacity;
//   final double baseRadius;
//   final Color color;

//   const _PulseRing({
//     required this.scale,
//     required this.opacity,
//     required this.baseRadius,
//     required this.color,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final double diameter = baseRadius * 2 * scale;
//     return Opacity(
//       opacity: opacity.clamp(0.0, 1.0),
//       child: Container(
//         width: diameter,
//         height: diameter,
//         decoration: BoxDecoration(
//           shape: BoxShape.circle,
//           border: Border.all(
//             color: color.withOpacity(0.6),
//             width: 1.5,
//           ),
//         ),
//       ),
//     );
//   }
// }

// // ════════════════════════════════════════════════════════════════════════════════
// // SPLASH LOGO PAINTER — double chevron with glow on dark bg
// // ════════════════════════════════════════════════════════════════════════════════
// class _SplashLogoPainter extends CustomPainter {
//   @override
//   void paint(Canvas canvas, Size size) {
//     final double w = size.width;
//     final double h = size.height;
//     final double cx = w * 0.28;

//     void drawChevron(double offsetX, Color color) {
//       // Glow shadow
//       final glowPaint = Paint()
//         ..color = color.withOpacity(0.35)
//         ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 8);

//       final top = Path();
//       top.moveTo(offsetX,                  h * 0.08);
//       top.lineTo(offsetX + cx,             h * 0.08);
//       top.lineTo(offsetX + cx + w * 0.26,  h * 0.50);
//       top.lineTo(offsetX + w * 0.26,       h * 0.50);
//       top.close();

//       final bot = Path();
//       bot.moveTo(offsetX + w * 0.26,       h * 0.50);
//       bot.lineTo(offsetX + cx + w * 0.26,  h * 0.50);
//       bot.lineTo(offsetX + cx,             h * 0.92);
//       bot.lineTo(offsetX,                  h * 0.92);
//       bot.close();

//       // Draw glow first
//       canvas.drawPath(top, glowPaint);
//       canvas.drawPath(bot, glowPaint);

//       // Draw solid chevron
//       final solidPaint = Paint()..color = color..style = PaintingStyle.fill;
//       canvas.drawPath(top, solidPaint);
//       canvas.drawPath(bot, solidPaint);
//     }

//     // Back chevron — purple
//     drawChevron(0,        const Color(0xFF8B5CF6));
//     // Front chevron — blue, offset right
//     drawChevron(w * 0.30, const Color(0xFF3B82F6));
//   }

//   @override
//   bool shouldRepaint(covariant CustomPainter o) => false;
// }

// // ════════════════════════════════════════════════════════════════════════════════
// // DOT GRID BACKGROUND PAINTER
// // ════════════════════════════════════════════════════════════════════════════════
// class _DotGridPainter extends CustomPainter {
//   @override
//   void paint(Canvas canvas, Size size) {
//     final paint = Paint()
//       ..color = Colors.white.withOpacity(0.04)
//       ..style = PaintingStyle.fill;

//     const double spacing = 28;
//     for (double x = 0; x < size.width; x += spacing) {
//       for (double y = 0; y < size.height; y += spacing) {
//         canvas.drawCircle(Offset(x, y), 1.2, paint);
//       }
//     }
//   }

//   @override
//   bool shouldRepaint(covariant CustomPainter o) => false;
// }
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:saas/views/login_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor:           Colors.transparent,
      statusBarIconBrightness:  Brightness.dark,   // dark icons on light bg
      systemNavigationBarColor: Color(0xFFF4F6FA),
      systemNavigationBarIconBrightness: Brightness.dark,
    ),
  );
  runApp(const TrackForceApp());
}

// ─────────────────────────────────────────────────────────────────────────────
//  APP ROOT
// ─────────────────────────────────────────────────────────────────────────────

class TrackForceApp extends StatelessWidget {
  const TrackForceApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title:                    'TrackForce',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3:            true,
        scaffoldBackgroundColor: const Color(0xFFF4F6FA),
        colorScheme: ColorScheme.fromSeed(
          seedColor:  const Color(0xFF0070F3),
          brightness: Brightness.light,
        ),
      ),
      home: const SplashScreen(),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
//  SPLASH SCREEN
// ─────────────────────────────────────────────────────────────────────────────

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {

  // Single controller drives everything — keeps the code simple & readable.
  late final AnimationController _ctrl;

  // Logo: scale + fade
  late final Animation<double> _logoScale;
  late final Animation<double> _logoOpacity;

  // Text block: fade + subtle upward slide
  late final Animation<double>  _textOpacity;
  late final Animation<Offset>  _textSlide;

  // Progress bar: fills after text appears
  late final Animation<double> _progress;
  late final Animation<double> _progressOpacity;

  // Final fade-out before navigation
  late final Animation<double> _exitOpacity;

  @override
  void initState() {
    super.initState();

    // Total duration: 2 400 ms
    // 0.00–0.25  logo fades + scales in
    // 0.25–0.50  text slides up
    // 0.50–0.75  progress bar fills
    // 0.75–1.00  everything fades out
    _ctrl = AnimationController(
      vsync:    this,
      duration: const Duration(milliseconds: 2600),
    );

    // ── Logo ─────────────────────────────────────────────────────────────────
    _logoScale = Tween<double>(begin: 0.80, end: 1.0).animate(
      CurvedAnimation(
        parent: _ctrl,
        curve:  const Interval(0.00, 0.28, curve: Curves.easeOutCubic),
      ),
    );
    _logoOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _ctrl,
        curve:  const Interval(0.00, 0.22, curve: Curves.easeIn),
      ),
    );

    // ── Text ─────────────────────────────────────────────────────────────────
    _textOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _ctrl,
        curve:  const Interval(0.22, 0.45, curve: Curves.easeOut),
      ),
    );
    _textSlide = Tween<Offset>(
      begin: const Offset(0, 0.25),
      end:   Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _ctrl,
        curve:  const Interval(0.22, 0.48, curve: Curves.easeOutCubic),
      ),
    );

    // ── Progress bar ─────────────────────────────────────────────────────────
    _progressOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _ctrl,
        curve:  const Interval(0.45, 0.52, curve: Curves.easeIn),
      ),
    );
    _progress = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _ctrl,
        curve:  const Interval(0.50, 0.78, curve: Curves.easeInOut),
      ),
    );

    // ── Exit fade ────────────────────────────────────────────────────────────
    _exitOpacity = Tween<double>(begin: 1.0, end: 0.0).animate(
      CurvedAnimation(
        parent: _ctrl,
        curve:  const Interval(0.80, 1.00, curve: Curves.easeIn),
      ),
    );

    // Start and navigate when done
    _ctrl.forward().then((_) {
      if (!mounted) return;
      Navigator.of(context).pushReplacement(
        PageRouteBuilder(
          pageBuilder:     (_, __, ___) => const LoginScreen(),
          transitionDuration: const Duration(milliseconds: 500),
          transitionsBuilder: (_, anim, __, child) =>
              FadeTransition(opacity: anim, child: child),
        ),
      );
    });
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: const Color(0xFFF4F6FA),
      body: AnimatedBuilder(
        animation: _ctrl,
        builder: (context, _) {
          return FadeTransition(
            opacity: _exitOpacity,
            child: Stack(
              children: [
                // ── Subtle background accent blobs ───────────────────────────
                Positioned(
                  top:   -size.height * 0.08,
                  right: -size.width  * 0.18,
                  child: _GlowBlob(
                    size:  size.width * 0.65,
                    color: const Color(0xFF0070F3).withOpacity(0.06),
                  ),
                ),
                Positioned(
                  bottom: -size.height * 0.06,
                  left:   -size.width  * 0.15,
                  child: _GlowBlob(
                    size:  size.width * 0.55,
                    color: const Color(0xFF3B9EFF).withOpacity(0.05),
                  ),
                ),

                // ── Main centered content ────────────────────────────────────
                SafeArea(
                  child: Center(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 40),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // ── Logo badge ──────────────────────────────────────
                          ScaleTransition(
                            scale: _logoScale,
                            child: FadeTransition(
                              opacity: _logoOpacity,
                              child: const _LogoBadge(),
                            ),
                          ),

                          const SizedBox(height: 24),

                          // ── Brand name + tagline ────────────────────────────
                          FadeTransition(
                            opacity: _textOpacity,
                            child: SlideTransition(
                              position: _textSlide,
                              child: Column(
                                children: [
                                  RichText(
                                    text: const TextSpan(
                                      children: [
                                        TextSpan(
                                          text: 'Track',
                                          style: TextStyle(
                                            color:         Color(0xFF0F1629),
                                            fontSize:      30,
                                            fontWeight:    FontWeight.w300,
                                            letterSpacing: 0.3,
                                          ),
                                        ),
                                        TextSpan(
                                          text: 'Force',
                                          style: TextStyle(
                                            color:         Color(0xFF0070F3),
                                            fontSize:      30,
                                            fontWeight:    FontWeight.w800,
                                            letterSpacing: 0.3,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  const Text(
                                    'Workforce · Tracking · Intelligence',
                                    style: TextStyle(
                                      color:         Color(0xFF94A3B8),
                                      fontSize:      12,
                                      fontWeight:    FontWeight.w400,
                                      letterSpacing: 1.2,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),

                          const SizedBox(height: 56),

                          // ── Progress bar ────────────────────────────────────
                          FadeTransition(
                            opacity: _progressOpacity,
                            child: Column(
                              children: [
                                // Track
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(4),
                                  child: Container(
                                    width:  160,
                                    height: 3,
                                    color:  const Color(0xFFE2E8F0),
                                    child: FractionallySizedBox(
                                      alignment:   Alignment.centerLeft,
                                      widthFactor: _progress.value
                                          .clamp(0.0, 1.0),
                                      child: Container(
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(4),
                                          gradient: const LinearGradient(
                                            colors: [
                                              Color(0xFF0070F3),
                                              Color(0xFF3B9EFF),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 12),
                                Text(
                                  'Loading...',
                                  style: TextStyle(
                                    color:         const Color(0xFF94A3B8),
                                    fontSize:      11,
                                    fontWeight:    FontWeight.w500,
                                    letterSpacing: 0.8,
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

                // ── Version tag — bottom center ──────────────────────────────
                Positioned(
                  bottom: 28,
                  left:   0,
                  right:  0,
                  child: FadeTransition(
                    opacity: _textOpacity,
                    child: const Center(
                      child: Text(
                        'Platform Admin  v1.0',
                        style: TextStyle(
                          color:         Color(0xFFCBD5E1),
                          fontSize:      11,
                          letterSpacing: 1.4,
                          fontWeight:    FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
//  LOGO BADGE  —  same 3-D shield+checkmark used across all auth screens
// ─────────────────────────────────────────────────────────────────────────────

class _LogoBadge extends StatelessWidget {
  const _LogoBadge();

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        // Depth layer
        Transform.translate(
          offset: const Offset(0, 5),
          child: Container(
            width:  86,
            height: 86,
            decoration: BoxDecoration(
              color:        const Color(0xFF1A3DBF),
              borderRadius: BorderRadius.circular(26),
            ),
          ),
        ),

        // Main face
        Container(
          width:  86,
          height: 86,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(26),
            gradient: const LinearGradient(
              colors: [Color(0xFF4B6EF5), Color(0xFF2A4FE8)],
              begin:  Alignment.topLeft,
              end:    Alignment.bottomRight,
            ),
            boxShadow: [
              BoxShadow(
                color:      const Color(0xFF2A4FE8).withOpacity(0.40),
                blurRadius: 22,
                offset:     const Offset(0, 10),
              ),
              BoxShadow(
                color:      Colors.white.withOpacity(0.15),
                blurRadius: 1,
                offset:     const Offset(0, -1),
              ),
            ],
          ),
          child: const Center(
            child: _ShieldCheckIcon(size: 44),
          ),
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
//  SHIELD + CHECK CUSTOM PAINTER  (shared across all screens)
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
      ..cubicTo(w * 0.93, h * 0.60,
                w * 0.72, h * 0.86,
                w * 0.50, h * 0.97)
      ..cubicTo(w * 0.28, h * 0.86,
                w * 0.07, h * 0.60,
                w * 0.07, h * 0.22)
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
//  BACKGROUND GLOW BLOB  (pure widget, no painter needed)
// ─────────────────────────────────────────────────────────────────────────────

class _GlowBlob extends StatelessWidget {
  final double size;
  final Color  color;
  const _GlowBlob({required this.size, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width:  size,
      height: size,
      decoration: BoxDecoration(
        shape:    BoxShape.circle,
        gradient: RadialGradient(
          colors: [color, Colors.transparent],
        ),
      ),
    );
  }
}