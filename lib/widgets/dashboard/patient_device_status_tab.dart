import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../../axon_theme.dart';
import 'package:provider/provider.dart';
import '../../services/api_service.dart';
import 'package:firebase_auth/firebase_auth.dart';

class PatientDeviceStatusTab extends StatefulWidget {
  const PatientDeviceStatusTab({super.key});

  @override
  State<PatientDeviceStatusTab> createState() => _PatientDeviceStatusTabState();
}

class _PatientDeviceStatusTabState extends State<PatientDeviceStatusTab>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  String _patientName = 'Loading...';
  String _patientId = '---';

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat();
    _loadPatientData();
  }

  Future<void> _loadPatientData() async {
    try {
      final api = Provider.of<ApiService>(context, listen: false);
      final res = await api.getProfile();
      if (res.statusCode == 200) {
        setState(() {
          _patientName = res.data['name'] ?? 'Patient';
          // Use UID as ID fallback or take it from profile if exists
          _patientId = '#${FirebaseAuth.instance.currentUser?.uid.substring(0, 6).toUpperCase() ?? "0000"}';
        });
      }
    } catch (e) {
      debugPrint('Error loading patient data: $e');
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AxonColors.pageBgAlt,
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                children: [
                  const Icon(Icons.monitor_heart_rounded, color: AxonColors.heading, size: 28),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'LIVE MONITOR',
                        style: TextStyle(
                          color: AxonColors.heading,
                          fontSize: 18,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 1.5,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Patient: $_patientName | ID: $_patientId',
                        style: TextStyle(
                          color: AxonColors.bodyGrey.withOpacity(0.7),
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.red.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: Colors.red.withOpacity(0.5)),
                    ),
                    child: const Row(
                      children: [
                        CircleAvatar(radius: 4, backgroundColor: Colors.red),
                        SizedBox(width: 8),
                        Text('LIVE',
                            style: TextStyle(
                                color: Colors.red,
                                fontWeight: FontWeight.w900,
                                fontSize: 10)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            
            Expanded(
              child: Stack(
                children: [
                  // Oscilloscope Gridlines
                  const Positioned.fill(child: OscilloscopeGrid()),
                  
                  // Waveforms and Data
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Column(
                      children: [
                        _buildMonitorRow(
                          label: '$_patientName - ECG',
                          value: '72',
                          unit: 'BPM',
                          color: const Color(0xFF2E7D32),
                          waveType: WaveType.ecg,
                        ),
                        const Divider(color: Colors.black12, height: 1),
                        _buildMonitorRow(
                          label: '$_patientName - SpO2',
                          value: '98',
                          unit: '%',
                          color: const Color(0xFFB8860B),
                          waveType: WaveType.pleth,
                        ),
                        const Divider(color: Colors.black12, height: 1),
                        _buildMonitorRow(
                          label: '$_patientName - BP',
                          value: '120/80',
                          unit: 'mmHg',
                          color: AxonColors.primaryRed,
                          waveType: WaveType.bp,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            
            // Footer Info
            Container(
              padding: const EdgeInsets.all(16),
              color: AxonColors.cardGreyBg,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _statusItem(context, 'DEVICE', 'AXON-PRO-1', Icons.link_rounded),
                  _statusItem(context, 'SIGNAL', 'STABLE', Icons.wifi_tethering_rounded),
                  _statusItem(context, 'BATTERY', '84%', Icons.battery_charging_full_rounded),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMonitorRow({
    required String label,
    required String value,
    required String unit,
    required Color color,
    required WaveType waveType,
  }) {
    return Expanded(
      child: Row(
        children: [
          // Waveform Area
          Expanded(
            flex: 3,
            child: AnimatedBuilder(
              animation: _controller,
              builder: (context, child) {
                return CustomPaint(
                  painter: VitalWaveformPainter(
                    animationValue: _controller.value,
                    color: color,
                    type: waveType,
                  ),
                  size: Size.infinite,
                );
              },
            ),
          ),
          
          // Data Area
          Container(
            width: 150, // Increased from 120
            padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    color: color,
                    fontWeight: FontWeight.w900,
                    fontSize: 12,
                    letterSpacing: 1,
                  ),
                ),
                FittedBox( // Wrap in FittedBox to handle potential overflow
                  fit: BoxFit.scaleDown,
                  child: Text(
                    value,
                    style: TextStyle(
                      color: color,
                      fontWeight: FontWeight.w900,
                      fontSize: 28, // Reduced from 32
                      height: 1.1,
                    ),
                  ),
                ),
                Text(
                  unit,
                  style: TextStyle(
                    color: color.withOpacity(0.7),
                    fontWeight: FontWeight.w700,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _statusItem(BuildContext context, String label, String value, IconData icon) {
    return GestureDetector(
      onTap: () {
        if (label == 'DEVICE') _showDeviceDetails(context);
        if (label == 'SIGNAL') _showSignalDetails(context);
        if (label == 'BATTERY') _showBatteryDetails(context);
      },
      child: Row(
        children: [
          Icon(icon, color: AxonColors.bodyGrey, size: 14),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(label, style: TextStyle(color: AxonColors.bodyGrey.withOpacity(0.6), fontSize: 8, fontWeight: FontWeight.w900)),
              Text(value, style: const TextStyle(color: AxonColors.heading, fontSize: 10, fontWeight: FontWeight.w800)),
            ],
          ),
        ],
      ),
    );
  }

  void _showDeviceDetails(BuildContext context) {
    _showStatusPopup(
      context,
      title: 'Device Information',
      icon: Icons.developer_board_rounded,
      color: Colors.blue,
      details: [
        {'Model': 'AXON-PRO-V1'},
        {'Serial': 'AX9902-88B1-X'},
        {'Firmware': 'v2.4.1 (Stable)'},
        {'Hardware': 'Medical Grade Rev.C'},
        {'Connected via': 'Bluetooth Low Energy 5.2'},
      ],
    );
  }

  void _showSignalDetails(BuildContext context) {
    _showStatusPopup(
      context,
      title: 'Signal Stability',
      icon: Icons.wifi_tethering_rounded,
      color: Colors.green,
      details: [
        {'Status': 'Excellent'},
        {'Strength': '-42 dBm'},
        {'Frequency': '2.4 GHz'},
        {'Packet Loss': '0.001%'},
        {'Latency': '12ms'},
      ],
    );
  }

  void _showBatteryDetails(BuildContext context) {
    _showStatusPopup(
      context,
      title: 'Battery Diagnostics',
      icon: Icons.battery_charging_full_rounded,
      color: Colors.orange,
      details: [
        {'Capacity': '84% Remaining'},
        {'Health': 'Excellent (98%)'},
        {'Est. Life': '14 Hours 22 Mins'},
        {'Voltage': '3.8V'},
        {'Temperature': '28.4°C'},
      ],
    );
  }

  void _showStatusPopup(BuildContext context, {required String title, required IconData icon, required Color color, required List<Map<String, String>> details}) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(child: Container(width: 40, height: 4, decoration: BoxDecoration(color: Colors.grey[300], borderRadius: BorderRadius.circular(2)))),
            const SizedBox(height: 24),
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(16)),
                  child: Icon(icon, color: color, size: 28),
                ),
                const SizedBox(width: 16),
                Text(title, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: AxonColors.heading)),
              ],
            ),
            const SizedBox(height: 24),
            ...details.map((detail) {
              final key = detail.keys.first;
              final val = detail.values.first;
              return Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(key, style: TextStyle(color: Colors.grey[600], fontWeight: FontWeight.w600, fontSize: 14)),
                    Text(val, style: const TextStyle(color: AxonColors.heading, fontWeight: FontWeight.w800, fontSize: 14)),
                  ],
                ),
              );
            }).toList(),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: color.withOpacity(0.1),
                  foregroundColor: color,
                  elevation: 0,
                  minimumSize: const Size.fromHeight(56),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                ),
                child: const Text('CLOSE', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 16)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

enum WaveType { ecg, pleth, bp }

class VitalWaveformPainter extends CustomPainter {
  final double animationValue;
  final Color color;
  final WaveType type;

  VitalWaveformPainter({
    required this.animationValue,
    required this.color,
    required this.type,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final Paint paint = Paint()
      ..color = color
      ..strokeWidth = 2.0
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final Path path = Path();
    final double width = size.width;
    final double midY = size.height / 2;

    for (double x = 0; x <= width; x += 1) {
      double normalizedX = (x / width + animationValue) % 1.0;
      double y;

      switch (type) {
        case WaveType.ecg:
          y = midY + _calcEcgY(normalizedX) * (size.height * 0.4);
          break;
        case WaveType.pleth:
          y = midY + _calcPlethY(normalizedX) * (size.height * 0.3);
          break;
        case WaveType.bp:
          y = midY + _calcBpY(normalizedX) * (size.height * 0.35);
          break;
      }

      if (x == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }

    // Add a glow effect
    canvas.drawPath(path, paint..maskFilter = const MaskFilter.blur(BlurStyle.solid, 1));
    canvas.drawPath(path, paint..maskFilter = null);
  }

  // Realistic ECG approximation logic
  double _calcEcgY(double x) {
    x = x * 1.5 % 1.0; // Faster frequency
    
    // ISO Line
    double y = 0;
    
    // P wave (small bump)
    if (x > 0.1 && x < 0.2) {
      y -= 0.1 * math.sin((x - 0.1) * math.pi / 0.1);
    }
    
    // QRS complex (sharp spike)
    if (x > 0.25 && x < 0.27) { // Q
      y += 0.1 * math.sin((x - 0.25) * math.pi / 0.02);
    } else if (x >= 0.27 && x < 0.31) { // R
      y -= 1.0 * math.sin((x - 0.27) * math.pi / 0.04);
    } else if (x >= 0.31 && x < 0.33) { // S
      y += 0.2 * math.sin((x - 0.31) * math.pi / 0.02);
    }
    
    // T wave (medium bump)
    if (x > 0.45 && x < 0.6) {
      y -= 0.15 * math.sin((x - 0.45) * math.pi / 0.15);
    }
    
    return y;
  }

  // Smooth SpO2 wave with dicrotic notch
  double _calcPlethY(double x) {
    x = x * 1.5 % 1.0;
    double y = -0.5 * math.sin(x * 2 * math.pi);
    
    // Dicrotic notch
    if (x > 0.3 && x < 0.5) {
      y -= 0.1 * math.sin((x - 0.3) * math.pi / 0.2);
    }
    
    return y;
  }

  // BP wave (strong systolic peak)
  double _calcBpY(double x) {
    x = x * 1.5 % 1.0;
    double y = 0;
    
    if (x < 0.3) {
      y = -0.8 * math.sin(x * math.pi / 0.3);
    } else if (x >= 0.3 && x < 0.4) { // Dicrotic notch
      y = -0.2 - 0.1 * math.sin((x - 0.3) * math.pi / 0.1);
    } else {
      y = -0.2 + 0.2 * ((x - 0.4) / 0.6);
    }
    
    return y;
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

class OscilloscopeGrid extends StatelessWidget {
  const OscilloscopeGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: GridPainter(),
    );
  }
}

class GridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.black.withOpacity(0.03)
      ..strokeWidth = 0.5;

    final double step = 20;

    for (double i = 0; i < size.width; i += step) {
      canvas.drawLine(Offset(i, 0), Offset(i, size.height), paint);
    }

    for (double i = 0; i < size.height; i += step) {
      canvas.drawLine(Offset(0, i), Offset(size.width, i), paint);
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
