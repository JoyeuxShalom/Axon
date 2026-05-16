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

import 'package:provider/provider.dart';
import '../../services/api_service.dart';
import 'package:firebase_auth/firebase_auth.dart';

class PatientHomeTab extends StatefulWidget {
  final ValueChanged<int>? onTabChange;
  const PatientHomeTab({super.key, this.onTabChange});

  @override
  State<PatientHomeTab> createState() => _PatientHomeTabState();
}

class _PatientHomeTabState extends State<PatientHomeTab> {
  String _userName = 'Patient';
  String _spo2 = '--';
  String _bp = '--/--';
  String _bpm = '--';
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadDashboardData();
  }

  Future<void> _loadDashboardData() async {
    setState(() => _isLoading = true);
    try {
      final api = Provider.of<ApiService>(context, listen: false);
      final user = FirebaseAuth.instance.currentUser;
      
      if (user != null) {
        // 1. Load Profile
        final profileRes = await api.getProfile();
        if (profileRes.statusCode == 200) {
          setState(() {
            _userName = profileRes.data['name'] ?? 'Patient';
          });
        }

        // 2. Load Recent Vitals
        final telemetryRes = await api.getHistory(user.uid, limit: 1);
        if (telemetryRes.statusCode == 200 && (telemetryRes.data as List).isNotEmpty) {
          final latest = (telemetryRes.data as List).first;
          setState(() {
            _spo2 = latest['spo2']?.toString() ?? '--';
            _bp = '${latest['systolic']}/${latest['diastolic']}';
            _bpm = latest['bpm']?.toString() ?? '--';
          });
        }
      }
    } catch (e) {
      print('Error loading dashboard data: $e');
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: HealthColors.background,
      child: SafeArea(
        bottom: false,
        child: RefreshIndicator(
          onRefresh: _loadDashboardData,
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
                      'value': _spo2,
                      'unit': '%',
                      'color': const Color(0xFFFFD700), // Medical Gold
                      'waveType': 'pleth',
                    },
                  ),
                  child: HealthMetricCard(
                    label: 'SPO2',
                    value: _spo2,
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
                      'value': _bp,
                      'unit': 'mmHg',
                      'color': const Color(0xFFFF5252), // Medical Red
                      'waveType': 'bp',
                    },
                  ),
                  child: HealthMetricCard(
                    label: 'Blood Pressure',
                    value: _bp,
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
                      'value': _bpm,
                      'unit': 'bpm',
                      'color': const Color(0xFF4CAF50), // Medical Green
                      'waveType': 'ecg',
                    },
                  ),
                  child: HealthMetricCard(
                    label: 'Heart Rate',
                    value: _bpm,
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
      ),
    );
  }

  Widget _dashboardHeader(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Hi, $_userName!',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.w900,
                color: HealthColors.textPrimary,
              ),
            ),
            SizedBox(height: 4),
            Text(
              DateTime.now().toString().split(' ')[0], // Dynamic date placeholder
              style: const TextStyle(
                fontSize: 14,
                color: Colors.grey,
                fontWeight: FontWeight.w600,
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
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _serviceTile(
            context,
            'Emergency',
            Icons.emergency_share_rounded,
            Colors.red,
            () => Navigator.pushNamed(context, EmergencyAlertScreen.routeName)),
        const SizedBox(width: 20),
        _serviceTile(
            context,
            'Find Hospital',
            Icons.local_hospital_rounded,
            Colors.blue,
            () =>
                Navigator.pushNamed(context, HospitalTrackerScreen.routeName)),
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
