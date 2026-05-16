import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../widgets/dashboard/patient_device_status_tab.dart'; 
import '../axon_theme.dart';
import '../widgets/dashboard/share_report_sheet.dart';
import 'package:provider/provider.dart';
import '../services/api_service.dart';
import 'package:firebase_auth/firebase_auth.dart';

class SingleVitalDetailScreen extends StatefulWidget {
  static const routeName = '/single-vital-detail';

  final String label;
  final String value;
  final String unit;
  final Color color;
  final String waveType; // 'ecg', 'pleth', 'bp'

  const SingleVitalDetailScreen({
    super.key,
    required this.label,
    required this.value,
    required this.unit,
    required this.color,
    required this.waveType,
  });

  @override
  State<SingleVitalDetailScreen> createState() => _SingleVitalDetailScreenState();
}

class _SingleVitalDetailScreenState extends State<SingleVitalDetailScreen>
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
            // Header with Patient Info
            _buildHeader(context),
            
            Expanded(
              child: Stack(
                children: [
                  const Positioned.fill(child: OscilloscopeGrid()),
                  
                  Column(
                    children: [
                      // Large Waveform Area
                      Expanded(
                        flex: 3,
                        child: _buildWaveformSection(),
                      ),
                      
                      // Data Details Section
                      Expanded(
                        flex: 2,
                        child: _buildDetailsSection(),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back_ios_new_rounded, color: AxonColors.heading, size: 20),
            onPressed: () => Navigator.pop(context),
          ),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'LIVE ${widget.label.toUpperCase()}',
                style: const TextStyle(
                  color: AxonColors.heading,
                  fontSize: 16,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 1,
                ),
              ),
              Text(
                'Patient: $_patientName | ID: $_patientId',
                style: const TextStyle(
                  color: AxonColors.bodyGrey,
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const Spacer(),
          IconButton(
            icon: const Icon(Icons.share_rounded, color: AxonColors.bodyGrey, size: 20), // Using a standard share icon
            onPressed: () => showShareReportSheet(context, '${widget.label} Vital Info'),
          ),
          const SizedBox(width: 8),
          _buildLiveStatusBadge(),
        ],
      ),
    );
  }

  Widget _buildLiveStatusBadge() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: widget.color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: widget.color.withOpacity(0.3)),
      ),
      child: Row(
        children: [
          CircleAvatar(radius: 3, backgroundColor: widget.color),
          const SizedBox(width: 6),
          Text(
            'ACTIVE',
            style: TextStyle(
              color: widget.color,
              fontWeight: FontWeight.w900,
              fontSize: 10,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWaveformSection() {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return CustomPaint(
          painter: VitalWaveformPainter(
            animationValue: _controller.value,
            color: widget.color,
            type: _getWaveType(),
          ),
          size: Size.infinite,
        );
      },
    );
  }

  Widget _buildDetailsSection() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Large Numerical Reading
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  'CURRENT STATUS',
                  style: TextStyle(color: AxonColors.mutedGrey, fontSize: 10, fontWeight: FontWeight.w900, letterSpacing: 1),
                ),
                const SizedBox(height: 8),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    textBaseline: TextBaseline.alphabetic,
                    children: [
                      Text(
                        widget.value,
                        style: TextStyle(
                          color: widget.color,
                          fontSize: 84,
                          fontWeight: FontWeight.w900,
                          height: 1,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        widget.unit,
                        style: TextStyle(
                          color: widget.color.withOpacity(0.5),
                          fontSize: 32,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.green.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Text(
                    'OPTIMAL RANGE',
                    style: TextStyle(color: Colors.green, fontSize: 11, fontWeight: FontWeight.w900),
                  ),
                ),
              ],
            ),
          ),
          
          // Secondary Info Stats
          Container(
            width: 140,
            padding: const EdgeInsets.only(left: 20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                _detailStat('DAILY AVG', '97.2'),
                const SizedBox(height: 16),
                _detailStat('PEAK', '99%'),
                const SizedBox(height: 16),
                _detailStat('OBSERVED', '2h 14m'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _detailStat(String label, String val) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text(label, style: const TextStyle(color: AxonColors.mutedGrey, fontSize: 9, fontWeight: FontWeight.w900)),
        const SizedBox(height: 2),
        Text(val, style: const TextStyle(color: AxonColors.heading, fontSize: 16, fontWeight: FontWeight.w800, letterSpacing: -0.5)),
      ],
    );
  }

  WaveType _getWaveType() {
    switch (widget.waveType) {
      case 'ecg': return WaveType.ecg;
      case 'pleth': return WaveType.pleth;
      case 'bp': return WaveType.bp;
      default: return WaveType.pleth;
    }
  }
}

