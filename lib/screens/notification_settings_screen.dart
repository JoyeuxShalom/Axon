import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/api_service.dart';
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
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadPreferences();
  }

  Future<void> _loadPreferences() async {
    try {
      final api = Provider.of<ApiService>(context, listen: false);
      final res = await api.getNotificationPreferences();
      if (res.statusCode == 200) {
        setState(() {
          _criticalAlerts = res.data['criticalAlerts'] ?? true;
          _dailyReminders = res.data['dailyReminders'] ?? true;
          _biometricAlerts = res.data['biometricAlerts'] ?? false;
          _weeklyReports = res.data['weeklyReports'] ?? true;
          _isLoading = false;
        });
      }
    } catch (e) {
      print('Error loading preferences: $e');
      setState(() => _isLoading = false);
    }
  }

  Future<void> _updatePreference(String key, bool value) async {
    setState(() {
      if (key == 'criticalAlerts') _criticalAlerts = value;
      if (key == 'dailyReminders') _dailyReminders = value;
      if (key == 'biometricAlerts') _biometricAlerts = value;
      if (key == 'weeklyReports') _weeklyReports = value;
    });

    try {
      final api = Provider.of<ApiService>(context, listen: false);
      await api.updateNotificationPreferences({key: value});
    } catch (e) {
      print('Error updating preference: $e');
      // Optionally revert state on failure
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AxonColors.pageBgAlt,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 20),
          onPressed: () => Navigator.of(context).maybePop(),
        ),
        title: const Text('Notification Settings',
            style: TextStyle(fontWeight: FontWeight.w900, fontSize: 18)),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: _isLoading 
        ? const Center(child: CircularProgressIndicator(color: AxonColors.primaryRed))
        : ListView(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
            children: [
              // Header Illustration/Icon
              Center(
                child: Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: AxonColors.primaryRed.withOpacity(0.05),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.notifications_active_rounded, 
                    size: 48, color: AxonColors.primaryRed),
                ),
              ),
              const SizedBox(height: 16),
              const Center(
                child: Text('Customized Alerts',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: AxonColors.heading)),
              ),
              const Center(
                child: Text('Choose how you want to be notified',
                  style: TextStyle(color: Colors.grey, fontWeight: FontWeight.w500)),
              ),
              const SizedBox(height: 32),

              _sectionHeader('EMERGENCY & HEALTH'),
              const SizedBox(height: 12),
              _notifyTile(
                icon: Icons.emergency_rounded,
                iconColor: Colors.red,
                title: 'Critical Vitals Alerts',
                subtitle: 'Immediate alerts when vitals exceed safe ranges.',
                value: _criticalAlerts,
                onChanged: (val) => _updatePreference('criticalAlerts', val),
              ),
              _notifyTile(
                icon: Icons.analytics_rounded,
                iconColor: Colors.blue,
                title: 'Weekly Health Reports',
                subtitle: 'Summary of your progress every Sunday.',
                value: _weeklyReports,
                onChanged: (val) => _updatePreference('weeklyReports', val),
              ),

              const SizedBox(height: 32),
              _sectionHeader('ACCOUNT & REMINDERS'),
              const SizedBox(height: 12),
              _notifyTile(
                icon: Icons.medication_rounded,
                iconColor: Colors.orange,
                title: 'Daily Medication Reminders',
                subtitle: 'Scheduled notifications for your treatment plan.',
                value: _dailyReminders,
                onChanged: (val) => _updatePreference('dailyReminders', val),
              ),
              _notifyTile(
                icon: Icons.security_rounded,
                iconColor: Colors.teal,
                title: 'Biometric Access Alerts',
                subtitle: 'Notify when login attempts are blocked.',
                value: _biometricAlerts,
                onChanged: (val) => _updatePreference('biometricAlerts', val),
              ),
              
              const SizedBox(height: 40),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.blue.withOpacity(0.05),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.blue.withOpacity(0.1)),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.info_outline_rounded, color: Colors.blue, size: 20),
                    SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'Critical alerts will bypass silent mode to ensure your safety.',
                        style: TextStyle(fontSize: 12, color: Colors.blueGrey, fontWeight: FontWeight.w600),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
            ],
          ),
    );
  }

  Widget _sectionHeader(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 11,
        fontWeight: FontWeight.w900,
        color: Colors.grey,
        letterSpacing: 1.2,
      ),
    );
  }

  Widget _notifyTile({
    required IconData icon,
    required Color iconColor,
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AxonColors.borderLight, width: 1.5),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: iconColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: iconColor, size: 22),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(fontWeight: FontWeight.w800, color: AxonColors.heading, fontSize: 15)),
                const SizedBox(height: 2),
                Text(subtitle,
                    style: const TextStyle(
                        fontSize: 12, color: AxonColors.bodyGrey, fontWeight: FontWeight.w500, height: 1.3)),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Switch.adaptive(
            value: value,
            activeColor: AxonColors.primaryRed,
            activeTrackColor: AxonColors.primaryRed.withOpacity(0.3),
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }
}
