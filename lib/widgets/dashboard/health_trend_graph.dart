import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../services/api_service.dart';
import '../shared/health_colors.dart';

class HealthTrendGraph extends StatefulWidget {
  const HealthTrendGraph({super.key});

  @override
  State<HealthTrendGraph> createState() => _HealthTrendGraphState();
}

class _HealthTrendGraphState extends State<HealthTrendGraph> {
  List<double> _trendPoints = [0.5, 0.5, 0.5, 0.5, 0.5, 0.5, 0.5];
  bool _isLoading = true;
  double _avgRecovery = 0;

  @override
  void initState() {
    super.initState();
    _loadTrendData();
  }

  Future<void> _loadTrendData() async {
    try {
      final api = Provider.of<ApiService>(context, listen: false);
      final user = FirebaseAuth.instance.currentUser;
      if (user != null) {
        final res = await api.getHistory(user.uid, limit: 7);
        if (res.statusCode == 200) {
          final history = res.data as List;
          if (history.isNotEmpty) {
            // Map risk_confidence to recovery (1.0 - risk)
            final newPoints = history.map((e) {
              final risk = (e['risk_confidence'] as num?)?.toDouble() ?? 0.0;
              return (1.0 - risk).clamp(0.1, 1.0);
            }).toList();
            
            // Fill with defaults if less than 7 points
            while (newPoints.length < 7) {
              newPoints.add(0.5);
            }
            
            setState(() {
              _trendPoints = newPoints.take(7).toList();
              _avgRecovery = (_trendPoints.reduce((a, b) => a + b) / _trendPoints.length) * 100;
              _isLoading = false;
            });
          }
        }
      }
    } catch (e) {
      debugPrint('Error loading trend data: $e');
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: HealthColors.cardBg,
        borderRadius: BorderRadius.circular(32),
        border: Border.all(color: Colors.black12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Recovery Trend',
                  style: TextStyle(
                      color: HealthColors.textPrimary,
                      fontSize: 18,
                      fontWeight: FontWeight.w800)),
              Text('Avg: ${_avgRecovery.toStringAsFixed(0)}%',
                  style: const TextStyle(
                      color: HealthColors.textMuted,
                      fontSize: 12,
                      fontWeight: FontWeight.w700)),
            ],
          ),
          const SizedBox(height: 24),
          SizedBox(
            height: 120,
            width: double.infinity,
            child: _isLoading 
              ? const Center(child: CircularProgressIndicator(strokeWidth: 2))
              : CustomPaint(
                  painter: LineChartPainter(points: _trendPoints),
                ),
          ),
          const SizedBox(height: 16),
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              // Placeholder days - could be dynamic based on timestamps
              Text('T-6', style: TextStyle(color: HealthColors.textMuted, fontSize: 10, fontWeight: FontWeight.w600)),
              Text('T-5', style: TextStyle(color: HealthColors.textMuted, fontSize: 10, fontWeight: FontWeight.w600)),
              Text('T-4', style: TextStyle(color: HealthColors.textMuted, fontSize: 10, fontWeight: FontWeight.w600)),
              Text('T-3', style: TextStyle(color: HealthColors.textMuted, fontSize: 10, fontWeight: FontWeight.w600)),
              Text('T-2', style: TextStyle(color: HealthColors.textMuted, fontSize: 10, fontWeight: FontWeight.w600)),
              Text('T-1', style: TextStyle(color: HealthColors.textMuted, fontSize: 10, fontWeight: FontWeight.w600)),
              Text('NOW', style: TextStyle(color: HealthColors.textMuted, fontSize: 10, fontWeight: FontWeight.w900)),
            ],
          ),
        ],
      ),
    );
  }
}

class LineChartPainter extends CustomPainter {
  final List<double> points;
  LineChartPainter({required this.points});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = HealthColors.accentGreen
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round;

    final path = Path();
    for (var i = 0; i < points.length; i++) {
      final x = (size.width / (points.length - 1)) * i;
      final y = size.height * (1 - points[i]);
      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }

    canvas.drawPath(path, paint);

    final fillPath = Path.from(path)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();

    final fillPaint = Paint()
      ..shader = LinearGradient(
        colors: [
          HealthColors.accentGreen.withOpacity(0.3),
          HealthColors.accentGreen.withOpacity(0)
        ],
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));

    canvas.drawPath(fillPath, fillPaint);
  }

  @override
  bool shouldRepaint(covariant LineChartPainter oldDelegate) => oldDelegate.points != points;
}
