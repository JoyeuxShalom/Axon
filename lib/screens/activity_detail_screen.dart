import 'package:flutter/material.dart';
import 'dart:math' as math;
import '../axon_theme.dart';
import '../widgets/dashboard/share_report_sheet.dart';

class ActivityDetailScreen extends StatelessWidget {
  static const routeName = '/activity-detail';

  const ActivityDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FB),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.black, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Activity Details',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.w900, fontSize: 18),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.share_rounded, color: Colors.black, size: 20),
            onPressed: () => showShareReportSheet(context, 'Activity Data'),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
        children: [
          // Activity Rings Section
          const Center(
            child: SizedBox(
              height: 240,
              width: 240,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  ActivityRings(),
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        '564',
                        style: TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.w900,
                          color: Color(0xFF333333),
                        ),
                      ),
                      Text(
                        'Calories',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 32),
          
          // Steps Card
          _buildMetricCard(
            icon: Icons.directions_walk_rounded,
            iconColor: Colors.teal,
            title: '7,462',
            unit: 'steps',
            subtitle: 'Goal: 10,000 steps',
            progress: 0.74,
          ),
          const SizedBox(height: 16),
          
          // Workout Card
          _buildMetricCard(
            icon: Icons.directions_run_rounded,
            iconColor: Colors.indigo,
            title: '42',
            unit: 'min',
            subtitle: 'Workout duration',
          ),
          const SizedBox(height: 24),
          
          // Grid Section
          LayoutBuilder(
            builder: (context, constraints) {
              final width = (constraints.maxWidth - 16) / 3;
              return Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildSmallMetric('654', 'Calories', Colors.red, width),
                  _buildSmallMetric('37', 'Exercise', Colors.green, width),
                  _buildSmallMetric('9', 'Stand', Colors.blue, width),
                ],
              );
            },
          ),
          const SizedBox(height: 24),
          
          // Active Calories Card
          _buildActiveCaloriesCard(),
          const SizedBox(height: 32),
        ],
      ),
    );
  }

  Widget _buildMetricCard({
    required IconData icon,
    required Color iconColor,
    required String title,
    required String unit,
    required String subtitle,
    double? progress,
  }) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: iconColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: iconColor, size: 24),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.baseline,
                  textBaseline: TextBaseline.alphabetic,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w900, color: Color(0xFF1A1A1A)),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      unit,
                      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: Colors.grey),
                    ),
                  ],
                ),
              ),
              Text(
                subtitle.split(':').last.trim(),
                style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: Colors.grey),
              ),
            ],
          ),
          if (progress != null) ...[
            const SizedBox(height: 16),
            ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: progress,
                backgroundColor: Colors.grey.withOpacity(0.1),
                valueColor: AlwaysStoppedAnimation<Color>(iconColor),
                minHeight: 8,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildSmallMetric(String val, String label, Color color, double width) {
    return Container(
      width: width,
      padding: const EdgeInsets.symmetric(vertical: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 10, offset: const Offset(0, 4)),
        ],
      ),
      child: Column(
        children: [
          Text(val, style: TextStyle(color: color, fontSize: 18, fontWeight: FontWeight.w900)),
          const SizedBox(height: 4),
          Text(label, style: const TextStyle(color: Colors.grey, fontSize: 10, fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }

  Widget _buildActiveCaloriesCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 15, offset: const Offset(0, 8)),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.red.withOpacity(0.1),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Icon(Icons.local_fire_department_rounded, color: Colors.red, size: 28),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.baseline,
                  textBaseline: TextBaseline.alphabetic,
                  children: [
                    const Text('726', style: TextStyle(fontSize: 28, fontWeight: FontWeight.w900, color: Color(0xFF1A1A1A))),
                    const SizedBox(width: 4),
                    Text('kcal', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: Colors.grey.shade500)),
                  ],
                ),
                Text('Active Calories', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: Colors.grey.shade500)),
              ],
            ),
          ),
          const Icon(Icons.arrow_forward_ios_rounded, color: Colors.grey, size: 16),
        ],
      ),
    );
  }
}

class ActivityRings extends StatelessWidget {
  const ActivityRings({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: const Size(200, 200),
      painter: ActivityRingsPainter(),
    );
  }
}

class ActivityRingsPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    const strokeWidth = 14.0;
    const spacing = 4.0;

    // Calories (Orange)
    _drawRing(
      canvas,
      center,
      (size.width / 2) - strokeWidth / 2,
      strokeWidth,
      0.75,
      const Color(0xFFFB8C00),
      const Color(0xFFFFF3E0),
    );

    // Exercise (Green)
    _drawRing(
      canvas,
      center,
      (size.width / 2) - strokeWidth - spacing - strokeWidth / 2,
      strokeWidth,
      0.65,
      const Color(0xFF43A047),
      const Color(0xFFE8F5E9),
    );

    // Stand (Blue)
    _drawRing(
      canvas,
      center,
      (size.width / 2) - (strokeWidth * 2) - (spacing * 2) - strokeWidth / 2,
      strokeWidth,
      0.85,
      const Color(0xFF1E88E5),
      const Color(0xFFE3F2FD),
    );
  }

  void _drawRing(Canvas canvas, Offset center, double radius, double strokeWidth,
      double progress, Color color, Color bgColor) {
    final bgPaint = Paint()
      ..color = bgColor
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke;

    final progressPaint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    canvas.drawCircle(center, radius, bgPaint);
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -math.pi / 2,
      2 * math.pi * progress,
      false,
      progressPaint,
    );
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
