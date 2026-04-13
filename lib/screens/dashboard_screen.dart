import 'package:flutter/material.dart';
import '../axon_theme.dart';
import '../widgets/dashboard/patient_home_tab.dart';
import '../widgets/dashboard/patient_device_status_tab.dart';
import '../widgets/dashboard/profile_settings_tab.dart';
import '../widgets/dashboard/embedded_alerts_history_tab.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  static const routeName = '/dashboard';

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _navIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AxonColors.pageBg,
      body: IndexedStack(
        index: _navIndex,
        children: [
          PatientHomeTab(onTabChange: (index) => setState(() => _navIndex = index)),
          PatientDeviceStatusTab(),
          EmbeddedAlertsHistoryTab(
            onBack: () => setState(() => _navIndex = 0),
            onTabChange: (index) => setState(() => _navIndex = index),
          ),
          ProfileSettingsTab(),

        ],
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 20,
              offset: const Offset(0, -5),
            ),
          ],
        ),
        child: BottomNavigationBar(
          currentIndex: _navIndex,
          onTap: (value) {
            setState(() => _navIndex = value);
          },
          selectedItemColor: AxonColors.primaryRed,
          unselectedItemColor: Colors.blueGrey.shade300,
          backgroundColor: Colors.white,
          elevation: 0,
          showSelectedLabels: true,
          showUnselectedLabels: true,
          selectedLabelStyle: const TextStyle(fontWeight: FontWeight.w800, fontSize: 11),
          unselectedLabelStyle: const TextStyle(fontWeight: FontWeight.w700, fontSize: 11),
          type: BottomNavigationBarType.fixed,
          items: [
            BottomNavigationBarItem(
              icon: const Icon(Icons.home_outlined),
              activeIcon: _activeIcon(Icons.home_rounded),
              label: 'HOME',
            ),
            BottomNavigationBarItem(
              icon: const Icon(Icons.show_chart_rounded),
              activeIcon: _activeIcon(Icons.show_chart_rounded),
              label: 'VITALS',
            ),
            BottomNavigationBarItem(
              icon: const Icon(Icons.notifications_none_rounded),
              activeIcon: _activeIcon(Icons.notifications_rounded),
              label: 'ALERTS',
            ),
            BottomNavigationBarItem(
              icon: const Icon(Icons.settings_outlined),
              activeIcon: _activeIcon(Icons.settings_rounded),
              label: 'SETTINGS',
            ),
          ],
        ),
      ),
    );
  }

  Widget _activeIcon(IconData icon) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      decoration: BoxDecoration(
        color: AxonColors.primaryRed.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Icon(icon, color: AxonColors.primaryRed, size: 22),
    );
  }
}
