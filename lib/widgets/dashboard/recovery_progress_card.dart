import 'package:flutter/material.dart';
import '../../axon_theme.dart';
import '../shared/health_colors.dart';

class RecoveryProgressCard extends StatelessWidget {
  const RecoveryProgressCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: HealthColors.cardBg,
        borderRadius: BorderRadius.circular(32),
        border: Border.all(color: Colors.black12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Recovery',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  color: HealthColors.textPrimary,
                ),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  const Text('76%',
                      style: TextStyle(
                          color: HealthColors.accentGreen,
                          fontWeight: FontWeight.w800,
                          fontSize: 16)),
                  const Text(' of daily goal',
                      style: TextStyle(
                          color: HealthColors.textMuted, fontSize: 13)),
                ],
              ),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.05),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Text('24% left',
                    style: TextStyle(
                        color: HealthColors.textPrimary,
                        fontWeight: FontWeight.w700,
                        fontSize: 12)),
              ),
            ],
          ),
          SizedBox(
            width: 100,
            height: 100,
            child: Stack(
              children: [
                Center(
                  child: SizedBox(
                    width: 90,
                    height: 90,
                    child: CircularProgressIndicator(
                      value: 0.76,
                      strokeWidth: 10,
                      backgroundColor: Colors.black12,
                      valueColor: const AlwaysStoppedAnimation<Color>(
                          HealthColors.accentGreen),
                    ),
                  ),
                ),
                const Center(
                  child: Text(
                    '76%',
                    style: TextStyle(
                        color: HealthColors.textPrimary,
                        fontSize: 20,
                        fontWeight: FontWeight.w900),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
