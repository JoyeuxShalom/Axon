import 'package:flutter/material.dart';
import '../../axon_theme.dart';
import '../shared/helpers.dart';
import 'consultation_tile.dart';
import '../../screens/neurology_specialists_screen.dart';
import '../../screens/health_reports_screen.dart';
import '../../screens/alerts_history_screen.dart';
import '../../screens/live_vitals_screen.dart';
import '../../screens/emergency_alert_screen.dart';

class DoctorConsultationTab extends StatelessWidget {
  const DoctorConsultationTab({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 10, 20, 24),
      children: [
        Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [AxonColors.primaryRed, Color(0xFFFF5252)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                  color: AxonColors.primaryRed.withOpacity(0.3),
                  blurRadius: 10,
                  offset: const Offset(0, 4)),
            ],
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('How are you feeling today?',
                  style: TextStyle(
                      color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
              SizedBox(height: 8),
              Text('Access your health reports or consult a specialist instantly.',
                  style: TextStyle(
                      color: Colors.white, fontSize: 13, height: 1.4)),
            ],
          ),
        ),
        const SizedBox(height: 20),
        TextField(
          decoration: axonFieldDecoration(
            hint: 'Find a specialist or doctor...',
            prefix: const Icon(Icons.search_rounded),
          ),
        ),
        const SizedBox(height: 24),
        const Text('Explore Specialties',
            style: TextStyle(
                fontWeight: FontWeight.w800,
                fontSize: 18,
                color: AxonColors.heading)),
        const SizedBox(height: 12),
        summaryBanner(
          title: 'Consult a Specialist',
          subtitle: 'Connect with neurology or cardiology experts specialized in stroke recovery.',
          icon: Icons.medical_services_rounded,
          tone: const [Color(0xFFFFF0F3), Color(0xFFFFEBEE)],
          action: GestureDetector(
            onTap: () => Navigator.pushNamed(context, NeurologySpecialistsScreen.routeName),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              decoration: BoxDecoration(color: AxonColors.primaryRed, borderRadius: BorderRadius.circular(10)),
              child: const Text('FIND DOCTOR', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 11)),
            ),
          ),
        ),
        const SizedBox(height: 24),
        const Text('Patient Data & Alerts',
            style: TextStyle(
                fontWeight: FontWeight.w800,
                fontSize: 18,
                color: AxonColors.heading)),
        const SizedBox(height: 12),
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 1.25,
          children: [
            _dataCard(
                context,
                'Health Reports',
                'Daily vs Monthly',
                Icons.assessment_outlined,
                AxonColors.heading,
                HealthReportsScreen.routeName),
            _dataCard(
                context,
                'Alerts History',
                'Recent & Unresolved',
                Icons.notifications_active_outlined,
                Colors.orange.shade800,
                AlertsHistoryScreen.routeName),
            _dataCard(
                context,
                'Live Vitals',
                'Real-time readings',
                Icons.monitor_heart_outlined,
                AxonColors.success,
                LiveVitalsScreen.routeName),
            _dataCard(
                context,
                'Simulate Alert',
                'Trigger emergency demo',
                Icons.warning_amber_rounded,
                AxonColors.primaryRed,
                EmergencyAlertScreen.routeName),
          ],
        ),
        const SizedBox(height: 24),
        sectionCard(
          title: 'Upcoming',
          subtitle: 'Your next consultation',
          trailing: TextButton(onPressed: () {}, child: const Text('See all')),
          child: const ConsultationTile(
            doctor: 'Dr. James Wilson',
            specialty: 'Neurologist',
            time: 'Today • 10:30 AM',
            status: 'Online',
          ),
        ),
        const SizedBox(height: 12),
        sectionCard(
          title: 'Available Doctors',
          subtitle: 'Tap book to schedule',
          child: const Column(
            children: [
              ConsultationTile(
                doctor: 'Dr. Sarah Jenkins',
                specialty: 'Cardiologist',
                time: '4.9 (120 reviews)',
                status: 'Book',
              ),
              SizedBox(height: 10),
              ConsultationTile(
                doctor: 'Dr. Michael C',
                specialty: 'General Practitioner',
                time: '4.8 (99 reviews)',
                status: 'Book',
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _dataCard(BuildContext context, String title, String subtitle,
      IconData icon, Color color, String route) {
    return GestureDetector(
      onTap: () => Navigator.pushNamed(context, route),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AxonColors.borderLight),
          boxShadow: [
            BoxShadow(
                color: Colors.black.withOpacity(0.04),
                blurRadius: 10,
                offset: const Offset(0, 4)),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                  color: color.withOpacity(0.1), shape: BoxShape.circle),
              child: Icon(icon, color: color, size: 24),
            ),
            const Spacer(),
            Text(title,
                style: const TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 13,
                    color: AxonColors.heading)),
            const SizedBox(height: 2),
            Text(subtitle,
                style:
                    const TextStyle(fontSize: 10, color: AxonColors.bodyGrey)),
          ],
        ),
      ),
    );
  }
}
