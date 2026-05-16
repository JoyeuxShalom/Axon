import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:provider/provider.dart';
import '../../services/api_service.dart';
import '../../axon_theme.dart';
import '../shared/helpers.dart';
import '../../screens/login_screen.dart';
import '../../screens/device_pairing_screen.dart';
import '../../screens/device_settings_screen.dart';
import '../../screens/hospital_tracker_screen.dart';
import '../../screens/add_new_contact_screen.dart';
import '../../screens/notifications_feed_screen.dart';
import '../../screens/notification_settings_screen.dart';

import 'package:camera/camera.dart';
import 'medical_history_popup.dart';

class ProfileSettingsTab extends StatefulWidget {
  const ProfileSettingsTab({super.key});

  @override
  State<ProfileSettingsTab> createState() => _ProfileSettingsTabState();
}

class _ProfileSettingsTabState extends State<ProfileSettingsTab> {
  String _bloodType = 'O+';
  String _userName = 'Loading...';
  String _medicalId = '...';
  bool _isLoading = true;
  
  // Security States
  bool _isPinActive = false;
  bool _isPatternActive = false;
  bool _isFaceIdActive = false;
  bool _isFingerprintActive = true;
  bool _isPasswordActive = true;

  @override
  void initState() {
    super.initState();
    _fetchProfile();
  }

