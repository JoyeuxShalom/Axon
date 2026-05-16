import 'dart:async';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../services/api_service.dart';
import '../widgets/shared/helpers.dart';
import '../axon_theme.dart';

class LiveVitalsScreen extends StatefulWidget {
  const LiveVitalsScreen({super.key});

  static const routeName = '/live-vitals';

  @override
  State<LiveVitalsScreen> createState() => _LiveVitalsScreenState();
}

class _LiveVitalsScreenState extends State<LiveVitalsScreen> {
  Timer? _timer;
  Map<String, dynamic>? _latestData;
  bool _isLoading = true;
  String _lastSyncedStr = 'Never';

  @override
  void initState() {
    super.initState();
    _fetchLatestVitals();
    _timer = Timer.periodic(const Duration(seconds: 5), (timer) {
      _fetchLatestVitals();
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  Future<void> _fetchLatestVitals() async {
    try {
      final api = Provider.of<ApiService>(context, listen: false);
      final user = FirebaseAuth.instance.currentUser;
      if (user == null) return;

      final res = await api.getHistory(user.uid, limit: 1);
      if (res.statusCode == 200 && (res.data as List).isNotEmpty) {
        if (mounted) {
          setState(() {
            _latestData = res.data[0];
            _lastSyncedStr = formatTimestamp(_latestData!['timestamp']);
            _isLoading = false;
          });
        }
      } else {
        if (mounted) setState(() => _isLoading = false);
      }
    } catch (e) {
      print('Error fetching live vitals: $e');
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final heartRate = _latestData?['heart_rate']?.toString() ?? '--';
    final bp = _latestData != null 
        ? '${_latestData!['systolic']}/${_latestData!['diastolic']}'
        : '--/--';
    final spo2 = _latestData?['spo2']?.toString() ?? '--';

    return Scaffold(
      backgroundColor: AxonColors.pageBgAlt,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 20),
          onPressed: () => Navigator.of(context).maybePop(),
        ),
        title: const Text('Live Vitals Monitor'),
      ),
      body: _isLoading 
        ? const Center(child: CircularProgressIndicator())
        : ListView(
            padding: const EdgeInsets.all(22),
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: AxonColors.borderLight)),
                child: Row(
                  children: [
                    Icon(Icons.watch_rounded, 
                      color: _latestData != null ? AxonColors.success : Colors.grey),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(_latestData != null ? 'Connection Active' : 'No Data Detected',
                              style: const TextStyle(
                                  fontWeight: FontWeight.w800,
                                  fontSize: 13,
                                  color: AxonColors.heading)),
                          Text('IoT Device ID: #8821-X',
                              style: TextStyle(
                                  fontSize: 11, color: Colors.grey.shade500)),
                        ],
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text('Last Synced',
                            style: TextStyle(
                                fontSize: 10,
                                color: Colors.grey.shade400,
                                fontWeight: FontWeight.w700)),
                        Text(_lastSyncedStr,
                            style: const TextStyle(
                                fontSize: 11,
                                color: AxonColors.primaryRed,
                                fontWeight: FontWeight.w800)),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: AxonColors.borderLight)),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Row(
                          children: [
                            Icon(Icons.favorite_border_rounded,
                                size: 16, color: AxonColors.primaryRed),
                            SizedBox(width: 8),
                            Text('HEART RATE',
                                style: TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w800,
                                    color: Colors.grey,
                                    letterSpacing: 0.5)),
                          ],
                        ),
                        Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 2),
                            decoration: BoxDecoration(
                                color: AxonColors.iconPinkBg,
                                borderRadius: BorderRadius.circular(4)),
                            child: const Text('LIVE',
                                style: TextStyle(
                                    color: AxonColors.primaryRed,
                                    fontSize: 10,
                                    fontWeight: FontWeight.w800))),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(heartRate,
                            style: const TextStyle(
                                fontSize: 42,
                                fontWeight: FontWeight.w800,
                                color: AxonColors.heading,
                                height: 1)),
                        const SizedBox(width: 4),
                        const Text('BPM',
                            style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w700,
                                color: Colors.grey,
                                height: 2)),
                      ],
                    ),
                    const SizedBox(height: 20),
                    Container(
                        height: 80,
                        decoration: BoxDecoration(
                            color: AxonColors.iconPinkBg,
                            borderRadius: BorderRadius.circular(8)),
                        child: Center(
                          child: Icon(Icons.show_chart_rounded, color: AxonColors.primaryRed.withOpacity(0.3), size: 40),
                        )),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: AxonColors.borderLight)),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Row(
                      children: [
                        Icon(Icons.bloodtype_outlined,
                            size: 16, color: AxonColors.primaryRed),
                        SizedBox(width: 8),
                        Text('BLOOD PRESSURE',
                            style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w800,
                                color: Colors.grey,
                                letterSpacing: 0.5)),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(bp,
                            style: const TextStyle(
                                fontSize: 32,
                                fontWeight: FontWeight.w800,
                                color: AxonColors.heading,
                                height: 1)),
                        const SizedBox(width: 4),
                        const Text('mmHg',
                            style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w700,
                                color: Colors.grey,
                                height: 1.5)),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Icon(Icons.check_circle_rounded,
                            size: 14, color: _latestData != null ? AxonColors.success : Colors.grey),
                        const SizedBox(width: 4),
                        Text(_latestData != null ? 'Normal Range' : 'Status Unknown',
                            style: TextStyle(
                                color: _latestData != null ? AxonColors.success : Colors.grey,
                                fontSize: 12,
                                fontWeight: FontWeight.w700)),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: AxonColors.borderLight)),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Row(
                      children: [
                        Icon(Icons.air_rounded,
                            size: 16, color: AxonColors.primaryRed),
                        SizedBox(width: 8),
                        Text('OXYGEN SATURATION',
                            style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w800,
                                color: Colors.grey,
                                letterSpacing: 0.5)),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(spo2,
                            style: const TextStyle(
                                fontSize: 32,
                                fontWeight: FontWeight.w800,
                                color: AxonColors.heading,
                                height: 1)),
                        const SizedBox(width: 4),
                        const Text('% SpO2',
                            style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w700,
                                color: Colors.grey,
                                height: 1.5)),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Icon(Icons.check_circle_rounded,
                            size: 14, color: _latestData != null ? AxonColors.success : Colors.grey),
                        const SizedBox(width: 4),
                        Text(_latestData != null ? 'Optimal' : 'Status Unknown',
                            style: TextStyle(
                                color: _latestData != null ? AxonColors.success : Colors.grey,
                                fontSize: 12,
                                fontWeight: FontWeight.w700)),
                      ],
                    ),
                    if (_latestData != null) ...[
                      const SizedBox(height: 16),
                      Container(
                          height: 8,
                          decoration: BoxDecoration(
                              color: AxonColors.fieldFill,
                              borderRadius: BorderRadius.circular(4)),
                          alignment: Alignment.centerLeft,
                          child: FractionallySizedBox(
                              widthFactor: (_latestData!['spo2'] ?? 0) / 100.0,
                              child: Container(
                                  decoration: BoxDecoration(
                                      color: AxonColors.primaryRed,
                                      borderRadius: BorderRadius.circular(4))))),
                    ],
                  ],
                ),
              ),
            ],
          ),
    );
  }
}
