import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../services/api_service.dart';
import '../../axon_theme.dart';
import '../shared/health_colors.dart';

class RecoveryProgressCard extends StatefulWidget {
  const RecoveryProgressCard({super.key});

  @override
  State<RecoveryProgressCard> createState() => _RecoveryProgressCardState();
}

class _RecoveryProgressCardState extends State<RecoveryProgressCard> {
  double _progress = 0.0;
  int _recordsToday = 0;
  final int _dailyGoal = 5; // Goal of 5 readings per day
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadProgress();
  }

  Future<void> _loadProgress() async {
    try {
      final api = Provider.of<ApiService>(context, listen: false);
      final user = FirebaseAuth.instance.currentUser;
      if (user != null) {
        final res = await api.getHistory(user.uid, limit: 10);
        if (res.statusCode == 200) {
          final history = res.data as List;
          // Count records from today
          final now = DateTime.now();
          final todayRecords = history.where((e) {
            final date = DateTime.parse(e['timestamp']);
            return date.day == now.day && date.month == now.month && date.year == now.year;
          }).length;

          setState(() {
            _recordsToday = todayRecords;
            _progress = (todayRecords / _dailyGoal).clamp(0.0, 1.0);
            _isLoading = false;
          });
        }
      }
    } catch (e) {
      debugPrint('Error loading progress: $e');
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final int percent = (_progress * 100).toInt();
    final int remaining = _dailyGoal - _recordsToday;

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: HealthColors.cardBg,
        borderRadius: BorderRadius.circular(32),
        border: Border.all(color: Colors.black12),
      ),
      child: _isLoading 
      ? const SizedBox(height: 100, child: Center(child: CircularProgressIndicator(strokeWidth: 2)))
      : Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Recovery',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  color: HealthColors.textPrimary,
                ),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Text('$percent%',
                      style: const TextStyle(
                          color: HealthColors.accentGreen,
                          fontWeight: FontWeight.w800,
                          fontSize: 16)),
                  const Text(' of daily goal',
                      style: TextStyle(
                          color: HealthColors.textMuted, fontSize: 13)),
                ],
              ),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.05),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                    remaining > 0 ? '$remaining readings left' : 'Goal achieved!',
                    style: const TextStyle(
                        color: HealthColors.textPrimary,
                        fontWeight: FontWeight.w700,
                        fontSize: 12)),
              ),
            ],
          ),
          SizedBox(
            width: 100,
            height: 100,
            child: Stack(
              children: [
                Center(
                  child: SizedBox(
                    width: 90,
                    height: 90,
                    child: CircularProgressIndicator(
                      value: _progress,
                      strokeWidth: 10,
                      backgroundColor: Colors.black12,
                      valueColor: const AlwaysStoppedAnimation<Color>(
                          HealthColors.accentGreen),
                    ),
                  ),
                ),
                Center(
                  child: Text(
                    '$percent%',
                    style: const TextStyle(
                        color: HealthColors.textPrimary,
                        fontSize: 20,
                        fontWeight: FontWeight.w900),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