  Future<void> _fetchProfile() async {
    try {
      final api = Provider.of<ApiService>(context, listen: false);
      final res = await api.getProfile();
      if (res.statusCode == 200) {
        setState(() {
          _userName = res.data['name'] ?? 'User';
          _medicalId = '#H-${(res.data['uid'] ?? '0000').toString().substring(0, 5).toUpperCase()}';
          _isLoading = false;
        });
      }
    } catch (e) {
      print('Error fetching profile: $e');
      setState(() => _isLoading = false);
    }
  }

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
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        const CircleAvatar(
                          radius: 38,
                          backgroundColor: Color(0xFFE7ECEF),
                          child: Icon(Icons.person,
                              size: 42, color: AxonColors.heading),
                        ),
                        SizedBox(height: 10),
                        Text(
                          _userName,
                          style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w800,
                              color: AxonColors.heading),
                        ),
                        const SizedBox(height: 4),
                        Text('Medical ID: $_medicalId',
                            style: const TextStyle(color: AxonColors.bodyGrey)),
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
                    onTap: () => _showAddContactSheet(context),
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
              onPressed: () async {
                await FirebaseAuth.instance.signOut();
                if (mounted) {
                  Navigator.pushNamedAndRemoveUntil(
                    context,
                    LoginScreen.routeName,
                    (route) => false,
                  );
                }
              },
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
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Privacy & Security',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w800,
                color: AxonColors.heading,
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'Secure your account with multiple layers',
              style: TextStyle(color: AxonColors.bodyGrey, fontSize: 13),
            ),
            const SizedBox(height: 24),
            _securityTile(
              icon: Icons.dialpad_rounded,
              title: 'PIN',
              status: _isPinActive ? 'Active' : 'Not set',
              isActive: _isPinActive,
              onPressed: () => _showPinSetup(context),
            ),
            _securityTile(
              icon: Icons.lock_outline_rounded,
              title: 'Password',
              status: _isPasswordActive ? 'Active' : 'Not set',
              isActive: _isPasswordActive,
              onPressed: () {},
            ),
            _securityTile(
              icon: Icons.grid_view_rounded,
              title: 'Pattern',
              status: _isPatternActive ? 'Active' : 'Not set',
              isActive: _isPatternActive,
              onPressed: () => _showPatternSetup(context),
            ),
            _securityTile(
              icon: Icons.fingerprint_rounded,
              title: 'Fingerprint',
              status: _isFingerprintActive ? 'Active' : 'Not set',
              isActive: _isFingerprintActive,
              onPressed: () => _showBiometricSetup(context, 'Fingerprint'),
            ),
            _securityTile(
              icon: Icons.face_rounded,
              title: 'FaceID',
              status: _isFaceIdActive ? 'Active' : 'Not set',
              isActive: _isFaceIdActive,
              onPressed: () => _showBiometricSetup(context, 'FaceID'),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Close', style: TextStyle(color: AxonColors.bodyGrey)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showPinSetup(BuildContext context) {
    String currentPin = '';
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => StatefulBuilder(
        builder: (context, setSheetState) => Container(
          height: MediaQuery.of(context).size.height * 0.7,
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
          ),
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              const Text('Set Security PIN', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
              const SizedBox(height: 8),
              const Text('Enter a 4-digit code to protect your records', style: TextStyle(color: Colors.grey)),
              const SizedBox(height: 40),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(4, (index) => Container(
                  margin: const EdgeInsets.symmetric(horizontal: 8),
                  width: 16,
                  height: 16,
                  decoration: BoxDecoration(
                    color: index < currentPin.length ? AxonColors.primaryRed : Colors.grey[200],
                    shape: BoxShape.circle,
                    border: Border.all(color: index < currentPin.length ? AxonColors.primaryRed : Colors.grey[300]!),
                  ),
                )),
              ),
              const Spacer(),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  childAspectRatio: 1.5,
                ),
                itemCount: 12,
                itemBuilder: (context, index) {
                  if (index == 9) return const SizedBox();
                  if (index == 11) {
                    return IconButton(
                      onPressed: () => setSheetState(() { if (currentPin.isNotEmpty) currentPin = currentPin.substring(0, currentPin.length - 1); }),
                      icon: const Icon(Icons.backspace_outlined),
                    );
                  }
                  final num = index == 10 ? 0 : index + 1;
                  return InkWell(
                    onTap: () {
                      if (currentPin.length < 4) {
                        setSheetState(() => currentPin += num.toString());
                        if (currentPin.length == 4) {
                          Future.delayed(const Duration(milliseconds: 300), () {
                            setState(() => _isPinActive = true);
                            Navigator.pop(context);
                            _showStatusSnackBar(context, 'Security PIN set successfully!');
                          });
                        }
                      }
                    },
                    child: Center(child: Text('$num', style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold))),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showPatternSetup(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        height: MediaQuery.of(context).size.height * 0.6,
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const Text('Draw Pattern', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
            const SizedBox(height: 8),
            const Text('Connect at least 4 dots to set your pattern', style: TextStyle(color: Colors.grey)),
            const Spacer(),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(color: const Color(0xFFF7F9FB), borderRadius: BorderRadius.circular(20)),
              child: GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 3, mainAxisSpacing: 30, crossAxisSpacing: 30),
                itemCount: 9,
                itemBuilder: (context, index) => Container(
                  decoration: BoxDecoration(color: Colors.white, shape: BoxShape.circle, border: Border.all(color: Colors.grey[300]!)),
                  child: Center(child: Container(width: 8, height: 8, decoration: const BoxDecoration(color: Colors.grey, shape: BoxShape.circle))),
                ),
              ),
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: axonPrimaryButtonStyle(),
                onPressed: () {
                  setState(() => _isPatternActive = true);
                  Navigator.pop(context);
                  _showStatusSnackBar(context, 'Security Pattern active!');
                },
                child: const Text('Save Pattern'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showBiometricSetup(BuildContext context, String type) {
    bool isScanning = false;

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      isDismissible: !isScanning,
      builder: (context) => StatefulBuilder(
        builder: (context, setSheetState) => Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
          ),
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (isScanning && type == 'FaceID') ...[
                const FaceScanPreview(),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: axonPrimaryButtonStyle(),
                    onPressed: () {
                      setState(() => _isFaceIdActive = true);
                      Navigator.pop(context);
                      _showStatusSnackBar(context, 'FaceID enabled successfully!');
                    },
                    child: const Text('Complete Scan'),
                  ),
                ),
              ] else if (isScanning && type == 'Fingerprint') ...[
                const SizedBox(height: 20),
                const SizedBox(
                  width: 80,
                  height: 80,
                  child: CircularProgressIndicator(strokeWidth: 3, color: AxonColors.primaryRed),
                ),
                const SizedBox(height: 32),
                const Text('Scanning Fingerprint...', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
                const SizedBox(height: 40),
              ] else ...[
                Icon(type == 'FaceID' ? Icons.face_rounded : Icons.fingerprint_rounded, size: 64, color: AxonColors.primaryRed),
                const SizedBox(height: 20),
                Text('Enable $type', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
                const SizedBox(height: 8),
                Text('Use your device biometrics for faster and more secure access.', textAlign: TextAlign.center, style: TextStyle(color: Colors.grey[600])),
                const SizedBox(height: 32),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: axonPrimaryButtonStyle(),
                    onPressed: () {
                      if (type == 'FaceID') {
                        setSheetState(() => isScanning = true);
                      } else {
                        setSheetState(() => isScanning = true);
                        Future.delayed(const Duration(seconds: 2), () {
                          if (context.mounted) {
                            setState(() => _isFingerprintActive = true);
                            Navigator.pop(context);
                            _showStatusSnackBar(context, 'Fingerprint enabled!');
                          }
                        });
                      }
                    },
                    child: const Text('Agree & Enable'),
                  ),
                ),
                TextButton(onPressed: () => Navigator.pop(context), child: const Text('Maybe Later', style: TextStyle(color: Colors.grey))),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _securityTile({
    required IconData icon,
    required String title,
    required String status,
    required bool isActive,
    required VoidCallback onPressed,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFF7F9FB),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE8EEF3)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: const BoxDecoration(
              color: Color(0xFFEDF1F5),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: const Color(0xFF5C7285), size: 22),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 15,
                    color: AxonColors.heading,
                  ),
                ),
                const SizedBox(height: 2),
                Row(
                  children: [
                    Container(
                      width: 6,
                      height: 6,
                      decoration: BoxDecoration(
                        color: isActive ? Colors.blue : Colors.red,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      status,
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey[600],
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          SizedBox(
            height: 36,
            child: ElevatedButton(
              onPressed: onPressed,
              style: ElevatedButton.styleFrom(
                backgroundColor: isActive ? Colors.white : AxonColors.primaryRed,
                foregroundColor: isActive ? AxonColors.primaryRed : Colors.white,
                elevation: 0,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                  side: isActive
                      ? const BorderSide(color: AxonColors.primaryRed)
                      : BorderSide.none,
                ),
              ),
              child: Text(
                isActive ? 'Change' : 'Create',
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ],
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

  void _showAddContactSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        height: MediaQuery.of(context).size.height * 0.85,
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(child: Container(width: 40, height: 4, decoration: BoxDecoration(color: Colors.grey[300], borderRadius: BorderRadius.circular(2)))),
              const SizedBox(height: 24),
              const Text('Add Emergency Contact', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900, color: AxonColors.heading)),
              const SizedBox(height: 8),
              const Text('Add someone who should be notified first in case of an emergency.', style: TextStyle(color: Colors.grey, height: 1.4)),
              const SizedBox(height: 32),
              TextField(
                decoration: axonFieldDecoration(
                  hint: 'Full Name',
                  prefix: const Icon(Icons.person_outline_rounded),
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                decoration: axonFieldDecoration(
                  hint: 'Relationship',
                  prefix: const Icon(Icons.people_outline_rounded),
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                decoration: axonFieldDecoration(
                  hint: 'Phone Number',
                  prefix: const Icon(Icons.phone_outlined),
                ),
              ),
              const SizedBox(height: 32),
              const Text('Notification Priority', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16)),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AxonColors.fieldFill,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AxonColors.primaryRed.withOpacity(0.1)),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.priority_high_rounded, color: AxonColors.primaryRed),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('High Priority Indicator', style: TextStyle(fontWeight: FontWeight.w800)),
                          Text('System will bypass silent mode on their device.', style: TextStyle(fontSize: 11, color: Colors.grey)),
                        ],
                      ),
                    ),
                    Icon(Icons.check_circle_rounded, color: AxonColors.primaryRed),
                  ],
                ),
              ),
              const SizedBox(height: 48),
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                  _showStatusSnackBar(context, 'Contact added successfully!');
                },
                style: axonPrimaryButtonStyle(),
                child: const Text('Add Contact'),
              ),
              const SizedBox(height: 16),
              Center(
                child: TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Cancel', style: TextStyle(color: Colors.grey, fontWeight: FontWeight.w700)),
                ),
              ),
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
      backgroundColor: Colors.transparent,
      builder: (context) => StatefulBuilder(
        builder: (context, setSheetState) {
          return Container(
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(child: Container(width: 40, height: 4, decoration: BoxDecoration(color: Colors.grey[300], borderRadius: BorderRadius.circular(2)))),
                const SizedBox(height: 24),
                const Text('Select Blood Type',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900, color: AxonColors.heading)),
                const SizedBox(height: 8),
                const Text('This information is critical for emergency responders.', 
                    style: TextStyle(color: Colors.grey, fontWeight: FontWeight.w500)),
                const SizedBox(height: 32),
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 4,
                    mainAxisSpacing: 16,
                    crossAxisSpacing: 16,
                    childAspectRatio: 1,
                  ),
                  itemCount: types.length,
                  itemBuilder: (context, index) {
                    final type = types[index];
                    final isSelected = type == tempSelection;
                    return InkWell(
                      onTap: () => setSheetState(() => tempSelection = type),
                      borderRadius: BorderRadius.circular(16),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        decoration: BoxDecoration(
                          color: isSelected ? AxonColors.primaryRed : const Color(0xFFF7F9FB),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: isSelected ? AxonColors.primaryRed : const Color(0xFFE8EEF3),
                            width: 2,
                          ),
                          boxShadow: isSelected ? [
                            BoxShadow(
                              color: AxonColors.primaryRed.withOpacity(0.25),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            )
                          ] : [],
                        ),
                        child: Center(
                          child: Text(
                            type,
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w900,
                              color: isSelected ? Colors.white : AxonColors.heading,
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 40),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: axonPrimaryButtonStyle(),
                    onPressed: () {
                      setState(() {
                        _bloodType = tempSelection;
                      });
                      Navigator.pop(context);
                      _showStatusSnackBar(context, 'Blood type updated successfully!');
                    },
                    child: const Text('Save Selection'),
                  ),
                ),
                const SizedBox(height: 12),
                Center(
                  child: TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('Cancel', style: TextStyle(color: Colors.grey, fontWeight: FontWeight.w700)),
                  ),
                ),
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

  void _showStatusSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        backgroundColor: AxonColors.navy,
      ),
    );
  }
}

