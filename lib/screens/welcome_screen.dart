import 'package:flutter/material.dart';
import '../axon_theme.dart';
import '../widgets/shared/helpers.dart';
import 'login_screen.dart';
import 'signup_screen.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  static const routeName = '/';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AxonColors.pageBgAlt,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Stack(
                        alignment: Alignment.center,
                        children: [
                          Icon(Icons.work_outline_rounded,
                              color: AxonColors.primaryRed, size: 30),
                          Positioned(
                            top: 4,
                            child: Icon(Icons.add,
                                color: AxonColors.primaryRed, size: 14),
                          ),
                        ],
                      ),
                      const SizedBox(width: 10),
                      const Text(
                        'AXON',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w800,
                          color: AxonColors.navy,
                          letterSpacing: 1.1,
                        ),
                      ),
                    ],
                  ),
                  Material(
                    color: AxonColors.primaryRed,
                    shape: const CircleBorder(),
                    child: InkWell(
                      customBorder: const CircleBorder(),
                      onTap: () => _showInfoSheet(context),
                      child: const SizedBox(
                        width: 36,
                        height: 36,
                        child: Center(
                          child: Text(
                            'i',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                              fontStyle: FontStyle.italic,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 22),
              ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: AspectRatio(
                  aspectRatio: 1.05,
                  child: Image.asset(
                    'assets/images/welcome_hero.avif',
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => axonImageFallback(
                      title: 'AXON',
                      subtitle: 'Real-time monitoring demo',
                      icon: Icons.watch_rounded,
                      colors: const [Color(0xFFFFF5F6), Color(0xFFFFE8EC)],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 26),
              const Text(
                "Your Heart's Guardian,\nEvery Second.",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.w800,
                  height: 1.2,
                  color: AxonColors.navy,
                ),
              ),
              const SizedBox(height: 14),
              Text(
                'Professional, medical-grade monitoring for your peace of mind and proactive health management.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 15,
                  height: 1.5,
                  color: AxonColors.bodyGrey,
                ),
              ),
              const SizedBox(height: 28),
              SizedBox(
                height: 52,
                child: ElevatedButton(
                  onPressed: () =>
                      Navigator.pushNamed(context, SignUpScreen.routeName),
                  style: ElevatedButton.styleFrom(
                    elevation: 0,
                    backgroundColor: AxonColors.primaryRed,
                    foregroundColor: Colors.white,
                    minimumSize: const Size.fromHeight(52),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                    textStyle: const TextStyle(
                        fontSize: 16, fontWeight: FontWeight.w700),
                  ),
                  child: const Text('Get Started'),
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                height: 52,
                child: Material(
                  color: AxonColors.secondaryBtnBg,
                  borderRadius: BorderRadius.circular(12),
                  child: InkWell(
                    onTap: () =>
                        Navigator.pushNamed(context, LoginScreen.routeName),
                    borderRadius: BorderRadius.circular(12),
                    child: const Center(
                      child: Text(
                        'Sign In',
                        style: TextStyle(
                          color: AxonColors.primaryRed,
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 22),
              Center(
                child: _compliance(
                    Icons.check_circle_outline_rounded, 'AXON'),
              ),
              const SizedBox(height: 12),
              Center(
                child: Container(
                  width: 120,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }

  static Widget _compliance(IconData icon, String text) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 16, color: AxonColors.mutedGrey),
        const SizedBox(width: 6),
        Text(
          text,
          style: const TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.w700,
            color: AxonColors.mutedGrey,
            letterSpacing: 0.5,
          ),
        ),
      ],
    );
  }

  static void _showInfoSheet(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (ctx) => Padding(
        padding: const EdgeInsets.fromLTRB(24, 8, 24, 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'About AXON',
              style: Theme.of(ctx)
                  .textTheme
                  .titleLarge
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Text(
              'AXON helps you track SpO2, heart rate, and blood pressure with secure sign-in and a clear health dashboard.',
              style: TextStyle(
                  color: Colors.grey.shade700, height: 1.45, fontSize: 15),
            ),
          ],
        ),
      ),
    );
  }
}
