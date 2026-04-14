import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:saas/viewmodels/Trackingviewmodel.dart';

// ── CRITICAL: import viewmodel AND show enum explicitly ───────────────────────
// Adjust path to match your project structure:
//   If screen is in lib/views/ and viewmodel is in lib/viewmodels/ → use '../viewmodels/...'
//   If both are in lib/ → use './tracking_viewmodel.dar

class TrackingScreen extends StatefulWidget {
  const TrackingScreen({super.key});

  @override
  State<TrackingScreen> createState() => _TrackingScreenState();
}

class _TrackingScreenState extends State<TrackingScreen>
    with TickerProviderStateMixin {
  late AnimationController _pulseCtrl;
  late AnimationController _ringCtrl;
  late Animation<double> _pulseAnim;
  late Animation<double> _ringAnim;

  @override
  void initState() {
    super.initState();

    _pulseCtrl = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);

    _ringCtrl = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat();

    _pulseAnim =
        CurvedAnimation(parent: _pulseCtrl, curve: Curves.easeInOut);
    _ringAnim =
        CurvedAnimation(parent: _ringCtrl, curve: Curves.linear);
  }

  @override
  void dispose() {
    _pulseCtrl.dispose();
    _ringCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final vm = Provider.of<TrackingViewModel>(context);

    return Scaffold(
      backgroundColor: const Color(0xFF0B0F1C),
      body: SafeArea(
        child: Column(
          children: [
            _buildTopBar(context),
            Expanded(
              child: SingleChildScrollView(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Column(
                  children: [
                    const SizedBox(height: 12),
                    _TrackingButton(
                      vm: vm,
                      pulseAnim: _pulseAnim,
                      ringAnim: _ringAnim,
                    ),
                    const SizedBox(height: 28),
                    _StatusCard(vm: vm),
                    const SizedBox(height: 16),
                    _LiveStats(vm: vm),
                    const SizedBox(height: 16),
                    _LocationCard(vm: vm),
                    const SizedBox(height: 16),
                    if (vm.status != TrackingStatus.idle)
                      _ActionButtons(vm: vm),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTopBar(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
      decoration: const BoxDecoration(
        color: Color(0xFF0B0F1C),
        border: Border(
          bottom: BorderSide(color: Color(0xFF1E2D40), width: 0.8),
        ),
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: const Color(0xFF111827),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: const Color(0xFF1E3A5F)),
              ),
              child: const Icon(Icons.arrow_back_ios_new_rounded,
                  color: Color(0xFF5A6A8A), size: 16),
            ),
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'GPS Tracking',
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w700),
                ),
                Text(
                  'Module 13.3 — Status Toggle',
                  style: TextStyle(color: Color(0xFF5A6A8A), fontSize: 11),
                ),
              ],
            ),
          ),
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: const Color(0xFF111827),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: const Color(0xFF1E3A5F)),
            ),
            child: const Icon(Icons.gps_fixed_rounded,
                color: Color(0xFF38BDF8), size: 17),
          ),
        ],
      ),
    );
  }
}

// ── TRACKING BUTTON ────────────────────────────────────────────────────────────

class _TrackingButton extends StatelessWidget {
  final TrackingViewModel vm;
  final Animation<double> pulseAnim;
  final Animation<double> ringAnim;

  const _TrackingButton({
    required this.vm,
    required this.pulseAnim,
    required this.ringAnim,
  });

  Color get _activeColor {
    switch (vm.status) {
      case TrackingStatus.tracking:
        return const Color(0xFF22C55E);
      case TrackingStatus.paused:
        return const Color(0xFFF59E0B);
      case TrackingStatus.idle:
        return const Color(0xFF38BDF8);
    }
  }

  IconData get _buttonIcon {
    switch (vm.status) {
      case TrackingStatus.tracking:
        return Icons.pause_rounded;
      case TrackingStatus.paused:
        return Icons.play_arrow_rounded;
      case TrackingStatus.idle:
        return Icons.my_location_rounded;
    }
  }

