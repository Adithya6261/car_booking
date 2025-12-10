// lib/widgets/spec_chip.dart
import 'package:flutter/material.dart';

class SpecChip extends StatelessWidget {
  final IconData icon;
  final String label;

  const SpecChip({super.key, required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 96,
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        color: const Color(0xFFF7F7F7),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Icon(icon, size: 20, color: Colors.black),
          const SizedBox(height: 6),
          Text(label, textAlign: TextAlign.center, style: const TextStyle(color: Color(0xFF6B6B6B), fontSize: 12)),
        ],
      ),
    );
  }
}
