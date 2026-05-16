import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../services/api_service.dart';
import '../axon_theme.dart';
import '../widgets/shared/helpers.dart';
import 'package:url_launcher/url_launcher.dart';
import 'dart:math' as math;
import 'dart:async';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';

class EmergencyAlertScreen extends StatefulWidget {
  const EmergencyAlertScreen({super.key});

  static const routeName = '/emergency-alert';

  @override
  State<EmergencyAlertScreen> createState() => _EmergencyAlertScreenState();
}

class _EmergencyAlertScreenState extends State<EmergencyAlertScreen> with SingleTickerProviderStateMixin {
  List<dynamic> _contacts = [];
  Map<String, dynamic>? _latestTelemetry;
  String _currentAddress = "Fetching location...";
  Position? _currentPosition;
  bool _isLoading = true;
  Timer? _refreshTimer;
  late AnimationController _pulseController;
  late Animation<double> _pulseAnimation;

  @override
  void initState() {
    super.initState();
    _initData();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    )..repeat(reverse: true);
    _pulseAnimation = Tween<double>(begin: 1.0, end: 1.2).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );
    
    // Start live refresh timer
    _refreshTimer = Timer.periodic(const Duration(seconds: 3), (timer) {
      _fetchLatestTelemetry();
      _getCurrentLocation();
    });
  }

  @override
  void dispose() {
    _refreshTimer?.cancel();
    _pulseController.dispose();
    super.dispose();
  }

  Future<void> _initData() async {
    await Future.wait([
      _loadContacts(),
      _fetchLatestTelemetry(),
      _getCurrentLocation(),
    ]);
    if (mounted) setState(() => _isLoading = false);
  }

  Future<void> _getCurrentLocation() async {
    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) return;

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) return;
      }

      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high
      );

      if (mounted) {
        setState(() => _currentPosition = position);
        _getAddressFromLatLng(position);
      }
    } catch (e) {
      debugPrint('Error getting location: $e');
    }
  }

  Future<void> _getAddressFromLatLng(Position position) async {
    try {
      List<Placemark> placemarks = await placemarkFromCoordinates(
        position.latitude, 
        position.longitude
      );

      if (placemarks.isNotEmpty) {
        Placemark place = placemarks[0];
        if (mounted) {
          setState(() {
            _currentAddress = "${place.street}, ${place.locality}, ${place.postalCode}";
          });
        }
      }
    } catch (e) {
      debugPrint('Error reverse geocoding: $e');
    }
  }

  Future<void> _fetchLatestTelemetry() async {
    try {
      final api = Provider.of<ApiService>(context, listen: false);
      final user = FirebaseAuth.instance.currentUser;
      if (user != null) {
        final res = await api.getLatestTelemetry(user.uid);
        if (res.statusCode == 200) {
          setState(() {
            _latestTelemetry = res.data;
          });
        }
      }
    } catch (e) {
      debugPrint('Error fetching latest telemetry: $e');
    }
  }

  Future<void> _loadContacts() async {
    try {
      final api = Provider.of<ApiService>(context, listen: false);
      final res = await api.getEmergencyContacts();
      if (res.statusCode == 200) {
        setState(() {
          _contacts = res.data as List;
        });
      }
    } catch (e) {
      debugPrint('Error loading contacts: $e');
    }
  }

  Future<void> _launchWhatsApp(String phone, String name) async {
    final message = "EMERGENCY: SOS Alert from $name via AXON. High stroke risk detected. Please check my status now.";
    final url = "https://wa.me/${phone.replaceAll(RegExp(r'[^0-9]'), '')}?text=${Uri.encodeComponent(message)}";
    if (await canLaunchUrl(Uri.parse(url))) {
      await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
    }
  }

  Future<void> _launchSMS(String phone, String name) async {
    final message = "EMERGENCY: SOS Alert from $name via AXON. High stroke risk detected. Please check my status now.";
    final Uri smsLaunchUri = Uri(
      scheme: 'sms',
      path: phone,
      queryParameters: <String, String>{
        'body': message,
      },
    );
    await launchUrl(smsLaunchUri);
  }

  // ... (launch methods) ...

  @override
  Widget build(BuildContext context) {
    final vitals = _latestTelemetry?['vitals_snapshot'] ?? {};
    final bp = "${vitals['systolic'] ?? '--'}/${vitals['diastolic'] ?? '--'}";
    final hr = "${vitals['bpm'] ?? '--'} BPM";
    final spo2 = "${vitals['spo2'] ?? '--'}%";

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.close_rounded, size: 24, color: AxonColors.primaryRed),
          onPressed: () => Navigator.of(context).maybePop(),
        ),
        title: const Text('EMERGENCY ALERT',
            style: TextStyle(color: AxonColors.primaryRed, fontWeight: FontWeight.w900, letterSpacing: 2.0, fontSize: 16)),
        centerTitle: true,
        backgroundColor: const Color(0xFFFFF0F3),
        elevation: 0,
      ),
      body: _isLoading 
      ? const Center(child: CircularProgressIndicator(color: AxonColors.primaryRed))
      : Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFFFF0F3), Colors.white],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          children: [
            const SizedBox(height: 20),
            Center(
              child: ScaleTransition(
                scale: _pulseAnimation,
                child: Container(
                  width: 140,
                  height: 140,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AxonColors.primaryRed.withOpacity(0.1),
                    border: Border.all(color: AxonColors.primaryRed.withOpacity(0.2), width: 2),
                  ),
                  child: Center(
                      child: Container(
                        width: 100,
                        height: 100,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: AxonColors.primaryRed,
                          boxShadow: [
                            BoxShadow(
                              color: AxonColors.primaryRed.withOpacity(0.6),
                              blurRadius: 30,
                              spreadRadius: 10,
                            ),
                          ],
                        ),
                        child: const Icon(Icons.warning_amber_rounded, color: Colors.white, size: 50),
                      ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 40),
            const Text('HIGH STROKE RISK',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 34, fontWeight: FontWeight.w900, color: AxonColors.primaryRed, letterSpacing: -0.5)),
            const SizedBox(height: 12),
            const Text('Abnormal vital patterns detected.\nEmergency protocols should be initiated.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: AxonColors.heading, height: 1.4)),
            const SizedBox(height: 32),
            
            // Critical Vitals
            Row(
              children: [
                _buildVitalCard('BLOOD PRESSURE', bp, 'CRITICAL', Icons.speed_rounded),
                const SizedBox(width: 12),
                _buildVitalCard('HEART RATE', hr, 'TACHYCARDIA', Icons.favorite_rounded),
                const SizedBox(width: 12),
                _buildVitalCard('SPO2 LEVEL', spo2, 'LOW OXYGEN', Icons.bloodtype_rounded),
              ],
            ),
            const SizedBox(height: 40),
            
            // Actions
            ElevatedButton(
              onPressed: () => launchUrl(Uri.parse('tel:911')),
              style: ElevatedButton.styleFrom(
                backgroundColor: AxonColors.primaryRed,
                foregroundColor: Colors.white,
                minimumSize: const Size.fromHeight(65),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                elevation: 12,
                shadowColor: AxonColors.primaryRed.withOpacity(0.5),
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.phone_in_talk_rounded, size: 26),
                  SizedBox(width: 16),
                  Text('DIAL EMERGENCY (911)', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w900, letterSpacing: 0.5)),
                ],
              ),
            ),
            const SizedBox(height: 20),
            OutlinedButton(
              onPressed: () => _showChannelSelection(context),
              style: OutlinedButton.styleFrom(
                minimumSize: const Size.fromHeight(65),
                side: const BorderSide(color: AxonColors.primaryRed, width: 2),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                backgroundColor: Colors.white.withOpacity(0.5),
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.share_location_rounded, size: 22, color: AxonColors.primaryRed),
                  SizedBox(width: 16),
                  Text('NOTIFY CARE NETWORK', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: AxonColors.primaryRed)),
                ],
              ),
            ),
            const SizedBox(height: 40),
            _locationTrackerCard(),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildVitalCard(String label, String val, String status, IconData icon) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: AxonColors.primaryRed.withOpacity(0.15)),
          boxShadow: [
            BoxShadow(color: AxonColors.primaryRed.withOpacity(0.05), blurRadius: 20, offset: const Offset(0, 8)),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: AxonColors.primaryRed, size: 20),
            const SizedBox(height: 12),
            Text(label, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w900, color: Colors.grey, letterSpacing: 1.0)),
            const SizedBox(height: 4),
            Text(val, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: AxonColors.primaryRed)),
            const SizedBox(height: 2),
            Text(status, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w800, color: AxonColors.primaryRed)),
          ],
        ),
      ),
    );
  }

  Widget _locationTrackerCard() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.black12),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 15, offset: const Offset(0, 5)),
        ],
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: const BoxDecoration(
              color: Color(0xFFF0F4F8),
              borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
            ),
            child: Row(
              children: [
                const Icon(Icons.my_location_rounded, color: Colors.blue, size: 18),
                const SizedBox(width: 12),
                const Text('LIVE TRACKING ACTIVE', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w800, color: Colors.blue)),
                const Spacer(),
                if (_currentPosition != null)
                  Text(
                    "${_currentPosition!.latitude.toStringAsFixed(4)}, ${_currentPosition!.longitude.toStringAsFixed(4)}",
                    style: TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: Colors.blue.withOpacity(0.7)),
                  ),
                const SizedBox(width: 8),
                const CircleAvatar(radius: 4, backgroundColor: Colors.blue),
              ],
            ),
          ),
          Container(
            height: 140,
            width: double.infinity,
            color: const Color(0xFFE3F2FD),
            child: const Center(child: Icon(Icons.location_on_rounded, color: AxonColors.primaryRed, size: 48)),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Text(
              _currentAddress, 
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: AxonColors.heading),
            ),
          )
        ],
      ),
    );
  }

  void _showChannelSelection(BuildContext context) {
    if (_contacts.isEmpty) {
      showModalBottomSheet(
        context: context,
        backgroundColor: Colors.transparent,
        builder: (_) => Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
          ),
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.contact_emergency_rounded, size: 60, color: Colors.orange),
              const SizedBox(height: 24),
              const Text('Setup Required', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900)),
              const SizedBox(height: 12),
              const Text(
                'You haven\'t added any emergency contacts yet. Please add your doctor and family contacts to enable instant SOS notifications.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey, fontWeight: FontWeight.w600, height: 1.4),
              ),
              const SizedBox(height: 32),
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                  _showAddContactDialog(context);
                },
                style: axonPrimaryButtonStyle(),
                child: const Center(child: Text('Add Emergency Contacts')),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      );
      return;
    }

    final doctor = _contacts.firstWhere((c) => c['relationship'].toString().toLowerCase().contains('doctor'), orElse: () => _contacts.first);

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (_) => Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
          boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 20, spreadRadius: 5)],
        ),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(width: 40, height: 4, decoration: BoxDecoration(color: Colors.grey.shade300, borderRadius: BorderRadius.circular(2))),
            const SizedBox(height: 24),
            const Text('NOTIFY DOCTOR', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: AxonColors.heading)),
            const SizedBox(height: 8),
            Text('Direct message to ${doctor['name']}', style: const TextStyle(color: Colors.grey, fontWeight: FontWeight.w700)),
            const SizedBox(height: 32),
            _quickNotifyButton(
              context, 
              'WHATSAPP DOCTOR', 
              Icons.message_rounded, 
              const Color(0xFF25D366),
              () => _launchWhatsApp(doctor['phone'], 'User'),
            ),
            const SizedBox(height: 16),
            _quickNotifyButton(
              context, 
              'EMAIL DOCTOR', 
              Icons.email_rounded, 
              const Color(0xFFD44638),
              () => launchUrl(Uri.parse("mailto:${doctor['email'] ?? 'doctor@axon.com'}?subject=EMERGENCY SOS&body=High stroke risk detected.")),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _quickNotifyButton(BuildContext context, String label, IconData icon, Color color, VoidCallback onTap) {
    return ElevatedButton(
      onPressed: () {
        Navigator.pop(context);
        onTap();
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        foregroundColor: Colors.white,
        minimumSize: const Size.fromHeight(70),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        elevation: 0,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 28),
          const SizedBox(width: 16),
          Text(label, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900, letterSpacing: 0.5)),
        ],
      ),
    );
  }

  void _showAddContactDialog(BuildContext context) {
    final nameController = TextEditingController();
    final relationshipController = TextEditingController();
    final phoneController = TextEditingController();
    final emailController = TextEditingController();
    bool isSaving = false;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => StatefulBuilder(
        builder: (context, setModalState) => Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
          ),
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom + 32,
            left: 32,
            right: 32,
            top: 32,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Add Emergency Contact', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900)),
              const SizedBox(height: 24),
              _buildField('Full Name', nameController, Icons.person_rounded),
              const SizedBox(height: 16),
              _buildField('Relationship (e.g. Doctor, Family)', relationshipController, Icons.favorite_rounded),
              const SizedBox(height: 16),
              _buildField('Phone Number', phoneController, Icons.phone_rounded, keyboardType: TextInputType.phone),
              const SizedBox(height: 16),
              _buildField('Email Address', emailController, Icons.email_rounded, keyboardType: TextInputType.emailAddress),
              const SizedBox(height: 32),
              ElevatedButton(
                onPressed: isSaving ? null : () async {
                  if (nameController.text.isEmpty || phoneController.text.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Please fill in Name and Phone')));
                    return;
                  }
                  
                  setModalState(() => isSaving = true);
                  try {
                    final api = Provider.of<ApiService>(context, listen: false);
                    await api.addEmergencyContact({
                      'name': nameController.text,
                      'relationship': relationshipController.text,
                      'phone': phoneController.text,
                      'email': emailController.text,
                    });
                    
                    if (context.mounted) {
                      Navigator.pop(context);
                      _loadContacts();
                      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Contact Saved Successfully'), backgroundColor: Colors.green));
                    }
                  } catch (e) {
                    debugPrint('Error saving contact: $e');
                    if (context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Failed to save contact')));
                    }
                  } finally {
                    if (context.mounted) setModalState(() => isSaving = false);
                  }
                },
                style: axonPrimaryButtonStyle(),
                child: Center(
                  child: isSaving 
                  ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                  : const Text('Save Contact'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildField(String label, TextEditingController controller, IconData icon, {TextInputType? keyboardType}) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: AxonColors.primaryRed, size: 20),
        filled: true,
        fillColor: Colors.grey.shade50,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
        labelStyle: const TextStyle(fontWeight: FontWeight.w600, color: Colors.grey),
      ),
    );
  }
}