  String get _buttonLabel {
    switch (vm.status) {
      case TrackingStatus.tracking:
        return 'PAUSE';
      case TrackingStatus.paused:
        return 'RESUME';
      case TrackingStatus.idle:
        return 'START';
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: pulseAnim,
      builder: (_, __) {
        final isActive = vm.status == TrackingStatus.tracking;

        return Stack(
          alignment: Alignment.center,
          children: [
            if (isActive)
              Container(
                width: 180 + (pulseAnim.value * 30),
                height: 180 + (pulseAnim.value * 30),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: _activeColor.withOpacity(
                        0.15 - pulseAnim.value * 0.1),
                    width: 1,
                  ),
                ),
              ),
            if (isActive)
              Container(
                width: 160 + (pulseAnim.value * 15),
                height: 160 + (pulseAnim.value * 15),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: _activeColor.withOpacity(
                        0.2 - pulseAnim.value * 0.1),
                    width: 1,
                  ),
                ),
              ),
            GestureDetector(
              onTap: vm.isLoading
                  ? null
                  : () {
                      if (vm.status == TrackingStatus.idle) {
                        vm.startTracking();
                      } else if (vm.status == TrackingStatus.tracking) {
                        vm.pauseTracking();
                      } else {
                        vm.resumeTracking();
                      }
                    },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 400),
                width: 140,
                height: 140,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      _activeColor.withOpacity(0.25),
                      _activeColor.withOpacity(0.08),
                    ],
                  ),
                  border: Border.all(
                      color: _activeColor.withOpacity(0.6), width: 2),
                  boxShadow: [
                    BoxShadow(
                      color: _activeColor.withOpacity(isActive ? 0.30 : 0.15),
                      blurRadius: isActive ? 30 : 15,
                      spreadRadius: isActive ? 4 : 1,
                    ),
                  ],
                ),
                child: vm.isLoading
                    ? CircularProgressIndicator(
                        color: _activeColor, strokeWidth: 2)
                    : Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(_buttonIcon, color: _activeColor, size: 36),
                          const SizedBox(height: 6),
                          Text(
                            _buttonLabel,
                            style: TextStyle(
                              color: _activeColor,
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 1.5,
                            ),
                          ),
                        ],
                      ),
              ),
            ),
          ],
        );
      },
    );
  }
}

// ── STATUS CARD ────────────────────────────────────────────────────────────────

class _StatusCard extends StatelessWidget {
  final TrackingViewModel vm;
  const _StatusCard({required this.vm});

  @override
  Widget build(BuildContext context) {
    final isTracking = vm.status == TrackingStatus.tracking;
    final isPaused = vm.status == TrackingStatus.paused;

    final statusColor = isTracking
        ? const Color(0xFF22C55E)
        : isPaused
            ? const Color(0xFFF59E0B)
            : const Color(0xFF475569);

    final statusText = isTracking
        ? 'Tracking Active'
        : isPaused
            ? 'Tracking Paused'
            : 'Not Tracking';

    final statusSub = isTracking
        ? 'Your location is being shared with your manager'
        : isPaused
            ? 'Location sharing is temporarily paused'
            : 'Tap START to begin your tracking session';

    final statusIcon = isTracking
        ? Icons.cell_tower_rounded
        : isPaused
            ? Icons.pause_circle_outline_rounded
            : Icons.location_off_outlined;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF111827),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: statusColor.withOpacity(0.3)),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: statusColor.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(statusIcon, color: statusColor, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(statusText,
                    style: TextStyle(
                        color: statusColor,
                        fontSize: 14,
                        fontWeight: FontWeight.w600)),
                const SizedBox(height: 3),
                Text(statusSub,
                    style: const TextStyle(
                        color: Color(0xFF5A6A8A), fontSize: 11)),
              ],
            ),
          ),
          if (isTracking)
            Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: const Color(0xFF22C55E).withOpacity(0.12),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                    color: const Color(0xFF22C55E).withOpacity(0.3)),
              ),
              child: const Text('LIVE',
                  style: TextStyle(
                      color: Color(0xFF22C55E),
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1)),
            ),
        ],
      ),
    );
  }
}

// ── LIVE STATS ─────────────────────────────────────────────────────────────────

class _LiveStats extends StatelessWidget {
  final TrackingViewModel vm;
  const _LiveStats({required this.vm});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _StatBox('Elapsed', vm.elapsedTime,
            Icons.timer_outlined, const Color(0xFF38BDF8)),
        const SizedBox(width: 10),
        _StatBox('Distance', '${vm.distanceCovered} km',
            Icons.route_outlined, const Color(0xFFF59E0B)),
        const SizedBox(width: 10),
        _StatBox('Start Time', vm.startTime,
            Icons.login_rounded, const Color(0xFF818CF8)),
      ],
    );
  }
}

class _StatBox extends StatelessWidget {
  final String label, value;
  final IconData icon;
  final Color color;

  const _StatBox(this.label, this.value, this.icon, this.color);

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 10),
        decoration: BoxDecoration(
          color: const Color(0xFF111827),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: color.withOpacity(0.2)),
        ),
        child: Column(
          children: [
            Icon(icon, color: color, size: 18),
            const SizedBox(height: 8),
            Text(value,
                style: const TextStyle(
                    color: Colors.white,
                    fontSize: 13,
                    fontWeight: FontWeight.w700)),
            const SizedBox(height: 3),
            Text(label,
                style: const TextStyle(
                    color: Color(0xFF5A6A8A), fontSize: 10)),
          ],
        ),
      ),
    );
  }
}

// ── LOCATION CARD ──────────────────────────────────────────────────────────────

