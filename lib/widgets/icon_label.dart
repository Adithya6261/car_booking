import 'package:flutter/material.dart';

class IconLabel extends StatelessWidget {
  final IconData icon;
  final String label;

  const IconLabel({super.key, required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 18, color: const Color(0xFF6B6B6B)),
        const SizedBox(width: 8),
        Text(label, style: const TextStyle(color: Color(0xFF6B6B6B))),
      ],
    );
  }
}
