import 'package:flutter/material.dart';
import '../axon_theme.dart';
import '../widgets/shared/helpers.dart';
import 'dashboard_screen.dart';

class DevicePairingScreen extends StatefulWidget {
  const DevicePairingScreen({super.key});

  static const routeName = '/device-pairing';

  @override
  State<DevicePairingScreen> createState() => _DevicePairingScreenState();
}

class _DevicePairingScreenState extends State<DevicePairingScreen> {
  bool _isSearching = true;

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) setState(() => _isSearching = false);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 20),
          onPressed: () => Navigator.of(context).maybePop(),
        ),
        title: const Text('Pair Axon Device',
            style: TextStyle(fontWeight: FontWeight.w800, fontSize: 18)),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const SizedBox(height: 40),
            Center(
              child: Stack(
                alignment: Alignment.center,
                children: [
                  if (_isSearching)
                    const SizedBox(
                      width: 200,
                      height: 200,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: AxonColors.primaryRed,
                      ),
                    ),
                  Container(
                    width: 140,
                    height: 140,
                    decoration: BoxDecoration(
                      color: AxonColors.iconPinkBg,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.watch_rounded,
                        size: 64, color: AxonColors.primaryRed),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 40),
            Text(
              _isSearching ? 'Searching for devices...' : 'Devices Found',
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 12),
            const Text(
              'Make sure your AXON Band is turned on and nearby.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey, height: 1.4),
            ),
            const SizedBox(height: 40),
            if (!_isSearching)
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  border: Border.all(color: AxonColors.primaryRed),
                  borderRadius: BorderRadius.circular(16),
                  color: const Color(0xFFFFF0F3),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.bluetooth_connected_rounded,
                        color: AxonColors.primaryRed),
                    const SizedBox(width: 16),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('AXON Band Pro v2',
                              style: TextStyle(fontWeight: FontWeight.w800)),
                          Text('ID: #8821-X',
                              style: TextStyle(fontSize: 12, color: Colors.grey)),
                        ],
                      ),
                    ),
                    TextButton(
                      onPressed: () => Navigator.pushReplacementNamed(
                          context, DashboardScreen.routeName),
                      child: const Text('PAIR NOW',
                          style: TextStyle(fontWeight: FontWeight.w900)),
                    )
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
