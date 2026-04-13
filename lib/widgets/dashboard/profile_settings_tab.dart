import 'package:flutter/material.dart';
import '../../axon_theme.dart';
import '../shared/helpers.dart';
import '../../screens/login_screen.dart';
import '../../screens/device_pairing_screen.dart';
import '../../screens/device_settings_screen.dart';
import '../../screens/hospital_tracker_screen.dart';
import '../../screens/add_new_contact_screen.dart';
import '../../screens/notifications_feed_screen.dart';
import '../../screens/notification_settings_screen.dart';

import 'medical_history_popup.dart';

class ProfileSettingsTab extends StatefulWidget {
  const ProfileSettingsTab({super.key});

  @override
  State<ProfileSettingsTab> createState() => _ProfileSettingsTabState();
}

class _ProfileSettingsTabState extends State<ProfileSettingsTab> {
  String _bloodType = 'O+';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AxonColors.pageBg,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 10, 20, 24),
          children: [
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: AxonColors.borderLight),
              ),
              child: Column(
                children: [
                  const Padding(
                    padding: EdgeInsets.all(16),
                    child: Column(
                      children: [
                        CircleAvatar(
                          radius: 38,
                          backgroundColor: Color(0xFFE7ECEF),
                          child: Icon(Icons.person,
                              size: 42, color: AxonColors.heading),
                        ),
                        SizedBox(height: 10),
                        Text(
                          'Johnathan Doe',
                          style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w800,
                              color: AxonColors.heading),
                        ),
                        SizedBox(height: 4),
                        Text('Medical ID: #H-98209',
                            style: TextStyle(color: AxonColors.bodyGrey)),
                      ],
                    ),
                  ),
                  const Divider(height: 1, color: AxonColors.borderLight),
                  InkWell(
                    onTap: () => Navigator.pushNamed(
                        context, DeviceSettingsScreen.routeName),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 12),
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: const Color(0xFFFFF0F3),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Icon(Icons.watch_rounded,
                                color: AxonColors.primaryRed, size: 18),
                          ),
                          const SizedBox(width: 12),
                          const Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('AXON Band Pro',
                                    style: TextStyle(
                                        fontWeight: FontWeight.w700,
                                        color: AxonColors.heading)),
                                Text('Connected  •  85%',
                                    style: TextStyle(
                                        fontSize: 12,
                                        color: AxonColors.bodyGrey)),
                              ],
                            ),
                          ),
                          const Icon(Icons.chevron_right_rounded,
                              color: Colors.grey),
                        ],
                      ),
                    ),
                  ),
                  const Divider(height: 1, color: AxonColors.borderLight),
                  InkWell(
                    onTap: () => Navigator.pushNamed(
                        context, DevicePairingScreen.routeName),
                    borderRadius: const BorderRadius.vertical(
                        bottom: Radius.circular(14)),
                    child: const Padding(
                      padding:
                          EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.add_circle_outline_rounded,
                              color: AxonColors.primaryRed, size: 18),
                          SizedBox(width: 8),
                          Text('Add New Device',
                              style: TextStyle(
                                  fontWeight: FontWeight.w700,
                                  color: AxonColors.primaryRed)),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            sectionCard(
              title: 'Medical Information',
              subtitle: 'Manage your health profile',
              child: Column(
                children: [
                  _settingsTile(
                    icon: Icons.bloodtype_outlined,
                    title: 'Blood Type',
                    value: _bloodType,
                    onTap: () => _showBloodTypeSheet(context),
                  ),
                  _settingsTile(
                    icon: Icons.history_edu_rounded,
                    title: 'Medical History',
                    value: 'Stroke',
                    onTap: () => showMedicalHistoryPopup(context),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            sectionCard(
              title: 'Preferences',
              subtitle: 'App and alert settings',
              child: Column(
                children: [
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: const Icon(Icons.notifications_active_outlined),
                    title: const Text('Notifications'),
                    subtitle:
                        const Text('View alerts, reminders, and activity'),
                    trailing: const Icon(Icons.chevron_right_rounded),
                    onTap: () => Navigator.pushNamed(
                        context, NotificationsFeedScreen.routeName),
                  ),
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: const Icon(Icons.tune_rounded),
                    title: const Text('Notification Settings'),
                    subtitle: const Text('Critical alerts, reminders, reports'),
                    trailing: const Icon(Icons.chevron_right_rounded),
                    onTap: () => Navigator.pushNamed(
                        context, NotificationSettingsScreen.routeName),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            sectionCard(
              title: 'Emergency & Network',
              subtitle: 'Support setup safely',
              child: Column(
                children: [
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: const Icon(Icons.emergency_outlined),
                    title: const Text('Nearest Stroke Centers'),
                    subtitle: const Text('Live hospital map integration'),
                    trailing: const Icon(Icons.chevron_right_rounded),
                    onTap: () => Navigator.pushNamed(
                        context, HospitalTrackerScreen.routeName),
                  ),
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: const Icon(Icons.person_add_alt_1_outlined),
                    title: const Text('Add Emergency Contact'),
                    subtitle: const Text('Primary responders logic'),
                    trailing: const Icon(Icons.chevron_right_rounded),
                    onTap: () => Navigator.pushNamed(
                        context, AddNewContactScreen.routeName),
                  ),
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: const Icon(Icons.lock_outline_rounded),
                    title: const Text('Privacy & Security'),
                    subtitle: const Text('Manage your account protection'),
                    trailing: const Icon(Icons.chevron_right_rounded),
                    onTap: () => _showPrivacySheet(context),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () => Navigator.pushNamedAndRemoveUntil(
                context,
                LoginScreen.routeName,
                (route) => false,
              ),
              style: axonPrimaryButtonStyle(),
              child: const Text('Sign Out'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _settingsTile({
    required IconData icon,
    required String title,
    required String value,
    VoidCallback? onTap,
  }) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Icon(icon),
      title: Text(title),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(value, style: const TextStyle(fontWeight: FontWeight.w700)),
          if (onTap != null) ...[
            const SizedBox(width: 8),
            const Icon(Icons.chevron_right_rounded, color: Colors.grey),
          ]
        ],
      ),
      onTap: onTap,
    );
  }

  void _showPrivacySheet(BuildContext context) {
    bool isE2eEnabled = true;
    bool isBiometricEnabled = false;
    bool isHipaaEnabled = true;

    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (_) => StatefulBuilder(
        builder: (BuildContext context, StateSetter setSheetState) {
          return Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: const BoxDecoration(
                        color: Color(0xFFF0F4F8),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.lock_rounded, color: AxonColors.heading),
                    ),
                    const SizedBox(width: 16),
                    const Text('Privacy & Security',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  ],
                ),
                const SizedBox(height: 24),
                _switchRow(
                  icon: Icons.check_circle,
                  title: 'End-to-End Encryption',
                  subtitle: 'Securely encrypt records locally.',
                  value: isE2eEnabled,
                  onChanged: (val) => setSheetState(() => isE2eEnabled = val),
                ),
                const SizedBox(height: 12),
                _switchRow(
                  icon: Icons.fingerprint,
                  title: 'Biometric Login',
                  subtitle: 'Use FaceID/Fingerprint for access.',
                  value: isBiometricEnabled,
                  onChanged: (val) => setSheetState(() => isBiometricEnabled = val),
                ),
                const SizedBox(height: 12),
                _switchRow(
                  icon: Icons.security,
                  title: 'HIPAA Standard Guard',
                  subtitle: 'Enable strict medical data compliance.',
                  value: isHipaaEnabled,
                  onChanged: (val) => setSheetState(() => isHipaaEnabled = val),
                ),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: axonPrimaryButtonStyle(),
                    onPressed: () => Navigator.pop(context),
                    child: const Text('Save & Close'),
                  ),
                )
              ],
            ),
          );
        },
      ),
    );
  }

  void _showMedicalHistorySheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (_) => DefaultTabController(
        length: 3,
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Medical History',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              const SizedBox(height: 16),
              const TabBar(
                labelColor: AxonColors.primaryRed,
                unselectedLabelColor: Colors.grey,
                indicatorColor: AxonColors.primaryRed,
                tabs: [
                  Tab(text: 'Daily'),
                  Tab(text: 'Weekly'),
                  Tab(text: 'Monthly'),
                ],
              ),
              const SizedBox(height: 16),
              SizedBox(
                height: 220,
                child: TabBarView(
                  children: [
                    ListView(
                      children: [
                        _infoRow(Icons.timeline, '08:00 AM', 'Morning Vitals Check: Stable'),
                        const SizedBox(height: 16),
                        _infoRow(Icons.timeline, '12:30 PM', 'Medication taken: 50mg Losartan'),
                        const SizedBox(height: 16),
                        _infoRow(Icons.timeline, '03:15 PM', 'Slight blood pressure spike recorded'),
                      ],
                    ),
                    ListView(
                      children: [
                        _infoRow(Icons.timeline, 'Monday', 'Elevated Heart Rate detected (110 bpm)'),
                        const SizedBox(height: 16),
                        _infoRow(Icons.timeline, 'Wednesday', 'Routine checkup completed'),
                      ],
                    ),
                    ListView(
                      children: [
                        _infoRow(Icons.timeline, 'January', 'Initial Diagnosis: Hypertension'),
                        const SizedBox(height: 16),
                        _infoRow(Icons.timeline, 'February', 'Stable vitals, diet adjusted'),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: axonPrimaryButtonStyle(),
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Close'),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  void _showAllergiesSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (_) => Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Known Allergies',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AxonColors.primaryRed)),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: const Color(0xFFFFF0F3), borderRadius: BorderRadius.circular(12)),
              child: const Row(
                children: [
                  Icon(Icons.warning_amber_rounded, color: AxonColors.primaryRed),
                  SizedBox(width: 16),
                  Expanded(child: Text('Penicillin', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600))),
                  Text('Severe', style: TextStyle(color: AxonColors.primaryRed, fontWeight: FontWeight.w800)),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: Colors.grey.shade100, borderRadius: BorderRadius.circular(12)),
              child: const Row(
                children: [
                  Icon(Icons.warning_amber_rounded, color: Colors.orange),
                  SizedBox(width: 16),
                  Expanded(child: Text('Peanuts', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600))),
                  Text('Moderate', style: TextStyle(color: Colors.orange, fontWeight: FontWeight.w800)),
                ],
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: axonPrimaryButtonStyle(),
                onPressed: () => Navigator.pop(context),
                child: const Text('Close'),
              ),
            )
          ],
        ),
      ),
    );
  }

  void _showBloodTypeSheet(BuildContext context) {
    String tempSelection = _bloodType;
    final types = ['A+', 'A-', 'B+', 'B-', 'AB+', 'AB-', 'O+', 'O-'];

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (_) => StatefulBuilder(
        builder: (context, setSheetState) {
          return Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Select Blood Type',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                const SizedBox(height: 24),
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: types.map((type) {
                    final isSelected = type == tempSelection;
                    return InkWell(
                      onTap: () => setSheetState(() => tempSelection = type),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                        decoration: BoxDecoration(
                          color: isSelected ? AxonColors.primaryRed : Colors.white,
                          border: Border.all(color: isSelected ? AxonColors.primaryRed : Colors.grey.shade300),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          type,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: isSelected ? Colors.white : Colors.black87,
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 32),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: axonPrimaryButtonStyle(),
                    onPressed: () {
                      setState(() {
                        _bloodType = tempSelection;
                      });
                      Navigator.pop(context);
                    },
                    child: const Text('Save'),
                  ),
                )
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _infoRow(IconData icon, String title, String subtitle) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: AxonColors.primaryRed, size: 20),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
              const SizedBox(height: 2),
              Text(subtitle, style: const TextStyle(color: Colors.grey, fontSize: 13, height: 1.4)),
            ],
          ),
        ),
      ],
    );
  }

  Widget _switchRow({
    required IconData icon,
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Icon(icon, color: AxonColors.primaryRed, size: 22),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
              const SizedBox(height: 2),
              Text(subtitle, style: const TextStyle(color: Colors.grey, fontSize: 12, height: 1.4)),
            ],
          ),
        ),
        Switch(
          value: value,
          onChanged: onChanged,
          activeColor: AxonColors.primaryRed,
        ),
      ],
    );
  }
}
