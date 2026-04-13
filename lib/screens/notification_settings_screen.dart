import 'package:flutter/material.dart';
import '../axon_theme.dart';

class NotificationSettingsScreen extends StatefulWidget {
  const NotificationSettingsScreen({super.key});

  static const routeName = '/notification-settings';

  @override
  State<NotificationSettingsScreen> createState() => _NotificationSettingsScreenState();
}

class _NotificationSettingsScreenState extends State<NotificationSettingsScreen> {
  bool _criticalAlerts = true;
  bool _dailyReminders = true;
  bool _biometricAlerts = false;
  bool _weeklyReports = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AxonColors.pageBg,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 20),
          onPressed: () => Navigator.of(context).maybePop(),
        ),
        title: const Text('Notification Settings',
            style: TextStyle(fontWeight: FontWeight.w800, fontSize: 18)),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _notifyTile(
            title: 'Critical Vitals Alerts',
            subtitle: 'Immediate alerts when vitals exceed safe ranges.',
            value: _criticalAlerts,
            onChanged: (val) => setState(() => _criticalAlerts = val),
          ),
          _notifyTile(
            title: 'Daily Medication Reminders',
            subtitle: 'Scheduled notifications for your treatment plan.',
            value: _dailyReminders,
            onChanged: (val) => setState(() => _dailyReminders = val),
          ),
          _notifyTile(
            title: 'Biometric Access Alerts',
            subtitle: 'Notify when login attempts are blocked.',
            value: _biometricAlerts,
            onChanged: (val) => setState(() => _biometricAlerts = val),
          ),
          _notifyTile(
            title: 'Weekly Health Reports',
            subtitle: 'Summary of your progress every Sunday.',
            value: _weeklyReports,
            onChanged: (val) => setState(() => _weeklyReports = val),
          ),
        ],
      ),
    );
  }

  Widget _notifyTile({
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AxonColors.borderLight),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(fontWeight: FontWeight.w700)),
                const SizedBox(height: 2),
                Text(subtitle,
                    style: const TextStyle(
                        fontSize: 12, color: AxonColors.bodyGrey)),
              ],
            ),
          ),
          Switch(
            value: value,
            activeThumbColor: AxonColors.primaryRed,
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }
}