// Reuse Grid and Waveform Painter concepts but I'll paste the classes here or import them properly.
// Since I want this file to be complete and robust, I'll use the ones I defined in patient_device_status_tab.dart
// but specifically tailored if needed.
// Actually, let's just use the classes already in patient_device_status_tab.dart by making them accessible or redefining.
// I'll redefine the relevant painting logic here to avoid import issues if the user moves files.

class OscilloscopeGrid extends StatelessWidget {
  const OscilloscopeGrid({super.key});
  @override
  Widget build(BuildContext context) {
    return CustomPaint(painter: GridPainter());
  }
}

class GridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = Colors.black.withOpacity(0.04)..strokeWidth = 0.5;
    for (double i = 0; i < size.width; i += 25) { canvas.drawLine(Offset(i, 0), Offset(i, size.height), paint); }
    for (double i = 0; i < size.height; i += 25) { canvas.drawLine(Offset(0, i), Offset(size.width, i), paint); }
  }
  @override bool shouldRepaint(CustomPainter oldDelegate) => false;
}

enum WaveType { ecg, pleth, bp }

class VitalWaveformPainter extends CustomPainter {
  final double animationValue;
  final Color color;
  final WaveType type;

  VitalWaveformPainter({required this.animationValue, required this.color, required this.type});

  @override
  void paint(Canvas canvas, Size size) {
    final Paint paint = Paint()
      ..color = color
      ..strokeWidth = 3.0
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final Path path = Path();
    final double width = size.width;
    final double midY = size.height / 2;

    for (double x = 0; x <= width; x += 1) {
      double normalizedX = (x / width + animationValue) % 1.0;
      double y;
      if (type == WaveType.ecg) y = midY + _calcEcgY(normalizedX) * (size.height * 0.4);
      else if (type == WaveType.pleth) y = midY + _calcPlethY(normalizedX) * (size.height * 0.3);
      else y = midY + _calcBpY(normalizedX) * (size.height * 0.35);

      if (x == 0) path.moveTo(x, y); else path.lineTo(x, y);
    }
    canvas.drawPath(path, paint..maskFilter = const MaskFilter.blur(BlurStyle.solid, 1));
    canvas.drawPath(path, paint..maskFilter = null);
  }

  double _calcEcgY(double x) {
    x = x * 1.5 % 1.0; double y = 0;
    if (x > 0.1 && x < 0.2) y -= 0.1 * math.sin((x - 0.1) * math.pi / 0.1);
    if (x > 0.25 && x < 0.27) y += 0.1 * math.sin((x - 0.25) * math.pi / 0.02);
    else if (x >= 0.27 && x < 0.31) y -= 1.0 * math.sin((x - 0.27) * math.pi / 0.04);
    else if (x >= 0.31 && x < 0.33) y += 0.2 * math.sin((x - 0.31) * math.pi / 0.02);
    if (x > 0.45 && x < 0.6) y -= 0.15 * math.sin((x - 0.45) * math.pi / 0.15);
    return y;
  }

  double _calcPlethY(double x) {
    x = x * 1.5 % 1.0;
    double y = -0.6 * math.sin(x * 2 * math.pi); // Slightly more amplified for single screen
    if (x > 0.3 && x < 0.5) y -= 0.15 * math.sin((x - 0.3) * math.pi / 0.2);
    return y;
  }

  double _calcBpY(double x) {
    x = x * 1.5 % 1.0; double y = 0;
    if (x < 0.3) y = -0.8 * math.sin(x * math.pi / 0.3);
    else if (x >= 0.3 && x < 0.4) y = -0.2 - 0.1 * math.sin((x - 0.3) * math.pi / 0.1);
    else y = -0.2 + 0.2 * ((x - 0.4) / 0.6);
    return y;
  }

  @override bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
