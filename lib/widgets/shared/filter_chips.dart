import 'package:flutter/material.dart';
import '../../axon_theme.dart';

class NotificationDayHeader extends StatelessWidget {
  const NotificationDayHeader({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      style: const TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w800,
        color: AxonColors.heading,
      ),
    );
  }
}

class SpecialtyFilterChip extends StatelessWidget {
  const SpecialtyFilterChip({required this.label, this.active = false});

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

class SpecialistCategoryRow extends StatelessWidget {
  const SpecialistCategoryRow({required this.left, required this.right});

  final Widget left;
  final Widget right;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        left,
        const SizedBox(width: 8),
        right,
      ],
    );
  }
}
