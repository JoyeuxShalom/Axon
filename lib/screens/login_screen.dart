import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:url_launcher/url_launcher.dart';
import '../axon_theme.dart';
import '../widgets/shared/helpers.dart';
import 'signup_screen.dart';
import 'forgot_password_screen.dart';
import 'dashboard_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  static const routeName = '/login';

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool _obscure = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AxonColors.pageBg,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 20),
          onPressed: () => Navigator.of(context).maybePop(),
        ),
        actions: [
          TextButton(
            onPressed: () =>
                Navigator.pushNamed(context, SignUpScreen.routeName),
            child: const Text(
              'Register',
              style: TextStyle(
                color: AxonColors.primaryRed,
                fontWeight: FontWeight.w700,
                fontSize: 15,
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(22, 0, 22, 28),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: AspectRatio(
                aspectRatio: 16 / 10,
                child: Image.asset(
                  'assets/images/login_hero.avif',
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => axonImageFallback(
                    title: 'Secure Sign In',
                    subtitle: 'Protect your health account',
                    icon: Icons.local_hospital_outlined,
                    colors: const [Color(0xFFE7F6FF), Color(0xFFD8EEFF)],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 22),
            const Text(
              'Welcome to AXON',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.w800,
                color: AxonColors.navy,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              'Monitor your health metrics with AI-powered security and precision.',
              textAlign: TextAlign.center,
              style: TextStyle(
                  fontSize: 15, height: 1.45, color: AxonColors.bodyGrey),
            ),
            const SizedBox(height: 26),
            axonFieldLabel('Email Address'),
            TextField(
              keyboardType: TextInputType.emailAddress,
              decoration: axonFieldDecoration(
                hint: 'name@example.com',
                prefix: Icon(Icons.email_outlined,
                    color: Colors.blueGrey.shade400, size: 22),
              ),
            ),
            const SizedBox(height: 18),
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const Expanded(
                  child: Text(
                    'Password',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: AxonColors.heading,
                    ),
                  ),
                ),
                TextButton(
                  style: TextButton.styleFrom(
                    padding: EdgeInsets.zero,
                    minimumSize: Size.zero,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  onPressed: () => Navigator.pushNamed(
                      context, ForgotPasswordScreen.routeName),
                  child: const Text(
                    'Forgot Password?',
                    style: TextStyle(
                      color: AxonColors.primaryRed,
                      fontWeight: FontWeight.w600,
                      fontSize: 13,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            TextField(
              obscureText: _obscure,
              decoration: axonFieldDecoration(
                hint: 'Enter your password',
                prefix: Icon(Icons.lock_outline_rounded,
                    color: Colors.blueGrey.shade400, size: 22),
                suffix: IconButton(
                  onPressed: () => setState(() => _obscure = !_obscure),
                  icon: Icon(
                    _obscure
                        ? Icons.visibility_outlined
                        : Icons.visibility_off_outlined,
                    color: Colors.blueGrey.shade400,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 26),
            ElevatedButton(
              onPressed: () =>
                  Navigator.pushNamed(context, DashboardScreen.routeName),
              style: axonPrimaryButtonStyle(),
              child: const Text('Sign In'),
            ),
            const SizedBox(height: 28),
            Row(
              children: [
                Expanded(
                    child: Divider(color: Colors.grey.shade300, thickness: 1)),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Text(
                    'OR CONTINUE WITH',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: Colors.grey.shade500,
                      letterSpacing: 0.6,
                    ),
                  ),
                ),
                Expanded(
                    child: Divider(color: Colors.grey.shade300, thickness: 1)),
              ],
            ),
            const SizedBox(height: 18),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () async {
                      final Uri emailLaunchUri = Uri(
                        scheme: 'mailto',
                      );
                      try {
                        await launchUrl(emailLaunchUri);
                      } catch (e) {
                        debugPrint('Could not launch gmail: $e');
                      }
                    },
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      side: const BorderSide(color: AxonColors.borderLight),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                    ),
                    child: const Text(
                      'Google',
                      style: TextStyle(
                          fontWeight: FontWeight.w600,
                          color: AxonColors.heading),
                    ),
                  ),
                ),
                if (!kIsWeb && Platform.isIOS) ...[
                  const SizedBox(width: 12),
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () async {
                        try {
                          await launchUrl(Uri.parse('https://www.icloud.com/'));
                        } catch (e) {
                          debugPrint('Could not launch iCloud: $e');
                        }
                      },
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        side: const BorderSide(color: AxonColors.borderLight),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)),
                      ),
                      child: const Text(
                        'Apple ',
                        style: TextStyle(
                            fontWeight: FontWeight.w600,
                            color: AxonColors.heading),
                      ),
                    ),
                  ),
                ],
              ],
            ),
            const SizedBox(height: 28),
            Text.rich(
              TextSpan(
                style: TextStyle(
                    fontSize: 12, height: 1.5, color: Colors.grey.shade600),
                children: [
                  const TextSpan(text: 'By signing in, you agree to our '),
                  TextSpan(
                    text: 'Terms of Service',
                    style: const TextStyle(
                      color: AxonColors.primaryRed,
                      fontWeight: FontWeight.w600,
                      decoration: TextDecoration.underline,
                    ),
                    recognizer: TapGestureRecognizer()..onTap = () {},
                  ),
                  const TextSpan(text: ' and '),
                  TextSpan(
                    text: 'Privacy Policy',
                    style: const TextStyle(
                      color: AxonColors.primaryRed,
                      fontWeight: FontWeight.w600,
                      decoration: TextDecoration.underline,
                    ),
                    recognizer: TapGestureRecognizer()..onTap = () {},
                  ),
                  const TextSpan(text: '.'),
                ],
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
