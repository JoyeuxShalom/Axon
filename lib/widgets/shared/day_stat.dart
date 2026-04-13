import 'package:flutter/material.dart';
import '../../axon_theme.dart';

class DayStat extends StatelessWidget {
  final String day;
  final String date;
  final bool active;
  const DayStat({
    super.key,
    required this.day,
    required this.date,
    this.active = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(day,
            style: TextStyle(
                fontSize: 11,
                color: Colors.grey.shade400,
                fontWeight: FontWeight.w700)),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
              color: active ? AxonColors.iconPinkBg : Colors.transparent,
              shape: BoxShape.circle),
          child: Text(date,
              style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w800,
                  color: active ? AxonColors.primaryRed : AxonColors.heading)),
        )
      ],
    );
  }
}
