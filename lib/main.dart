import 'package:flutter/material.dart';

import 'axon_theme.dart';
import 'screens/welcome_screen.dart';
import 'screens/login_screen.dart';
import 'screens/signup_screen.dart';
import 'screens/forgot_password_screen.dart';
import 'screens/verification_screen.dart';
import 'screens/reset_password_screen.dart';
import 'screens/success_screen.dart';
import 'screens/dashboard_screen.dart';
import 'screens/notification_settings_screen.dart';
import 'screens/notifications_feed_screen.dart';
import 'screens/neurology_specialists_screen.dart';
import 'screens/add_new_contact_screen.dart';
import 'screens/device_pairing_screen.dart';
import 'screens/device_settings_screen.dart';
import 'screens/hospital_tracker_screen.dart';
import 'screens/health_reports_screen.dart';
import 'screens/alerts_history_screen.dart';
import 'screens/live_vitals_screen.dart';
import 'screens/emergency_alert_screen.dart';
import 'screens/google_signin_screen.dart';
import 'screens/apple_signin_screen.dart';
import 'screens/alert_detail_screen.dart';
import 'screens/single_vital_detail_screen.dart';
import 'screens/activity_detail_screen.dart';




void main() {
  runApp(const AxonHealthApp());
}

class AxonHealthApp extends StatelessWidget {
  const AxonHealthApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Axon Health',
      theme: axonTheme(),
      initialRoute: WelcomeScreen.routeName,
      routes: {
        WelcomeScreen.routeName: (_) => const WelcomeScreen(),
        LoginScreen.routeName: (_) => const LoginScreen(),
        SignUpScreen.routeName: (_) => const SignUpScreen(),
        ForgotPasswordScreen.routeName: (_) => const ForgotPasswordScreen(),
        VerificationScreen.routeName: (_) => const VerificationScreen(),
        ResetPasswordScreen.routeName: (_) => const ResetPasswordScreen(),
        SuccessScreen.routeName: (_) => const SuccessScreen(),
        DashboardScreen.routeName: (_) => const DashboardScreen(),
        NotificationSettingsScreen.routeName: (_) =>
            const NotificationSettingsScreen(),
        NotificationsFeedScreen.routeName: (_) =>
            const NotificationsFeedScreen(),
        NeurologySpecialistsScreen.routeName: (_) =>
            const NeurologySpecialistsScreen(),
        AddNewContactScreen.routeName: (_) => const AddNewContactScreen(),
        DevicePairingScreen.routeName: (_) => const DevicePairingScreen(),
        DeviceSettingsScreen.routeName: (_) => const DeviceSettingsScreen(),
        HospitalTrackerScreen.routeName: (_) => const HospitalTrackerScreen(),
        HealthReportsScreen.routeName: (_) => const HealthReportsScreen(),
        AlertsHistoryScreen.routeName: (_) => const AlertsHistoryScreen(),
        LiveVitalsScreen.routeName: (_) => const LiveVitalsScreen(),
        EmergencyAlertScreen.routeName: (_) => const EmergencyAlertScreen(),
        GoogleSignInScreen.routeName: (_) => const GoogleSignInScreen(),
        AppleSignInScreen.routeName: (_) => const AppleSignInScreen(),
        AlertDetailScreen.routeName: (_) => const AlertDetailScreen(),
        SingleVitalDetailScreen.routeName: (context) {
          final args = ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;
          return SingleVitalDetailScreen(
            label: args['label'],
            value: args['value'],
            unit: args['unit'],
            color: args['color'],
            waveType: args['waveType'],
          );
        },
        ActivityDetailScreen.routeName: (_) => const ActivityDetailScreen(),


      },

    );
  }
}
