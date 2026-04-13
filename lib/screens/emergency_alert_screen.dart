import 'package:flutter/material.dart';
import '../axon_theme.dart';
import '../widgets/shared/helpers.dart';

class EmergencyAlertScreen extends StatelessWidget {
  const EmergencyAlertScreen({super.key});

  static const routeName = '/emergency-alert';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.close_rounded,
              size: 24, color: AxonColors.primaryRed),
          onPressed: () => Navigator.of(context).maybePop(),
        ),
        title: const Text('EMERGENCY ALERT',
            style: TextStyle(
                color: AxonColors.primaryRed, fontWeight: FontWeight.w900, letterSpacing: 1.5)),
        centerTitle: true,
        backgroundColor: AxonColors.iconPinkBg,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 20),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [AxonColors.iconPinkBg, Colors.white],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter
                ),
              ),
              child: Column(
                children: [
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      Container(
                        width: 150,
                        height: 150,
                        decoration: BoxDecoration(
                          color: AxonColors.primaryRed.withOpacity(0.15),
                          shape: BoxShape.circle,
                        ),
                      ),
                      Container(
                        width: 120,
                        height: 120,
                        decoration: BoxDecoration(
                          color: AxonColors.primaryRed,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                                color: AxonColors.primaryRed.withOpacity(0.4),
                                blurRadius: 30,
                                spreadRadius: 10),
                          ],
                        ),
                        child: const Icon(Icons.warning_rounded,
                            color: Colors.white, size: 56),
                      ),
                    ],
                  ),
                  const SizedBox(height: 32),
                  const Text('HIGH RISK\nDETECTED',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.w900,
                          color: AxonColors.primaryRed,
                          height: 1.1)),
                  const SizedBox(height: 12),
                  const Text('Stroke risk symptoms identified from sensor data.\nImmediate action is strongly advised.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: AxonColors.heading,
                          height: 1.4)),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                              color: const Color(0xFFFFF0F3),
                              border: Border.all(
                                  color:
                                      AxonColors.primaryRed.withOpacity(0.5)),
                              borderRadius: BorderRadius.circular(16)),
                          child: const Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('BLOOD PRESSURE',
                                  style: TextStyle(
                                      fontSize: 10,
                                      fontWeight: FontWeight.w800,
                                      color: AxonColors.primaryRed)),
                              SizedBox(height: 8),
                              Text('180/110',
                                  style: TextStyle(
                                      fontSize: 22,
                                      fontWeight: FontWeight.w900,
                                      color: AxonColors.primaryRed)),
                              SizedBox(height: 2),
                              Text('CRITICAL HIGH',
                                  style: TextStyle(
                                      fontSize: 10,
                                      fontWeight: FontWeight.w800,
                                      color: AxonColors.primaryRed)),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                              color: const Color(0xFFFFF0F3),
                              border: Border.all(
                                  color:
                                      AxonColors.primaryRed.withOpacity(0.5)),
                              borderRadius: BorderRadius.circular(16)),
                          child: const Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('HEART RATE',
                                  style: TextStyle(
                                      fontSize: 10,
                                      fontWeight: FontWeight.w800,
                                      color: AxonColors.primaryRed)),
                              SizedBox(height: 8),
                              Text('110 BPM',
                                  style: TextStyle(
                                      fontSize: 22,
                                      fontWeight: FontWeight.w900,
                                      color: AxonColors.primaryRed)),
                              SizedBox(height: 2),
                              Text('TACHYCARDIA',
                                  style: TextStyle(
                                      fontSize: 10,
                                      fontWeight: FontWeight.w800,
                                      color: AxonColors.primaryRed)),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 32),
                  ElevatedButton(
                    onPressed: () => _showEmergencyDoctorDetails(context),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AxonColors.primaryRed,
                      minimumSize: const Size.fromHeight(60),
                      elevation: 8,
                      shadowColor: AxonColors.primaryRed.withOpacity(0.5),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16)),
                    ),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.call, size: 24, color: Colors.white),
                        SizedBox(width: 12),
                        Text('CALL EMERGENCY',
                            style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w800,
                                color: Colors.white)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  OutlinedButton(
                    onPressed: () => _showFamilyAndDoctorDetails(context),
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size.fromHeight(60),
                      side: const BorderSide(
                          color: AxonColors.primaryRed, width: 2),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16)),
                      backgroundColor: const Color(0xFFFFF0F3)
                    ),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.person_add_alt_1_rounded,
                            size: 20, color: AxonColors.primaryRed),
                        SizedBox(width: 12),
                        Text('NOTIFY FAMILY & DOCTOR',
                            style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w800,
                                color: AxonColors.primaryRed)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 32),
                  Container(
                    decoration: BoxDecoration(
                        border: Border.all(color: AxonColors.borderLight),
                        borderRadius: BorderRadius.circular(16)),
                    child: Column(
                      children: [
                        const Padding(
                          padding: EdgeInsets.all(12),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text('YOUR LOCATION',
                                  style: TextStyle(
                                      fontSize: 10,
                                      fontWeight: FontWeight.w800,
                                      color: Colors.grey)),
                              Text('Updating live...',
                                  style: TextStyle(
                                      fontSize: 10,
                                      fontWeight: FontWeight.w700,
                                      color: Colors.blue)),
                            ],
                          ),
                        ),
                        Container(
                            height: 120,
                            width: double.infinity,
                            color: const Color(0xFFAAD3DF),
                            child: const Icon(Icons.location_on,
                                color: AxonColors.primaryRed, size: 40)),
                        const Padding(
                          padding: EdgeInsets.all(16),
                          child: Text('725 5th Ave, New York, NY 10022',
                              style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w700,
                                  color: AxonColors.heading)),
                        )
                      ],
                    ),
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  void _showEmergencyDoctorDetails(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (_) => Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(width: 40, height: 4, decoration: BoxDecoration(color: Colors.grey.shade300, borderRadius: BorderRadius.circular(2))),
            const SizedBox(height: 24),
            const CircleAvatar(
              radius: 40,
              backgroundColor: Color(0xFFE7ECEF),
              child: Icon(Icons.person, size: 40, color: AxonColors.heading),
            ),
            const SizedBox(height: 16),
            const Text('Dr. Sarah Jenkins',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AxonColors.heading)),
            const SizedBox(height: 4),
            const Text('Lead Cardiologist • MD, FACC',
                style: TextStyle(fontSize: 14, color: AxonColors.primaryRed, fontWeight: FontWeight.w700)),
            const SizedBox(height: 24),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(16)
              ),
              child: const Column(
                children: [
                  Row(
                    children: [
                      Icon(Icons.local_hospital_rounded, color: Colors.grey),
                      SizedBox(width: 16),
                      Expanded(child: Text('Mount Sinai Hospital', style: TextStyle(fontWeight: FontWeight.w600))),
                    ],
                  ),
                  Divider(height: 24),
                  Row(
                    children: [
                      Icon(Icons.phone_rounded, color: Colors.grey),
                      SizedBox(width: 16),
                      Expanded(child: Text('+1 (555) 019-8372', style: TextStyle(fontWeight: FontWeight.w600))),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              style: axonPrimaryButtonStyle().copyWith(
                backgroundColor: WidgetStateProperty.all(Colors.green.shade600)
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.call, size: 20, color: Colors.white),
                  SizedBox(width: 8),
                  Text('Connect Now', style: TextStyle(color: Colors.white)),
                ],
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  void _showFamilyAndDoctorDetails(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (_) => Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(child: Container(width: 40, height: 4, decoration: BoxDecoration(color: Colors.grey.shade300, borderRadius: BorderRadius.circular(2)))),
            const SizedBox(height: 24),
            const Text('Emergency Contacts Notified',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AxonColors.heading)),
            const SizedBox(height: 24),
            const Text('PRIMARY DOCTOR', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w800, color: Colors.grey)),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                border: Border.all(color: AxonColors.primaryRed.withOpacity(0.3)),
                borderRadius: BorderRadius.circular(16),
                color: const Color(0xFFFFF0F3)
              ),
              child: const Row(
                children: [
                  CircleAvatar(radius: 24, backgroundColor: Colors.white, child: Icon(Icons.person, color: AxonColors.primaryRed)),
                  SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Dr. Sarah Jenkins', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16)),
                        Text('Cardiologist, MD, FACC', style: TextStyle(color: AxonColors.primaryRed, fontSize: 12, fontWeight: FontWeight.w600)),
                        SizedBox(height: 4),
                        Text('+1 (555) 019-8372', style: TextStyle(fontWeight: FontWeight.w600, color: Colors.grey, fontSize: 12)),
                      ]
                    )
                  ),
                  Icon(Icons.check_circle_rounded, color: AxonColors.primaryRed)
                ],
              ),
            ),
            const SizedBox(height: 24),
            const Text('FAMILY & GUARDIANS', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w800, color: Colors.grey)),
            const SizedBox(height: 12),
            _contactRow('Jane Doe', 'Spouse', '+1 (555) 102-9384'),
            const SizedBox(height: 12),
            _contactRow('Michael Doe', 'Son', '+1 (555) 441-2938'),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              style: axonPrimaryButtonStyle(),
              child: const Center(child: Text('Close')),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  Widget _contactRow(String name, String relation, String phone) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          CircleAvatar(radius: 20, backgroundColor: Colors.grey.shade300, child: Text(name[0], style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.grey))),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 15)),
                Text('$relation • $phone', style: const TextStyle(color: Colors.grey, fontSize: 12, fontWeight: FontWeight.w600)),
              ]
            )
          ),
          const Icon(Icons.check_circle_rounded, color: Colors.green)
        ],
      ),
    );
  }
}
