import 'package:flutter/material.dart';
import '../../axon_theme.dart';

class TagChip extends StatelessWidget {
  const TagChip({required this.label, this.active = false});

  final String label;
  final bool active;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: active ? AxonColors.primaryRed : Colors.white,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(
            color: active ? AxonColors.primaryRed : AxonColors.borderLight),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 12,
          color: active ? Colors.white : AxonColors.bodyGrey,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class NavTagChip extends StatelessWidget {
  const NavTagChip({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(999),
      onTap: onTap,
      child: TagChip(label: label),
    );
  }
}
