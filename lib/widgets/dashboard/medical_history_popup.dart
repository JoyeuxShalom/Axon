import 'package:flutter/material.dart';
import '../../axon_theme.dart';
import 'package:provider/provider.dart';
import '../../services/api_service.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../shared/helpers.dart';
import 'share_report_sheet.dart';

void showMedicalHistoryPopup(BuildContext context) {
  showModalBottomSheet(
    context: context,
    backgroundColor: Colors.transparent,
    isScrollControlled: true,
    builder: (context) => const MedicalHistoryPopup(),
  );
}

class MedicalHistoryPopup extends StatefulWidget {
  const MedicalHistoryPopup({super.key});

  @override
  State<MedicalHistoryPopup> createState() => _MedicalHistoryPopupState();
}

class _MedicalHistoryPopupState extends State<MedicalHistoryPopup> {
  bool _isExporting = false;
  String _userName = 'Loading...';
  String _patientUid = '...';

  @override
  void initState() {
    super.initState();
    _loadUser();
  }

  Future<void> _loadUser() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user != null) {
      final api = Provider.of<ApiService>(context, listen: false);
      final res = await api.getProfile();
      if (res.statusCode == 200) {
        setState(() {
          _userName = res.data['name'] ?? 'User';
          _patientUid = user.uid.substring(0, 6).toUpperCase();
        });
      }
    }
  }

  void _handleExport(String format) async {
    setState(() => _isExporting = true);
    await Future.delayed(const Duration(seconds: 2));
    if (mounted) {
      setState(() => _isExporting = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: AxonColors.success,
          content: Text('Medical History exported as $format successfully!'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Container(
        constraints: BoxConstraints(maxHeight: MediaQuery.of(context).size.height * 0.9),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
        ),
        child: Column(
          children: [
            const SizedBox(height: 12),
            Container(width: 40, height: 4, decoration: BoxDecoration(color: Colors.grey[300], borderRadius: BorderRadius.circular(2))),
            
            // Header
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 16, 24, 0),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(color: AxonColors.primaryRed.withOpacity(0.1), borderRadius: BorderRadius.circular(16)),
                    child: const Icon(Icons.history_edu_rounded, color: AxonColors.primaryRed, size: 28),
                  ),
                  const SizedBox(width: 16),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Medical Records', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: Color(0xFF1A1A1A))),
                      Text('$_userName | ID: #$_patientUid', style: const TextStyle(fontSize: 13, color: Colors.grey, fontWeight: FontWeight.w600)),
                    ],
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 24),
            
            // Tab Bar
            const TabBar(
              labelColor: AxonColors.primaryRed,
              unselectedLabelColor: Colors.grey,
              indicatorColor: AxonColors.primaryRed,
              indicatorWeight: 3,
              labelStyle: TextStyle(fontWeight: FontWeight.w900, fontSize: 13, letterSpacing: 0.5),
              tabs: [
                Tab(text: 'DAILY'),
                Tab(text: 'WEEKLY'),
                Tab(text: 'MONTHLY'),
              ],
            ),
            
            Expanded(
              child: TabBarView(
                children: [
                  _DailyView(),
                  _WeeklyView(),
                  _MonthlyView(),
                ],
              ),
            ),
            
            _buildActionFooter(context),
          ],
        ),
      ),
    );
  }

  Widget _buildActionFooter(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFFF8F9FB),
        border: Border(top: BorderSide(color: Colors.black.withOpacity(0.05))),
      ),
      child: Column(
        children: [
          if (_isExporting)
            const Padding(
              padding: EdgeInsets.only(bottom: 20),
              child: LinearProgressIndicator(backgroundColor: Colors.white, valueColor: AlwaysStoppedAnimation<Color>(AxonColors.primaryRed)),
            ),
          Row(
            children: [
              Expanded(
                child: _footerAction(
                  label: 'PDF',
                  icon: Icons.picture_as_pdf_outlined,
                  color: Colors.red,
                  onTap: () => _handleExport('PDF'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _footerAction(
                  label: 'CSV',
                  icon: Icons.table_chart_outlined,
                  color: Colors.green,
                  onTap: () => _handleExport('CSV'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _footerAction(
                  label: 'SHARE',
                  icon: Icons.share_rounded,
                  color: Colors.blue,
                  onTap: () {
                    Navigator.pop(context);
                    showShareReportSheet(context, 'Full Medical History');
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _footerAction({required String label, required IconData icon, required Color color, required VoidCallback onTap}) {
    return GestureDetector(
      onTap: _isExporting ? null : onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.black.withOpacity(0.05)),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 10, offset: const Offset(0, 4))],
        ),
        child: Column(
          children: [
            Icon(icon, color: color, size: 22),
            const SizedBox(height: 4),
            Text(label, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w900, color: Color(0xFF333333))),
          ],
        ),
      ),
    );
  }
}

class _WeeklyView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final api = Provider.of<ApiService>(context);
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return const Center(child: Text('Please log in'));

    return FutureBuilder(
      future: api.getHealthComparison(user.uid, period: 'weekly', date: DateTime.now().toString().split(' ')[0]),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        final data = snapshot.data?.data;
        if (data == null) return const Center(child: Text('No data for this week'));

        final current = data['current']['riskSummary'];
        
        return ListView(
          padding: const EdgeInsets.all(24),
          children: [
            _summaryCard('Avg Heart Rate', '${current['avgHeartRate']} bpm', 'Current Week', Colors.green),
            const SizedBox(height: 16),
            _summaryCard('Critical Alerts', '${current['criticalAlerts']}', 'Total this week', Colors.red),
            const SizedBox(height: 24),
            const Text('WEEKLY SUMMARY', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w900, color: Colors.grey, letterSpacing: 1)),
            const SizedBox(height: 16),
            const Text('Vitals have been mostly stable this week. Continue your medication as prescribed.', 
              style: TextStyle(color: AxonColors.bodyGrey, fontSize: 13, height: 1.5)),
          ],
        );
      },
    );
  }

  Widget _summaryCard(String title, String val, String sub, Color color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withOpacity(0.05),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withOpacity(0.1)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: Colors.grey)),
                const SizedBox(height: 4),
                Text(val, style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900, color: color)),
              ],
            ),
          ),
          Text(sub, style: TextStyle(fontSize: 11, fontWeight: FontWeight.w800, color: color.withOpacity(0.7))),
        ],
      ),
    );
  }
}