class _LocationCard extends StatelessWidget {
  final TrackingViewModel vm;
  const _LocationCard({required this.vm});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF111827),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFF1E2D40)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 30,
                height: 30,
                decoration: BoxDecoration(
                  color: const Color(0xFF38BDF8).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(Icons.location_on_outlined,
                    color: Color(0xFF38BDF8), size: 15),
              ),
              const SizedBox(width: 10),
              const Text('Current Location',
                  style: TextStyle(
                      color: Color(0xFFB0BEC5),
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 0.5)),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            width: double.infinity,
            height: 130,
            decoration: BoxDecoration(
              color: const Color(0xFF0F172A),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: const Color(0xFF1E3A5F)),
            ),
            child: Stack(
              alignment: Alignment.center,
              children: [
                CustomPaint(
                  size: const Size(double.infinity, 130),
                  painter: _MapGridPainter(),
                ),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        color: const Color(0xFF38BDF8).withOpacity(0.15),
                        shape: BoxShape.circle,
                        border: Border.all(
                            color:
                                const Color(0xFF38BDF8).withOpacity(0.4)),
                      ),
                      child: const Icon(Icons.my_location_rounded,
                          color: Color(0xFF38BDF8), size: 18),
                    ),
                    const SizedBox(height: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: const Color(0xFF0B0F1C),
                        borderRadius: BorderRadius.circular(6),
                        border:
                            Border.all(color: const Color(0xFF1E3A5F)),
                      ),
                      child: const Text('Map view — add google_maps_flutter',
                          style: TextStyle(
                              color: Color(0xFF475569), fontSize: 10)),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              const Icon(Icons.place_outlined,
                  color: Color(0xFF38BDF8), size: 14),
              const SizedBox(width: 6),
              Expanded(
                child: Text(vm.currentAddress,
                    style: const TextStyle(
                        color: Colors.white, fontSize: 13),
                    overflow: TextOverflow.ellipsis),
              ),
            ],
          ),
          if (vm.currentLat != 0.0) ...[
            const SizedBox(height: 6),
            Row(
              children: [
                const Icon(Icons.gps_fixed_rounded,
                    color: Color(0xFF475569), size: 12),
                const SizedBox(width: 6),
                Text(
                  '${vm.currentLat.toStringAsFixed(4)}, ${vm.currentLng.toStringAsFixed(4)}',
                  style: const TextStyle(
                      color: Color(0xFF475569), fontSize: 11),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

// ── ACTION BUTTONS ─────────────────────────────────────────────────────────────

class _ActionButtons extends StatelessWidget {
  final TrackingViewModel vm;
  const _ActionButtons({required this.vm});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _OutlineBtn(
            label: 'Mark Stop',
            icon: Icons.add_location_outlined,
            color: const Color(0xFF818CF8),
            onTap: () {
              // TODO: Mark current location as a stop
            },
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: GestureDetector(
            onTap: () => _confirmStop(context),
            child: Container(
              height: 46,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                gradient: const LinearGradient(
                  colors: [Color(0xFF991B1B), Color(0xFFEF4444)],
                ),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFFEF4444).withOpacity(0.25),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              alignment: Alignment.center,
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.stop_circle_outlined,
                      color: Colors.white, size: 17),
                  SizedBox(width: 6),
                  Text('STOP',
                      style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                          fontSize: 13,
                          letterSpacing: 1.5)),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  void _confirmStop(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF111827),
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (_) => Padding(
        padding: const EdgeInsets.fromLTRB(24, 20, 24, 36),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                  color: const Color(0xFF1E3A5F),
                  borderRadius: BorderRadius.circular(2)),
            ),
            const SizedBox(height: 20),
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                color: const Color(0xFFEF4444).withOpacity(0.1),
                shape: BoxShape.circle,
                border: Border.all(
                    color: const Color(0xFFEF4444).withOpacity(0.3)),
              ),
              child: const Icon(Icons.stop_circle_outlined,
                  color: Color(0xFFEF4444), size: 26),
            ),
            const SizedBox(height: 14),
            const Text('Stop Tracking?',
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 17,
                    fontWeight: FontWeight.w700)),
            const SizedBox(height: 8),
            const Text(
              'This will end your session and submit\nyour tracking data.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Color(0xFF5A6A8A), fontSize: 13),
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: _OutlineBtn(
                    label: 'Cancel',
                    icon: Icons.close_rounded,
                    color: const Color(0xFF5A6A8A),
                    onTap: () => Navigator.pop(context),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                      vm.stopTracking(context);
                    },
                    child: Container(
                      height: 46,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        gradient: const LinearGradient(
                          colors: [Color(0xFF991B1B), Color(0xFFEF4444)],
                        ),
                      ),
                      alignment: Alignment.center,
                      child: const Text('Stop & Submit',
                          style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w700,
                              fontSize: 13)),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _OutlineBtn extends StatelessWidget {
  final String label;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const _OutlineBtn({
    required this.label,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 46,
        decoration: BoxDecoration(
          color: color.withOpacity(0.07),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: color.withOpacity(0.35)),
        ),
        alignment: Alignment.center,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: color, size: 16),
            const SizedBox(width: 6),
            Text(label,
                style: TextStyle(
                    color: color,
                    fontWeight: FontWeight.w600,
                    fontSize: 13)),
          ],
        ),
      ),
    );
  }
}

// ── MAP GRID PAINTER ───────────────────────────────────────────────────────────

class _MapGridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF1E3A5F).withOpacity(0.4)
      ..strokeWidth = 0.5;
    for (double x = 0; x < size.width; x += 30) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
    for (double y = 0; y < size.height; y += 25) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(_MapGridPainter old) => false;
}