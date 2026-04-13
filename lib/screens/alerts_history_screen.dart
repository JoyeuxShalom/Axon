import 'package:flutter/material.dart';
import '../axon_theme.dart';
import '../widgets/shared/status_badge.dart';

class AlertsHistoryScreen extends StatelessWidget {
  const AlertsHistoryScreen({super.key});

  static const routeName = '/alerts-history';

  @override
  Widget build(BuildContext context) {
    final int initialIndex = (ModalRoute.of(context)?.settings.arguments as int?) ?? 0;

    return DefaultTabController(
      initialIndex: initialIndex,
      length: 3,
      child: Scaffold(
        backgroundColor: AxonColors.pageBgAlt,
        appBar: AppBar(
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 20),
            onPressed: () => Navigator.of(context).maybePop(),
          ),
          title: const Text('Alerts History'),
          actions: const [
            Icon(Icons.search_rounded),
            SizedBox(width: 16),
            Icon(Icons.filter_list_rounded),
            SizedBox(width: 16),
          ],
          bottom: const TabBar(
            labelColor: AxonColors.primaryRed,
            unselectedLabelColor: Colors.grey,
            indicatorColor: AxonColors.primaryRed,
            labelStyle: TextStyle(fontWeight: FontWeight.w800, fontSize: 13),
            unselectedLabelStyle: TextStyle(fontWeight: FontWeight.w700, fontSize: 13),
            tabs: [
              Tab(text: 'All Alerts'),
              Tab(text: 'Unresolved'),
              Tab(text: 'Critical Only'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _buildAlertsList(context, 'all'),
            _buildAlertsList(context, 'unresolved'),
            _buildAlertsList(context, 'critical'),
          ],
        ),
      ),
    );
  }

  Widget _buildAlertsList(BuildContext context, String filter) {
    return ListView(
      padding: const EdgeInsets.all(22),
      children: [
        if (filter == 'all' || filter == 'critical') ...[
          const Text('TODAY', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w800, color: Colors.grey, letterSpacing: 1.2)),
          const SizedBox(height: 12),
          _alertCard('High Risk Alert', '10:15 AM', 'Abnormal Vitals Detected', 'Triggered by BP: 160/100, HR: 112 bpm', false, AxonColors.primaryRed),
          const SizedBox(height: 12),
        ],
        if (filter == 'all') ...[
          _alertCard('Medium Risk Alert', '08:42 AM', 'Elevated Blood Pressure', 'Triggered by BP: 145/95', true, Colors.orange.shade800),
          const SizedBox(height: 24),
        ],
        if (filter == 'all' || filter == 'unresolved' || filter == 'critical') ...[
          const Text('YESTERDAY', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w800, color: Colors.grey, letterSpacing: 1.2)),
          const SizedBox(height: 12),
        ],
        if (filter == 'all' || filter == 'unresolved') ...[
          _alertCard('Low Risk Alert', '04:30 PM', 'Slight Rhythm Irregularity', 'Triggered by HR: 52 bpm (Resting)', false, Colors.blue.shade600),
          const SizedBox(height: 12),
        ],
        if (filter == 'all' || filter == 'critical') ...[
          _alertCard('High Risk Alert', '11:20 AM', 'Critical Hypertension', 'Triggered by BP: 185/110', true, AxonColors.primaryRed),
          const SizedBox(height: 24),
        ],
      ],
    );
  }

  Widget _alertCard(String alertLevel, String time, String title, String desc, bool addressed, Color color) {
    return Container(
      decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: AxonColors.borderLight, width: 1.5),
          boxShadow: [BoxShadow(color: color.withOpacity(0.08), blurRadius: 15, offset: const Offset(0, 6))]),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              color: color.withOpacity(0.05),
              child: Row(
                children: [
                  Icon(Icons.error_outline_rounded, size: 18, color: color),
                  const SizedBox(width: 8),
                  Expanded(child: Text(alertLevel.toUpperCase(), style: TextStyle(color: color, fontWeight: FontWeight.w900, fontSize: 11, letterSpacing: 0.5))),
                  StatusBadge(isAddressed: addressed),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                    Expanded(child: Text(title, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 16, color: AxonColors.heading))),
                    Text(time, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: Colors.grey)),
                  ]),
                  const SizedBox(height: 8),
                  Text(desc, style: const TextStyle(fontSize: 13, color: AxonColors.bodyGrey, height: 1.4, fontWeight: FontWeight.w500)),
                  const SizedBox(height: 16),
                  Row(children: [
                    TextButton(onPressed: () {}, child: Text(addressed ? 'View Details' : 'Take Action', style: TextStyle(color: color, fontWeight: FontWeight.w800, fontSize: 13))),
                    const Spacer(),
                    const Icon(Icons.chevron_right_rounded, color: Colors.grey, size: 20),
                  ]),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
