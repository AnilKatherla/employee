import 'package:flutter/material.dart';

// ── TRACKING STATUS ENUM ───────────────────────────────────────────────────────
// This enum is imported by tracking_screen.dart via tracking_viewmodel.dart
// Make sure your import path is: import '../viewmodels/tracking_viewmodel.dart';

enum TrackingStatus { idle, tracking, paused }

// ── TRACKING VIEW MODEL ────────────────────────────────────────────────────────

class TrackingViewModel extends ChangeNotifier {
  bool isLoading = false;
  TrackingStatus status = TrackingStatus.idle;

  // Live tracking data
  String startTime = '--:--';
  String elapsedTime = '00:00:00';
  double distanceCovered = 0.0;
  int stopsCount = 0;
  double currentLat = 0.0;
  double currentLng = 0.0;
  String currentAddress = 'Fetching location...';

  // Route history points (for map polyline later)
  List<Map<String, double>> routePoints = [];

  // Internal timer
  DateTime? _trackingStartTime;
  bool _timerRunning = false;

  // ── START TRACKING ──────────────────────────────────────────────
  // TODO: Start background GPS service here
  Future<void> startTracking() async {
    isLoading = true;
    notifyListeners();

    await Future.delayed(const Duration(milliseconds: 600));

    final now = DateTime.now();
    _trackingStartTime = now;
    final hour = now.hour % 12 == 0 ? 12 : now.hour % 12;
    final min = now.minute.toString().padLeft(2, '0');
    final period = now.hour >= 12 ? 'PM' : 'AM';
    startTime = '$hour:$min $period';

    status = TrackingStatus.tracking;
    _timerRunning = true;
    currentAddress = '12, MG Road, Hyderabad';

    // TODO: Start geolocator stream
    // TODO: Start periodic location push to API every 30s

    isLoading = false;
    notifyListeners();

    _startElapsedTimer();
  }

  // ── PAUSE TRACKING ──────────────────────────────────────────────
  Future<void> pauseTracking() async {
    status = TrackingStatus.paused;
    _timerRunning = false;
    notifyListeners();
  }

  // ── RESUME TRACKING ─────────────────────────────────────────────
  Future<void> resumeTracking() async {
    status = TrackingStatus.tracking;
    _timerRunning = true;
    notifyListeners();
    _startElapsedTimer();
  }

  // ── STOP TRACKING ───────────────────────────────────────────────
  // TODO: Stop GPS service, send final summary to API
  Future<void> stopTracking(BuildContext context) async {
    isLoading = true;
    notifyListeners();

    await Future.delayed(const Duration(milliseconds: 600));

    status = TrackingStatus.idle;
    _timerRunning = false;
    elapsedTime = '00:00:00';
    startTime = '--:--';
    distanceCovered = 0.0;
    stopsCount = 0;
    routePoints = [];

    // TODO: POST final tracking session to API
    // TODO: Stop background GPS service

    isLoading = false;
    notifyListeners();
  }

  // ── ELAPSED TIMER (UI only) ─────────────────────────────────────
  void _startElapsedTimer() async {
    while (_timerRunning) {
      await Future.delayed(const Duration(seconds: 1));
      if (!_timerRunning || _trackingStartTime == null) break;

      final diff = DateTime.now().difference(_trackingStartTime!);
      final h = diff.inHours.toString().padLeft(2, '0');
      final m = (diff.inMinutes % 60).toString().padLeft(2, '0');
      final s = (diff.inSeconds % 60).toString().padLeft(2, '0');
      elapsedTime = '$h:$m:$s';

      // Mock distance increment — replace with real GPS delta
      distanceCovered =
          double.parse((distanceCovered + 0.01).toStringAsFixed(2));

      notifyListeners();
    }
  }

  // ── UPDATE LOCATION ─────────────────────────────────────────────
  // TODO: Replace with geolocator stream
  void updateLocation(double lat, double lng, String address) {
    currentLat = lat;
    currentLng = lng;
    currentAddress = address;
    routePoints.add({'lat': lat, 'lng': lng});
    notifyListeners();
  }

  @override
  void dispose() {
    _timerRunning = false;
    super.dispose();
  }
}