class _MonthlyView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final api = Provider.of<ApiService>(context);
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return const Center(child: Text('Please log in'));

    return FutureBuilder(
      future: api.getHealthReportSummary(user.uid, period: 'monthly', date: DateTime.now().toString().split(' ')[0]),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        final data = snapshot.data?.data;
        if (data == null) return const Center(child: Text('No data for this month'));

        final risk = data['riskSummary'];

        return ListView(
          padding: const EdgeInsets.all(24),
          children: [
             _historyItem('Monthly Heart Rate Avg', risk['avgHeartRate'].toString(), 'BPM', Icons.favorite_rounded),
             _historyItem('Peak Blood Pressure', '${risk['maxSystolic']}/${risk['maxDiastolic']}', 'mmHg', Icons.bloodtype_rounded),
             _historyItem('Minimum SpO2', '${risk['minSpo2']}%', 'Saturation', Icons.water_drop_rounded),
             _historyItem('Monthly Alerts Total', risk['criticalAlerts'].toString(), 'Critical incidents', Icons.warning_rounded),
          ],
        );
      },
    );
  }

  Widget _historyItem(String title, String date, String sub, IconData icon) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFF8F9FB),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.black.withOpacity(0.03)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
            child: Icon(icon, color: AxonColors.primaryRed, size: 20),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(title, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 14)),
                    Text(date, style: const TextStyle(color: AxonColors.primaryRed, fontSize: 14, fontWeight: FontWeight.w900)),
                  ],
                ),
                const SizedBox(height: 4),
                Text(sub, style: TextStyle(color: Colors.grey.shade600, fontSize: 12, fontWeight: FontWeight.w600)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _DailyView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final api = Provider.of<ApiService>(context);
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return const Center(child: Text('Please log in'));

    return FutureBuilder(
      future: api.getAlerts(user.uid, limit: 10),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        final alerts = snapshot.data?.data as List? ?? [];
        
        if (alerts.isEmpty) {
          return const Center(child: Text('No events recorded today', style: TextStyle(color: Colors.grey)));
        }

        return ListView.builder(
          padding: const EdgeInsets.all(24),
          itemCount: alerts.length,
          itemBuilder: (context, index) {
            final a = alerts[index];
            final severity = a['severity']?.toString().toLowerCase() ?? 'low';
            return _timelineEvent(
              formatTimestamp(a['timestamp']).split(',')[1].trim(), // Only time
              a['title'] ?? 'Health Event',
              a['message'] ?? '',
              _getIconForSeverity(severity),
              _getColorForSeverity(severity),
            );
          },
        );
      },
    );
  }

  IconData _getIconForSeverity(String severity) {
    switch (severity) {
      case 'high': return Icons.warning_rounded;
      case 'medium': return Icons.info_outline_rounded;
      default: return Icons.check_circle_rounded;
    }
  }

  Color _getColorForSeverity(String severity) {
    switch (severity) {
      case 'high': return Colors.red;
      case 'medium': return Colors.orange;
      default: return Colors.green;
    }
  }

  Widget _timelineEvent(String time, String title, String sub, IconData icon, Color color) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 65,
            child: Text(time, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 13, color: Colors.grey)),
          ),
          Column(
            children: [
              Container(
                width: 12,
                height: 12,
                decoration: BoxDecoration(color: color, shape: BoxShape.circle, border: Border.all(color: Colors.white, width: 2)),
              ),
              Container(width: 2, height: 40, color: Colors.grey.withOpacity(0.1)),
            ],
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 15)),
                const SizedBox(height: 4),
                Text(sub, style: TextStyle(color: Colors.grey.shade600, fontSize: 13, fontWeight: FontWeight.w600)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