class FaceScanPreview extends StatefulWidget {
  const FaceScanPreview({super.key});

  @override
  State<FaceScanPreview> createState() => _FaceScanPreviewState();
}

class _FaceScanPreviewState extends State<FaceScanPreview> {
  CameraController? _controller;
  bool _isInitialized = false;

  @override
  void initState() {
    super.initState();
    _initCamera();
  }

  Future<void> _initCamera() async {
    final cameras = Provider.of<List<CameraDescription>>(context, listen: false);
    if (cameras.isEmpty) return;

    // Use front camera
    final front = cameras.firstWhere(
      (c) => c.lensDirection == CameraLensDirection.front,
      orElse: () => cameras.first,
    );

    _controller = CameraController(front, ResolutionPreset.medium, enableAudio: false);
    try {
      await _controller!.initialize();
      if (mounted) setState(() => _isInitialized = true);
    } catch (e) {
      print('Camera Error: $e');
    }
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!_isInitialized || _controller == null) {
      return const SizedBox(
        height: 250,
        child: Center(child: CircularProgressIndicator(color: AxonColors.primaryRed)),
      );
    }

    return Column(
      children: [
        const Text('Scanning Face...', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
        const SizedBox(height: 8),
        const Text('Please look directly at the camera', style: TextStyle(color: Colors.grey, fontSize: 13)),
        const SizedBox(height: 24),
        Container(
          height: 250,
          width: 250,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: AxonColors.primaryRed, width: 2),
          ),
          child: ClipOval(
            child: AspectRatio(
              aspectRatio: 1,
              child: CameraPreview(_controller!),
            ),
          ),
        ),
      ],
    );
  }
}
