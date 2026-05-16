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
import 'package:provider/provider.dart';
import '../services/api_service.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  static const routeName = '/login';

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _isLoading = false;
  bool _obscure = true;

  Future<void> _handleLogin() async {
    if (_emailController.text.trim().isEmpty || _passwordController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter both email and password')),
      );
      return;
    }

    setState(() => _isLoading = true);
    try {
      final api = Provider.of<ApiService>(context, listen: false);
      
      final res = await api.login(
        _emailController.text.trim(),
        _passwordController.text.trim(),
      );

      if (res.statusCode == 200 || res.statusCode == 201) {
        final customToken = res.data['customToken'];
        await FirebaseAuth.instance.signInWithCustomToken(customToken);

        if (mounted) {
          // Instead of going home, show OTP modal
          _showOtpModal(context, _emailController.text.trim());
        }
      } else {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(res.data['message'] ?? 'Login failed')),
          );
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e')),
        );
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  void _showOtpModal(BuildContext context, String email) {
    final List<TextEditingController> controllers = List.generate(4, (_) => TextEditingController());
    final List<FocusNode> focusNodes = List.generate(4, (_) => FocusNode());
    bool isVerifying = false;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => StatefulBuilder(
        builder: (context, setModalState) {
          return Container(
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
            ),
            padding: EdgeInsets.only(
              bottom: MediaQuery.of(context).viewInsets.bottom + 32,
              top: 32,
              left: 24,
              right: 24,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(width: 40, height: 4, decoration: BoxDecoration(color: Colors.grey[300], borderRadius: BorderRadius.circular(2))),
                const SizedBox(height: 32),
                const Icon(Icons.mark_email_read_outlined, size: 64, color: AxonColors.primaryRed),
                const SizedBox(height: 24),
                const Text('Verify Your Email', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900, color: AxonColors.heading)),
                const SizedBox(height: 12),
                Text.rich(
                  TextSpan(
                    text: 'We have sent a 4-digit code to ',
                    style: TextStyle(color: Colors.grey[600], height: 1.5, fontWeight: FontWeight.w500),
                    children: [
                      TextSpan(text: email, style: const TextStyle(color: AxonColors.heading, fontWeight: FontWeight.w800)),
                    ],
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 40),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: List.generate(4, (index) {
                    return SizedBox(
                      width: 60,
                      child: TextField(
                        controller: controllers[index],
                        focusNode: focusNodes[index],
                        textAlign: TextAlign.center,
                        keyboardType: TextInputType.number,
                        maxLength: 1,
                        style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w900, color: AxonColors.heading),
                        decoration: InputDecoration(
                          counterText: "",
                          filled: true,
                          fillColor: const Color(0xFFF5F7F9),
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
                          focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: const BorderSide(color: AxonColors.primaryRed, width: 2)),
                        ),
                        onChanged: (value) {
                          if (value.isNotEmpty && index < 3) {
                            focusNodes[index + 1].requestFocus();
                          } else if (value.isEmpty && index > 0) {
                            focusNodes[index - 1].requestFocus();
                          }
                        },
                      ),
                    );
                  }),
                ),
                const SizedBox(height: 40),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: isVerifying ? null : () async {
                      setModalState(() => isVerifying = true);
                      
                      // Simulate verification delay
                      await Future.delayed(const Duration(seconds: 1));
                      
                      if (mounted) {
                        Navigator.pop(context); // Close modal
                        Navigator.pushReplacementNamed(context, DashboardScreen.routeName);
                      }
                    },
                    style: axonPrimaryButtonStyle(),
                    child: isVerifying 
                      ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                      : const Text('Verify & Login'),
                  ),
                ),
                const SizedBox(height: 20),
                TextButton(
                  onPressed: () {},
                  child: const Text('Resend Code', style: TextStyle(color: AxonColors.primaryRed, fontWeight: FontWeight.w700)),
                ),
              ],
            ),
          );
        }
      ),
    );
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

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
              controller: _emailController,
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
              controller: _passwordController,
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
              onPressed: _isLoading ? null : _handleLogin,
              style: axonPrimaryButtonStyle(),
              child: _isLoading 
                ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                : const Text('Sign In'),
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
