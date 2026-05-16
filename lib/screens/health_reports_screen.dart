import 'package:flutter/material.dart';
import '../axon_theme.dart';
import '../widgets/shared/day_stat.dart';

import 'package:provider/provider.dart';
import '../services/api_service.dart';
import 'package:firebase_auth/firebase_auth.dart';

class HealthReportsScreen extends StatefulWidget {
  const HealthReportsScreen({super.key});

  static const routeName = '/health-reports';

  @override
  State<HealthReportsScreen> createState() => _HealthReportsScreenState();
}

class _HealthReportsScreenState extends State<HealthReportsScreen> {
  bool _isLoading = true;
  Map<String, dynamic> _stats = {}; // Store comparison stats for each metric

  @override
  void initState() {
    super.initState();
    _fetchReports();
  }

  Future<void> _fetchReports() async {
    setState(() => _isLoading = true);
    try {
      final api = Provider.of<ApiService>(context, listen: false);
      final user = FirebaseAuth.instance.currentUser;
      
      if (user != null) {
        // Fetch comparisons for all 3 main metrics
        final bpmRes = await api.getComparison(user.uid, 'bpm');
        final spo2Res = await api.getComparison(user.uid, 'spo2');
        final bpRes = await api.getComparison(user.uid, 'systolic'); // Use systolic as proxy for BP trend

        setState(() {
          _stats = {
            'bpm': bpmRes.data,
            'spo2': spo2Res.data,
            'bp': bpRes.data,
          };
          _isLoading = false;
        });
      }
    } catch (e) {
      print('Error fetching health reports: $e');
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: AxonColors.pageBgAlt,
        appBar: AppBar(
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 20),
            onPressed: () => Navigator.of(context).maybePop(),
          ),
          title: const Text('Health Reports'),
          actions: [
            IconButton(
              icon: const Icon(Icons.share_outlined, color: AxonColors.primaryRed),
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Sharing Report...')),
                );
              },
            ),
            const SizedBox(width: 8),
          ],
          bottom: const TabBar(
            labelColor: AxonColors.primaryRed,
            unselectedLabelColor: Colors.grey,
            indicatorColor: AxonColors.primaryRed,
            tabs: [
              Tab(text: 'Daily'),
              Tab(text: 'Weekly'),
              Tab(text: 'Monthly'),
            ],
          ),
        ),
        body: _isLoading 
          ? const Center(child: CircularProgressIndicator(color: AxonColors.primaryRed))
          : RefreshIndicator(
              onRefresh: _fetchReports,
              child: TabBarView(
                children: [
                  _buildReportView(context, 'Current vs Previous (BPM)', 'bpm'),
                  _buildReportView(context, 'Current vs Previous (SpO2)', 'spo2'),
                  _buildReportView(context, 'Current vs Previous (BP)', 'bp'),
                ],
              ),
            ),
      ),
    );
  }

  Widget _buildReportView(BuildContext context, String periodStr, String metricKey) {
    final metricData = _stats[metricKey];
    final currentAvg = metricData?['current']?['avg']?.toStringAsFixed(1) ?? '--';
    final change = metricData?['change']?.toStringAsFixed(1) ?? '0.0';
    final isIncrease = (metricData?['change'] ?? 0) > 0;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Icon(Icons.chevron_left_rounded, color: Colors.grey),
              Text(periodStr,
                  style:
                      const TextStyle(fontWeight: FontWeight.w800, fontSize: 13)),
              const Icon(Icons.chevron_right_rounded, color: Colors.grey),
            ],
          ),
          const SizedBox(height: 24),
          _metricChart(
            metricKey == 'bpm' ? 'Heart Rate' : (metricKey == 'spo2' ? 'SpO2' : 'Blood Pressure'), 
            currentAvg, 
            '${isIncrease ? '+' : ''}$change%', 
            'Stability: High',
            metricKey == 'bpm' ? Icons.favorite_border_rounded : Icons.air_rounded, 
            metricKey == 'bpm' ? 'BPM' : '%', 
            AxonColors.primaryRed
          ),
          const Text('Report Actions',
              style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16)),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Exported PDF to your documents folder!')),
                    );
                  },
                  style: axonPrimaryButtonStyle().copyWith(
                      backgroundColor:
                          WidgetStateProperty.all(AxonColors.primaryRed)),
                  child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.picture_as_pdf_rounded, size: 18),
                        SizedBox(width: 8),
                        Text('Export PDF')
                      ]),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: OutlinedButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Exported CSV to your documents folder!')),
                    );
                  },
                  style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      side: const BorderSide(color: AxonColors.primaryRed),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12))),
                  child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.table_chart_outlined,
                            size: 18, color: AxonColors.primaryRed),
                        SizedBox(width: 8),
                        Text('Export CSV',
                            style: TextStyle(
                                color: AxonColors.primaryRed,
                                fontWeight: FontWeight.w700))
                      ]),
                ),
              ),
            ],
          )
        ],
      ),
    );
  }

  Widget _metricChart(String title, String avg, String peak, String resting,
      IconData icon, String unit, Color color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AxonColors.borderLight)),
      child: Column(
        children: [
          Row(
            children: [
              Icon(icon, color: color, size: 18),
              const SizedBox(width: 8),
              Expanded(
                  child: Text(title,
                      style: const TextStyle(
                          fontWeight: FontWeight.w800,
                          fontSize: 15,
                          color: AxonColors.heading))),
              Text(unit,
                  style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 11,
                      color: Colors.grey)),
            ],
          ),
          const SizedBox(height: 20),
          Container(
              height: 80,
              color: color.withOpacity(0.05)), // Placeholder for chart
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _statText('AVERAGE', avg),
              if (peak.isNotEmpty) _statText('PEAK', peak),
              if (resting.isNotEmpty && peak.isNotEmpty)
                _statText('RESTING', resting),
              if (peak.isEmpty) _statText('STABILITY SCORE', resting),
            ],
          )
        ],
      ),
    );
  }

  Widget _statText(String label, String value) {
    return Column(
      children: [
        Text(label,
            style: const TextStyle(
                fontSize: 10,
                color: Colors.grey,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.5)),
        const SizedBox(height: 4),
        Text(value,
            style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w800,
                color: AxonColors.heading)),
      ],
    );
  }
}
