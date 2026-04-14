import 'package:flutter/material.dart';
import 'common_widgets.dart';

class OperationsSection extends StatelessWidget {
  const OperationsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          /// HEADER
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: const [
                  Icon(Icons.access_time,
                      size: 18, color: Color(0xFF3F6DF6)),
                  SizedBox(width: 6),
                  Text(
                    "RECENT OPERATIONS",
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                      color: Color(0xFF0F172A),
                    ),
                  ),
                ],
              ),
              const Icon(Icons.more_horiz, color: Colors.grey),
            ],
          ),

          const SizedBox(height: 12),

          /// LIST
          Column(
            children: const [
              _OpTile(
                title: "NEW SEAT PROVISIONING",
                desc: "Added 5 Field Executives for South Zone.",
                by: "ADMIN",
                time: "5m",
              ),
              _OpTile(
                title: "SUBSCRIPTION AUTO-RENEWAL",
                desc: "Payment processed for Annual Nexus plan.",
                by: "SYSTEM",
                time: "1h",
              ),
              _OpTile(
                title: "SECURITY KEY ROTATION",
                desc: "API keys successfully rotated for all managers.",
                by: "DEVOPS",
                time: "3h",
              ),
              _OpTile(
                title: "PERSONNEL OFFBOARDING",
                desc: "Removed 2 inactive users as per audit policy.",
                by: "MANAGER",
                time: "5h",
              ),
              _OpTile(
                title: "REGIONAL THRESHOLD WARNING",
                desc: "North zone capacity reached 95%.",
                by: "AUTOMATOR",
                time: "1d",
              ),
              _OpTile(
                title: "CONFIGURATION UPDATE",
                desc: "Enabled MFA for all administrative roles.",
                by: "GLOBAL ADMIN",
                time: "1d",
              ),
              _OpTile(
                title: "REPORT EXPORTED",
                desc: "Q1 Compliance Audit exported as PDF.",
                by: "COMPLIANCE LEAD",
                time: "2d",
              ),
            ],
          ),

          const SizedBox(height: 14),

          /// FOOTER BUTTON
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFFE2E8F0)),
            ),
            child: const Center(
              child: Text(
                "VIEW FULL AUDIT LOG",
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF64748B),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// 🔥 SINGLE TIMELINE ITEM
class _OpTile extends StatelessWidget {
  final String title;
  final String desc;
  final String by;
  final String time;

  const _OpTile({
    required this.title,
    required this.desc,
    required this.by,
    required this.time,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          /// BLUE DOT
          Container(
            margin: const EdgeInsets.only(top: 6),
            width: 8,
            height: 8,
            decoration: const BoxDecoration(
              color: Color(0xFF3F6DF6),
              shape: BoxShape.circle,
            ),
          ),

          const SizedBox(width: 10),

          /// CONTENT
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 12,
                    color: Color(0xFF0F172A),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  desc,
                  style: const TextStyle(
                    fontSize: 11,
                    color: Color(0xFF64748B),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  "INITIATED BY $by",
                  style: const TextStyle(
                    fontSize: 10,
                    color: Color(0xFF3F6DF6),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),

          /// TIME
          Text(
            time,
            style: const TextStyle(
              fontSize: 10,
              color: Color(0xFF94A3B8),
            ),
          ),
        ],
      ),
    );
  }
}