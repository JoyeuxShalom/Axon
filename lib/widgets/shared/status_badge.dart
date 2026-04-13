import 'package:flutter/material.dart';

/// Status badge used in alert cards (Addressed / Unresolved).
class StatusBadge extends StatelessWidget {
  final bool isAddressed;
  const StatusBadge({super.key, required this.isAddressed});
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(color: isAddressed ? Colors.green.withOpacity(0.12) : Colors.orange.withOpacity(0.12), borderRadius: BorderRadius.circular(6)),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        Icon(isAddressed ? Icons.check_circle_rounded : Icons.pending_rounded, size: 12, color: isAddressed ? Colors.green : Colors.orange),
        const SizedBox(width: 4),
        Text(isAddressed ? 'ADDRESSED' : 'UNRESOLVED', style: TextStyle(fontSize: 9, fontWeight: FontWeight.w900, color: isAddressed ? Colors.green : Colors.orange)),
      ]),
    );
  }
}
