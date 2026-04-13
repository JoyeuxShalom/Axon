import 'package:flutter/material.dart';
import '../../axon_theme.dart';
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
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Medical Records', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: Color(0xFF1A1A1A))),
                      Text('Emily Doe | ID: #8821-X', style: TextStyle(fontSize: 13, color: Colors.grey, fontWeight: FontWeight.w600)),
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
                  _dailyView(),
                  _weeklyView(),
                  _monthlyView(),
                ],
              ),
            ),
            
            _buildActionFooter(context),
          ],
        ),
      ),
    );
  }

  Widget _dailyView() {
    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        _timelineEvent('08:30 AM', 'Stable Vitals Check', 'Blood Pressure: 118/78 mmHg', Icons.check_circle_rounded, Colors.green),
        _timelineEvent('12:00 PM', 'Medication Taken', '50mg Losartan Potassium', Icons.medication_rounded, Colors.orange),
        _timelineEvent('03:15 PM', 'BP Spike Alert', 'Systolic reach 142/90 mmHg', Icons.warning_rounded, Colors.red),
        _timelineEvent('06:00 PM', 'Recovery Exercises', '15 min arm movement therapy', Icons.accessibility_new_rounded, Colors.blue),
      ],
    );
  }

  Widget _weeklyView() {
    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        _summaryCard('Avg Blood Pressure', '124/82', 'Optimal Range', Colors.green),
        const SizedBox(height: 16),
        _summaryCard('Recovery Milestones', '+12%', 'Advanced arm mobility', Colors.blue),
        const SizedBox(height: 16),
        _summaryCard('Critical Alerts', '2', 'High BP recorded on Tues/Thurs', Colors.red),
        const SizedBox(height: 24),
        const Text('WEEKLY TIMELINE', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w900, color: Colors.grey, letterSpacing: 1)),
        const SizedBox(height: 16),
        _timelineEvent('Aug 12', 'Weekly doctor telehealth', 'Adjusted dosage for Losartan', Icons.video_call_rounded, Colors.indigo),
        _timelineEvent('Aug 10', 'Vitals stability achieved', 'Longest stable period (48h)', Icons.star_rounded, Colors.amber),
      ],
    );
  }

  Widget _monthlyView() {
    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        _historyItem('MRI Brain Scan', 'Aug 9, 2025', 'Status: Stable stroke area', Icons.biotech_rounded),
        _historyItem('Carotid Doppler', 'Aug 1, 2025', 'Results: Normal blood flow', Icons.waves_rounded),
        _historyItem('Blood Work (Lipids)', 'July 24, 2025', 'Cholesterol within limits', Icons.science_rounded),
        _historyItem('Initial Diagnosis', 'July 15, 2025', 'Ischemic Stroke - Right side', Icons.emergency_rounded),
      ],
    );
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
                    Text(date, style: TextStyle(color: Colors.grey.shade500, fontSize: 11, fontWeight: FontWeight.w700)),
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
