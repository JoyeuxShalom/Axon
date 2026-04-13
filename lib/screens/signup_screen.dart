import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';
import '../axon_theme.dart';
import '../widgets/shared/helpers.dart';
import 'login_screen.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  static const routeName = '/signup';

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  bool _obscure1 = true;
  bool _obscure2 = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AxonColors.pageBg,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 20),
          onPressed: () => Navigator.of(context).maybePop(),
        ),
        title: const Text('Create Account'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(22, 8, 22, 28),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: AspectRatio(
                aspectRatio: 16 / 11,
                child: Image.asset(
                  'assets/images/signup_hero.avif',
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => axonImageFallback(
                    title: 'Create Your Profile',
                    subtitle: 'Start safer daily monitoring',
                    icon: Icons.favorite_outline,
                    colors: const [Color(0xFFFFF0F3), Color(0xFFFFE5EC)],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 22),
            const Text(
              'Join Axon',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.w800,
                color: AxonColors.navy,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              'Start your journey to better heart health today and stay protected.',
              textAlign: TextAlign.center,
              style: TextStyle(
                  fontSize: 15, height: 1.45, color: AxonColors.bodyGrey),
            ),
            const SizedBox(height: 24),
            axonFieldLabel('Full Name'),
            TextField(
              decoration: axonFieldDecoration(
                hint: 'Enter your full name',
                prefix: Icon(Icons.person_outline_rounded,
                    color: Colors.blueGrey.shade400, size: 22),
              ),
            ),
            const SizedBox(height: 18),
            axonFieldLabel('Email Address'),
            TextField(
              keyboardType: TextInputType.emailAddress,
              decoration: axonFieldDecoration(
                hint: 'email@example.com',
                prefix: Icon(Icons.email_outlined,
                    color: Colors.blueGrey.shade400, size: 22),
              ),
            ),
            const SizedBox(height: 18),
            axonFieldLabel('Password'),
            TextField(
              obscureText: _obscure1,
              decoration: axonFieldDecoration(
                hint: 'Create a strong password',
                prefix: Icon(Icons.lock_outline_rounded,
                    color: Colors.blueGrey.shade400, size: 22),
                suffix: IconButton(
                  onPressed: () => setState(() => _obscure1 = !_obscure1),
                  icon: Icon(
                    _obscure1
                        ? Icons.visibility_outlined
                        : Icons.visibility_off_outlined,
                    color: Colors.blueGrey.shade400,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 18),
            axonFieldLabel('Confirm Password'),
            TextField(
              obscureText: _obscure2,
              decoration: axonFieldDecoration(
                hint: 'Re-enter your password',
                prefix: Icon(Icons.lock_reset_rounded,
                    color: Colors.blueGrey.shade400, size: 22),
                suffix: IconButton(
                  onPressed: () => setState(() => _obscure2 = !_obscure2),
                  icon: Icon(
                    _obscure2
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
                  Navigator.pushNamed(context, LoginScreen.routeName),
              style: axonPrimaryButtonStyle(),
              child: const Text('Create Account'),
            ),
            const SizedBox(height: 20),
            Text.rich(
              TextSpan(
                style: TextStyle(fontSize: 14, color: Colors.grey.shade700),
                children: [
                  const TextSpan(text: 'Already have an account? '),
                  TextSpan(
                    text: 'Sign In',
                    style: const TextStyle(
                      color: AxonColors.primaryRed,
                      fontWeight: FontWeight.w800,
                    ),
                    recognizer: TapGestureRecognizer()
                      ..onTap = () =>
                          Navigator.pushNamed(context, LoginScreen.routeName),
                  ),
                ],
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            Text.rich(
              TextSpan(
                style: TextStyle(
                    fontSize: 11,
                    height: 1.45,
                    color: Colors.blueGrey.shade400),
                children: [
                  const TextSpan(
                      text: "By signing up, you agree to StrokeGuard's "),
                  TextSpan(
                    text: 'Terms of Service',
                    style: const TextStyle(
                      decoration: TextDecoration.underline,
                      fontWeight: FontWeight.w600,
                    ),
                    recognizer: TapGestureRecognizer()..onTap = () {},
                  ),
                  const TextSpan(text: ' and '),
                  TextSpan(
                    text: 'Privacy Policy',
                    style: const TextStyle(
                      decoration: TextDecoration.underline,
                      fontWeight: FontWeight.w600,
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
