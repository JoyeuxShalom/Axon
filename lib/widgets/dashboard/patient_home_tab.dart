import 'package:flutter/material.dart';
import '../../axon_theme.dart';
import '../shared/health_colors.dart';
import '../shared/helpers.dart';
import 'recovery_progress_card.dart';
import 'health_metric_card.dart';
import 'health_trend_graph.dart';
import 'generic_service_popup.dart';
import 'medical_history_popup.dart';
import '../../screens/emergency_alert_screen.dart';

import '../../screens/hospital_tracker_screen.dart';
import '../../screens/live_vitals_screen.dart';
import '../../screens/single_vital_detail_screen.dart';
import '../../screens/activity_detail_screen.dart';
import '../../screens/device_pairing_screen.dart';

class PatientHomeTab extends StatelessWidget {
  final ValueChanged<int>? onTabChange;
  const PatientHomeTab({super.key, this.onTabChange});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: HealthColors.background,
      child: SafeArea(
        bottom: false,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
          children: [
            _dashboardHeader(context),
            const SizedBox(height: 24),
            const RecoveryProgressCard(),
            const SizedBox(height: 24),
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 16,
              crossAxisSpacing: 16,
              childAspectRatio: 1.1,
              children: [
                GestureDetector(
                  onTap: () => Navigator.pushNamed(
                    context,
                    SingleVitalDetailScreen.routeName,
                    arguments: {
                      'label': 'SpO2',
                      'value': '98',
                      'unit': '%',
                      'color': const Color(0xFFFFD700), // Medical Gold
                      'waveType': 'pleth',
                    },
                  ),
                  child: const HealthMetricCard(
                    label: 'SPO2',
                    value: '98',
                    unit: '%',
                    icon: Icons.water_drop_rounded,
                    accent: Colors.lightBlue,
                  ),
                ),
                GestureDetector(
                  onTap: () => Navigator.pushNamed(
                    context,
                    SingleVitalDetailScreen.routeName,
                    arguments: {
                      'label': 'Blood Pressure',
                      'value': '120/80',
                      'unit': 'mmHg',
                      'color': const Color(0xFFFF5252), // Medical Red
                      'waveType': 'bp',
                    },
                  ),
                  child: const HealthMetricCard(
                    label: 'Blood Pressure',
                    value: '120/80',
                    unit: 'mmHg',
                    icon: Icons.monitor_heart_rounded,
                    accent: Colors.blue,
                  ),
                ),
                GestureDetector(
                  onTap: () => Navigator.pushNamed(
                    context,
                    SingleVitalDetailScreen.routeName,
                    arguments: {
                      'label': 'Heart Rate',
                      'value': '72',
                      'unit': 'bpm',
                      'color': const Color(0xFF4CAF50), // Medical Green
                      'waveType': 'ecg',
                    },
                  ),
                  child: const HealthMetricCard(
                    label: 'Heart Rate',
                    value: '72',
                    unit: 'bpm',
                    icon: Icons.favorite_rounded,
                    accent: Colors.pink,
                  ),
                ),
                GestureDetector(
                  onTap: () => Navigator.pushNamed(context, ActivityDetailScreen.routeName),
                  child: const HealthMetricCard(
                    label: 'Activity',
                    value: '2.4k',
                    unit: 'steps',
                    icon: Icons.directions_run_rounded,
                    accent: Colors.orange,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            const HealthTrendGraph(),
            const SizedBox(height: 32),
            const Text('Vitals Overview',
                style: TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 18,
                    color: HealthColors.textPrimary)),
            const SizedBox(height: 16),
            _quickServicesGrid(context),
          ],
        ),
      ),
    );
  }

  Widget _dashboardHeader(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Hi, Emily!',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.w900,
                color: HealthColors.textPrimary,
              ),
            ),
            SizedBox(height: 4),
            Text(
              'Sat, 9 July',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: HealthColors.textMuted,
              ),
            ),
          ],
        ),
        GestureDetector(
          onTap: () => showNotificationsPopup(context),
          child: Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: HealthColors.cardBg,
              shape: BoxShape.circle,
              border: Border.all(color: Colors.black12),
            ),
            child: const Icon(Icons.notifications_none_rounded,
                color: HealthColors.textPrimary, size: 24),
          ),
        ),
      ],
    );
  }

  Widget _quickServicesGrid(BuildContext context) {
    return GridView.count(
      crossAxisCount: 3,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: 16,
      crossAxisSpacing: 16,
      childAspectRatio: 0.85,
      children: [
        _serviceTile(
            context,
            'Emergency',
            Icons.emergency_share_rounded,
            Colors.red,
            () => Navigator.pushNamed(context, EmergencyAlertScreen.routeName)),
        _serviceTile(
            context,
            'Find Hospital',
            Icons.local_hospital_rounded,
            Colors.blue,
            () =>
                Navigator.pushNamed(context, HospitalTrackerScreen.routeName)),
        _serviceTile(context, 'Medication', Icons.medication_rounded,
            Colors.orange, () => _showMedicationPopup(context)),
      ],
    );
  }

  Widget _serviceTile(BuildContext context, String label, IconData icon,
      Color color, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: HealthColors.cardBg,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.black12),
            ),
            child: Icon(icon, color: color, size: 28),
          ),
          const SizedBox(height: 8),
          Text(label,
              textAlign: TextAlign.center,
              style: const TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: HealthColors.textSecondary)),
        ],
      ),
    );
  }

  void _showMedicationPopup(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (context) => const GenericServicePopup(
          title: 'Medication Schedule',
          icon: Icons.medication_rounded,
          color: Colors.orange,
          items: [
            'Aspirin (81mg) - 08:30 AM',
            'Clopidogrel - 09:00 AM',
            'Atorvastatin - 09:00 PM'
          ]),
    );
  }

  void _showRecoveryPopup(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (context) => const GenericServicePopup(
          title: 'Recovery Exercises',
          icon: Icons.fitness_center_rounded,
          color: Colors.purple,
          items: [
            'Hand Squeeze - 5 mins',
            'Leg Lifts - 10 mins',
            'Speech Practice - 15 mins'
          ]),
    );
  }
}
