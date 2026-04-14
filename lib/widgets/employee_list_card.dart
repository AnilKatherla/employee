import 'package:flutter/material.dart';

class EmployeeListCard extends StatelessWidget {
  final String name;
  final String role;
  final String zone;
  final String status;

  const EmployeeListCard({
    super.key,
    required this.name,
    required this.role,
    required this.zone,
    required this.status,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Column(
        children: [

          /// TOP (MATCH TABLE FIRST COLUMN)
          Row(
            children: [
              const CircleAvatar(radius: 18),
              const SizedBox(width: 10),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(name,
                        style: const TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 13)),
                    Text(role,
                        style: const TextStyle(
                            fontSize: 11,
                            color: Color(0xFF64748B))),
                  ],
                ),
              ),

              _statusChip(status),
            ],
          ),

          const SizedBox(height: 10),

          /// DIVIDER (LIKE TABLE ROW)
          const Divider(height: 1),

          const SizedBox(height: 10),

          /// TABLE → STACKED (EXACT DATA)
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _column("ZONE", zone),
              _column("SECURITY", "Encrypted"),
            ],
          ),

          const SizedBox(height: 10),

          /// ACTIONS (SAME ICONS)
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              _iconBtn(Icons.visibility, Colors.blue),
              const SizedBox(width: 8),
              _iconBtn(Icons.edit, Colors.orange),
              const SizedBox(width: 8),
              _iconBtn(Icons.delete, Colors.red),
            ],
          ),
        ],
      ),
    );
  }

  Widget _column(String title, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title,
            style: const TextStyle(
                fontSize: 9,
                color: Color(0xFF94A3B8))),
        const SizedBox(height: 2),
        Text(value,
            style: const TextStyle(
                fontWeight: FontWeight.w600)),
      ],
    );
  }

  Widget _statusChip(String text) {
    return Container(
      padding:
          const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: const Color(0xFFFDE68A),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        text,
        style: const TextStyle(fontSize: 10),
      ),
    );
  }

  Widget _iconBtn(IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        shape: BoxShape.circle,
      ),
      child: Icon(icon, size: 14, color: color),
    );
  }
}