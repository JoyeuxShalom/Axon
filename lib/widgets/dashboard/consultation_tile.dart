import 'package:flutter/material.dart';
import '../../axon_theme.dart';

class ConsultationTile extends StatelessWidget {
  const ConsultationTile({
    super.key,
    required this.doctor,
    required this.specialty,
    required this.time,
    required this.status,
  });

  final String doctor;
  final String specialty;
  final String time;
  final String status;

  @override
  Widget build(BuildContext context) {
    final Color statusColor =
        status == 'Online' ? AxonColors.success : Colors.orange.shade700;
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AxonColors.fieldFill,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: Colors.blueGrey.shade100,
            child: const Icon(Icons.person, color: AxonColors.heading),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(doctor,
                    style: const TextStyle(fontWeight: FontWeight.w700)),
                const SizedBox(height: 2),
                Text(
                  '$specialty - $time',
                  style:
                      const TextStyle(fontSize: 12, color: AxonColors.bodyGrey),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: statusColor.withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(999),
            ),
            child: Text(
              status,
              style: TextStyle(
                  color: statusColor,
                  fontWeight: FontWeight.w700,
                  fontSize: 11),
            ),
          ),
        ],
      ),
    );
  }
}
