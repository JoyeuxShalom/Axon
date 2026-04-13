import 'package:flutter/material.dart';
import '../axon_theme.dart';
import '../widgets/shared/helpers.dart';

class DeviceSettingsScreen extends StatelessWidget {
  const DeviceSettingsScreen({super.key});

  static const routeName = '/device-settings';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AxonColors.pageBg,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 20),
          onPressed: () => Navigator.of(context).maybePop(),
        ),
        title: const Text('Device Settings',
            style: TextStyle(fontWeight: FontWeight.w800, fontSize: 18)),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AxonColors.borderLight),
            ),
            child: const Column(
              children: [
                CircleAvatar(
                  radius: 30,
                  backgroundColor: Color(0xFFFFF0F3),
                  child: Icon(Icons.watch_rounded,
                      color: AxonColors.primaryRed, size: 30),
                ),
                SizedBox(height: 16),
                Text('AXON Band Pro v2',
                    style: TextStyle(fontWeight: FontWeight.w800, fontSize: 18)),
                SizedBox(height: 4),
                Text('Status: Connected • 85% Battery',
                    style: TextStyle(color: Colors.green, fontWeight: FontWeight.w700)),
              ],
            ),
          ),
          const SizedBox(height: 24),
          const Text('Tracking Settings',
              style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16)),
          const SizedBox(height: 16),
          _settingSwitchTile('Heart Rate Monitor', 'Continuous background tracking', true),
          const SizedBox(height: 12),
          _settingSwitchTile('SpO2 Tracking', 'Hourly reading sync', true),
          const SizedBox(height: 12),
          _settingSwitchTile('Sleep Analysis', 'High precision mode', false),
          const SizedBox(height: 24),
          _actionTile('Troubleshooting', Icons.help_outline_rounded, Colors.blue),
          const SizedBox(height: 12),
          _actionTile('Disconnect Device', Icons.link_off_rounded, AxonColors.primaryRed),
        ],
      ),
    );
  }

  Widget _settingSwitchTile(String title, String subtitle, bool value) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AxonColors.borderLight),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 14)),
                const SizedBox(height: 2),
                Text(subtitle,
                    style: const TextStyle(fontSize: 12, color: Colors.grey)),
              ],
            ),
          ),
          Switch(
            value: value,
            onChanged: (v) {},
            activeColor: AxonColors.primaryRed,
          ),
        ],
      ),
    );
  }

  Widget _actionTile(String title, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AxonColors.borderLight),
      ),
      child: Row(
        children: [
          Icon(icon, color: color),
          const SizedBox(width: 16),
          Expanded(
            child: Text(title,
                style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 14)),
          ),
          const Icon(Icons.chevron_right_rounded, color: Colors.grey),
        ],
      ),
    );
  }
}
