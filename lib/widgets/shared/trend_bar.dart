import 'package:flutter/material.dart';
import '../../axon_theme.dart';

class TrendBar extends StatelessWidget {
  const TrendBar({
    required this.height,
    required this.day,
    required this.label,
    this.active = false,
  });

  final double height;
  final String day;
  final String label;
  final bool active;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.w800,
            color: active ? AxonColors.primaryRed : AxonColors.bodyGrey,
          ),
        ),
        const SizedBox(height: 6),
        Container(
          width: 24,
          height: height,
          decoration: BoxDecoration(
            color: active ? AxonColors.primaryRed : AxonColors.iconPinkBg,
            borderRadius: BorderRadius.circular(6),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          day,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w700,
            color: AxonColors.heading,
          ),
        ),
      ],
    );
  }
}
