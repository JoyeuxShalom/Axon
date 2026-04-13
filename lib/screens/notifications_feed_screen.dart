import 'package:flutter/material.dart';
import 'dart:ui';
import '../axon_theme.dart';

class NotificationsFeedScreen extends StatelessWidget {
  final VoidCallback? onBack;
  const NotificationsFeedScreen({super.key, this.onBack});

  static const routeName = '/notifications-feed';

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_rounded, color: AxonColors.heading),
            onPressed: onBack ??
                () {
                  if (Navigator.of(context).canPop()) {
                    Navigator.of(context).pop();
                  }
                },
          ),
          title: const Text('Notifications',
              style: TextStyle(
                  fontWeight: FontWeight.w900,
                  fontSize: 20,
                  color: AxonColors.heading)),
          centerTitle: true,
          actions: [
            IconButton(
              icon: const Icon(Icons.check_box_outlined, color: AxonColors.heading),
              onPressed: () {},
            ),
            const SizedBox(width: 8),
          ],
          bottom: const TabBar(
            indicatorColor: AxonColors.primaryRed,
            indicatorSize: TabBarIndicatorSize.label,
            labelColor: AxonColors.navy,
            unselectedLabelColor: AxonColors.bodyGrey,
            labelStyle: TextStyle(fontWeight: FontWeight.w800, fontSize: 13),
            tabs: [
              Tab(text: 'All'),
              Tab(text: 'Health'),
              Tab(text: 'System'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _buildNotificationList(),
            _buildNotificationList(filter: 'Health'),
            _buildNotificationList(filter: 'System'),
          ],
        ),
      ),
    );
  }

  Widget _buildNotificationList({String? filter}) {
    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
      children: [
        const Text('Today',
            style: TextStyle(
                fontWeight: FontWeight.w800,
                fontSize: 16,
                color: AxonColors.heading)),
        const SizedBox(height: 16),
        const _NotificationFeedTile(
          icon: Icons.monitor_heart_rounded,
          color: Colors.red,
          title: 'High Heart Rate Detected',
          subtitle:
              'Your resting heart rate is 105 bpm. Please sit down and try deep breathing exercises.',
          time: '10m ago',
          isCritical: true,
        ),
        const _NotificationFeedTile(
          icon: Icons.medication_rounded,
          color: Colors.blueGrey,
          title: 'Medication Reminder',
          subtitle:
              'It\'s time for your morning dose of Atorvastatin. Take with water.',
          time: '2h ago',
        ),
        const SizedBox(height: 32),
        const Text('Yesterday',
            style: TextStyle(
                fontWeight: FontWeight.w800,
                fontSize: 16,
                color: AxonColors.heading)),
        const SizedBox(height: 16),
        const _NotificationFeedTile(
          icon: Icons.location_on_rounded,
          color: Colors.blue,
          title: 'Daily Health Insight',
          subtitle:
              'You\'ve reached your step goal 3 days in a row! Keeping active reduces stroke risk.',
          time: 'Yesterday',
        ),
        const _NotificationFeedTile(
          icon: Icons.settings_rounded,
          color: Colors.blueGrey,
          title: 'System Update',
          subtitle:
              'StrokeGuard version 2.4.0 is now live with improved blood pressure tracking.',
          time: 'Yesterday',
        ),
        const _NotificationFeedTile(
          icon: Icons.description_rounded,
          color: Colors.green,
          title: 'Weekly Health Report',
          subtitle:
              'Your weekly summary is ready. You had optimal BP readings for 6 out of 7 days.',
          time: '2 days ago',
        ),
      ],
    );
  }
}

class _NotificationFeedTile extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String title;
  final String subtitle;
  final String time;
  final bool isCritical;

  const _NotificationFeedTile({
    required this.icon,
    required this.color,
    required this.title,
    required this.subtitle,
    required this.time,
    this.isCritical = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: isCritical ? Colors.red.shade50.withOpacity(0.5) : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.black.withOpacity(0.05)),
      ),
      child: Stack(
        children: [
          if (isCritical)
            Positioned(
              left: 0,
              top: 12,
              bottom: 12,
              width: 4,
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.red,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(icon, color: color, size: 24),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            title,
                            style: const TextStyle(
                              fontWeight: FontWeight.w800,
                              fontSize: 15,
                              color: AxonColors.heading,
                            ),
                          ),
                          Text(
                            time,
                            style: TextStyle(
                              fontSize: 11,
                              color: AxonColors.bodyGrey.withOpacity(0.7),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        subtitle,
                        style: const TextStyle(
                          fontSize: 12.5,
                          color: AxonColors.bodyGrey,
                          height: 1.4,
                        ),
                      ),
                    ],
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
