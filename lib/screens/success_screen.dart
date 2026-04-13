import 'package:flutter/material.dart';
import '../axon_theme.dart';
import '../widgets/shared/helpers.dart';
import 'login_screen.dart';
import 'dashboard_screen.dart';

class SuccessScreen extends StatelessWidget {
  const SuccessScreen({super.key});

  static const routeName = '/success';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 20),
          onPressed: () => Navigator.of(context).maybePop(),
        ),
        title: const Text('StrokeGuard'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(22, 8, 22, 28),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 8),
            Center(
              child: Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: AxonColors.primaryRed.withValues(alpha: 0.25),
                      blurRadius: 28,
                      spreadRadius: 4,
                    ),
                  ],
                ),
                child: const CircleAvatar(
                  radius: 44,
                  backgroundColor: AxonColors.primaryRed,
                  child:
                      Icon(Icons.check_rounded, color: Colors.white, size: 52),
                ),
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'Success!',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.w800,
                color: AxonColors.navy,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              'Your password has been successfully updated. Your account is now secure with your new credentials.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 15,
                height: 1.5,
                color: AxonColors.bodyGrey,
              ),
            ),
            const SizedBox(height: 24),
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: AspectRatio(
                aspectRatio: 16 / 11,
                child: Image.asset(
                  'assets/images/success_hero.avif',
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => axonImageFallback(
                    title: 'Password Updated',
                    subtitle: 'Your account is now secure',
                    icon: Icons.health_and_safety_outlined,
                    colors: const [Color(0xFFEFFAF2), Color(0xFFE0F6E7)],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 28),
            ElevatedButton(
              onPressed: () => Navigator.pushNamedAndRemoveUntil(
                context,
                DashboardScreen.routeName,
                (r) => false,
              ),
              style: axonPrimaryButtonStyle(),
              child: const Text('Go to Dashboard'),
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 52,
              child: Material(
                color: AxonColors.secondaryBtnBgStrong,
                borderRadius: BorderRadius.circular(12),
                child: InkWell(
                  borderRadius: BorderRadius.circular(12),
                  onTap: () => Navigator.pushNamedAndRemoveUntil(
                    context,
                    LoginScreen.routeName,
                    (r) => false,
                  ),
                  child: const Center(
                    child: Text(
                      'Return to Login',
                      style: TextStyle(
                        color: AxonColors.primaryRed,
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
