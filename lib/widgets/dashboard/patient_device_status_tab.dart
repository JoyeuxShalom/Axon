import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../../axon_theme.dart';

class PatientDeviceStatusTab extends StatefulWidget {
  const PatientDeviceStatusTab({super.key});

  @override
  State<PatientDeviceStatusTab> createState() => _PatientDeviceStatusTabState();
}

class _PatientDeviceStatusTabState extends State<PatientDeviceStatusTab>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat();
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
                  const Text(
                    'LIVE MONITOR',
                    style: TextStyle(
                      color: AxonColors.heading,
                      fontSize: 18,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 1.5,
                    ),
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
                          label: 'ECG',
                          value: '72',
                          unit: 'BPM',
                          color: const Color(0xFF2E7D32), // Darker Medical Green for light mode
                          waveType: WaveType.ecg,
                        ),
                        const Divider(color: Colors.black12, height: 1),
                        _buildMonitorRow(
                          label: 'SpO2',
                          value: '98',
                          unit: '%',
                          color: const Color(0xFFB8860B), // Darker Medical Gold
                          waveType: WaveType.pleth,
                        ),
                        const Divider(color: Colors.black12, height: 1),
                        _buildMonitorRow(
                          label: 'NIBP',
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
                  _statusItem('DEVICE', 'AXON-PRO-1', Icons.link_rounded),
                  _statusItem('SIGNAL', 'STABLE', Icons.wifi_tethering_rounded),
                  _statusItem('BATTERY', '84%', Icons.battery_charging_full_rounded),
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
            width: 120,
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
                Text(
                  value,
                  style: TextStyle(
                    color: color,
                    fontWeight: FontWeight.w900,
                    fontSize: 32,
                    height: 1.1,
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

  Widget _statusItem(String label, String value, IconData icon) {
    return Row(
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
