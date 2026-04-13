import 'package:flutter/material.dart';
import '../axon_theme.dart';
import '../widgets/shared/day_stat.dart';

class HealthReportsScreen extends StatelessWidget {
  const HealthReportsScreen({super.key});

  static const routeName = '/health-reports';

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
        body: TabBarView(
          children: [
            _buildReportView(context, 'Today, Oct 29', true),
            _buildReportView(context, 'Week of Oct 23 - Oct 29', false),
            _buildReportView(context, 'October 2023', false),
          ],
        ),
      ),
    );
  }

  Widget _buildReportView(BuildContext context, String periodStr, bool showDaysBar) {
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
          const SizedBox(height: 12),
          if (showDaysBar) ...[
            Container(
              decoration: BoxDecoration(
                  color: Colors.white, borderRadius: BorderRadius.circular(16)),
              padding: const EdgeInsets.all(16),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  DayStat(day: 'M', date: '23', active: false),
                  DayStat(day: 'T', date: '24', active: false),
                  DayStat(day: 'W', date: '25', active: true),
                  DayStat(day: 'T', date: '26', active: false),
                  DayStat(day: 'F', date: '27', active: false),
                  DayStat(day: 'S', date: '28', active: false),
                  DayStat(day: 'S', date: '29', active: false),
                ],
              ),
            ),
            const SizedBox(height: 24),
          ],
          _metricChart('Heart Rate', '72', '118', '64',
              Icons.favorite_border_rounded, 'BPM', AxonColors.primaryRed),
          const SizedBox(height: 16),
          _metricChart('Blood Pressure', '118 / 79', '', '92%',
              Icons.bloodtype_outlined, 'mmHg', Colors.blue.shade600),
          const SizedBox(height: 16),
          _metricChart('SpO2', '98%', '', '100%', Icons.air_rounded,
              '% Saturation', AxonColors.success),
          const SizedBox(height: 24),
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
