import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../services/api_service.dart';
import '../axon_theme.dart';
import '../widgets/dashboard/share_report_sheet.dart';
import 'dart:math' as math;

class ActivityDetailScreen extends StatefulWidget {
  static const routeName = '/activity-detail';
  const ActivityDetailScreen({super.key});

  @override
  State<ActivityDetailScreen> createState() => _ActivityDetailScreenState();
}

class _ActivityDetailScreenState extends State<ActivityDetailScreen> {
  int _totalSteps = 0;
  int _totalCalories = 0;
  int _activeMinutes = 0;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadActivityData();
  }

  Future<void> _loadActivityData() async {
    try {
      final api = Provider.of<ApiService>(context, listen: false);
      final user = FirebaseAuth.instance.currentUser;
      if (user != null) {
        final res = await api.getHistory(user.uid, limit: 50); // Get more to find today's
        if (res.statusCode == 200) {
          final history = res.data as List;
          final now = DateTime.now();
          
          int stepsSum = 0;
          int calSum = 0;
          
          for (var e in history) {
            final date = DateTime.parse(e['timestamp']);
            if (date.day == now.day && date.month == now.month && date.year == now.year) {
              final snapshot = e['vitals_snapshot'] ?? {};
              stepsSum += (snapshot['steps'] as num?)?.toInt() ?? 0;
              calSum += (snapshot['calories'] as num?)?.toInt() ?? 0;
            }
          }

          setState(() {
            _totalSteps = stepsSum;
            _totalCalories = calSum;
            // Simulated calculation for active minutes based on steps
            _activeMinutes = (stepsSum / 100).floor().clamp(0, 120);
            _isLoading = false;
          });
        }
      }
    } catch (e) {
      debugPrint('Error loading activity: $e');
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final double stepProgress = (_totalSteps / 10000).clamp(0.0, 1.0);
    final double calProgress = (_totalCalories / 2000).clamp(0.0, 1.0);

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
      body: RefreshIndicator(
        onRefresh: _loadActivityData,
        child: _isLoading 
        ? const Center(child: CircularProgressIndicator())
        : ListView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
          children: [
            // Activity Rings Section
            Center(
              child: SizedBox(
                height: 240,
                width: 240,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    ActivityRings(
                      calProgress: calProgress,
                      stepProgress: stepProgress,
                      standProgress: 0.75,
                    ),
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          '$_totalCalories',
                          style: const TextStyle(
                            fontSize: 32,
                            fontWeight: FontWeight.w900,
                            color: Color(0xFF333333),
                          ),
                        ),
                        const Text(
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
              title: _totalSteps.toString(),
              unit: 'steps',
              subtitle: 'Goal: 10,000 steps',
              progress: stepProgress,
            ),
            const SizedBox(height: 16),
            
            // Workout Card
            _buildMetricCard(
              icon: Icons.directions_run_rounded,
              iconColor: Colors.indigo,
              title: '$_activeMinutes',
              unit: 'min',
              subtitle: 'Active duration',
            ),
            const SizedBox(height: 24),
            
            // Grid Section
            LayoutBuilder(
              builder: (context, constraints) {
                final width = (constraints.maxWidth - 16) / 3;
                return Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildSmallMetric('$_totalCalories', 'Calories', Colors.red, width),
                    _buildSmallMetric('$_activeMinutes', 'Active', Colors.green, width),
                    _buildSmallMetric('9', 'Stand', Colors.blue, width),
                  ],
                );
              },
            ),
            const SizedBox(height: 24),
            
            // Active Calories Card
            _buildActiveCaloriesCard(_totalCalories),
            const SizedBox(height: 32),
          ],
        ),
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

  Widget _buildActiveCaloriesCard(int calories) {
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
                    Text('$calories', style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w900, color: Color(0xFF1A1A1A))),
                    const SizedBox(width: 4),
                    Text('kcal', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: Colors.grey.shade500)),
                  ],
                ),
                Text('Active Calories Today', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: Colors.grey.shade500)),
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
  final double calProgress;
  final double stepProgress;
  final double standProgress;

  const ActivityRings({
    super.key,
    required this.calProgress,
    required this.stepProgress,
    required this.standProgress,
  });

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: const Size(200, 200),
      painter: ActivityRingsPainter(
        calProgress: calProgress,
        stepProgress: stepProgress,
        standProgress: standProgress,
      ),
    );
  }
}

class ActivityRingsPainter extends CustomPainter {
  final double calProgress;
  final double stepProgress;
  final double standProgress;

  ActivityRingsPainter({
    required this.calProgress,
    required this.stepProgress,
    required this.standProgress,
  });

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
      calProgress,
      const Color(0xFFFB8C00),
      const Color(0xFFFFF3E0),
    );

    // Exercise (Green)
    _drawRing(
      canvas,
      center,
      (size.width / 2) - strokeWidth - spacing - strokeWidth / 2,
      strokeWidth,
      stepProgress, // Using steps as exercise progress for now
      const Color(0xFF43A047),
      const Color(0xFFE8F5E9),
    );

    // Stand (Blue)
    _drawRing(
      canvas,
      center,
      (size.width / 2) - (strokeWidth * 2) - (spacing * 2) - strokeWidth / 2,
      strokeWidth,
      standProgress,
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
      2 * math.pi * (progress > 0 ? progress : 0.001),
      false,
      progressPaint,
    );
  }

  @override
  bool shouldRepaint(covariant ActivityRingsPainter oldDelegate) => 
    oldDelegate.calProgress != calProgress || 
    oldDelegate.stepProgress != stepProgress || 
    oldDelegate.standProgress != standProgress;
}
