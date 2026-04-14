import 'package:flutter/material.dart';

// ─────────────────────────────────────────────────────────────
// MODEL
// ─────────────────────────────────────────────────────────────

class ActivityLogEntry {
  final String type;
  final String description;
  final String date;
  final String time;
  final IconData icon;

  const ActivityLogEntry({
    required this.type,
    required this.description,
    required this.date,
    required this.time,
    required this.icon,
  });
}

class TimelineSection {
  final String title;
  final int total;
  final List<ActivityLogEntry> entries;

  const TimelineSection({
    required this.title,
    required this.total,
    required this.entries,
  });
}

