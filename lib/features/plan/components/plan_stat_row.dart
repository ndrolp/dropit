import 'package:flutter/material.dart';

class PlanStatRow extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;

  const PlanStatRow({
    super.key,
    required this.label,
    required this.value,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 18),

        const SizedBox(width: 8),

        Expanded(child: Text(label, overflow: TextOverflow.ellipsis)),

        Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
      ],
    );
  }
}
