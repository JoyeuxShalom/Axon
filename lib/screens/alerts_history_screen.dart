import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../axon_theme.dart';
import '../services/api_service.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../widgets/shared/helpers.dart';
import 'package:url_launcher/url_launcher.dart';

class AlertsHistoryScreen extends StatefulWidget {
  const AlertsHistoryScreen({super.key});

  static const routeName = '/alerts-history';

  @override
  State<AlertsHistoryScreen> createState() => _AlertsHistoryScreenState();
}

class _AlertsHistoryScreenState extends State<AlertsHistoryScreen> {
  @override
  Widget build(BuildContext context) {
    final int initialIndex = (ModalRoute.of(context)?.settings.arguments as int?) ?? 0;

    return DefaultTabController(
      initialIndex: initialIndex,
      length: 3,
      child: Scaffold(
        backgroundColor: AxonColors.pageBgAlt,
        appBar: AppBar(
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 20),
            onPressed: () => Navigator.of(context).maybePop(),
          ),
          title: const Text('Alerts History'),
          bottom: const TabBar(
            labelColor: AxonColors.primaryRed,
            unselectedLabelColor: Colors.grey,
            indicatorColor: AxonColors.primaryRed,
            labelStyle: TextStyle(fontWeight: FontWeight.w800, fontSize: 13),
            unselectedLabelStyle: TextStyle(fontWeight: FontWeight.w700, fontSize: 13),
            tabs: [
              Tab(text: 'All Alerts'),
              Tab(text: 'Unresolved'),
              Tab(text: 'Critical Only'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _AlertList(filter: 'all'),
            _AlertList(filter: 'unresolved'),
            _AlertList(filter: 'critical'),
          ],
        ),
      ),
    );
  }
}

class _AlertList extends StatefulWidget {
  final String filter;
  const _AlertList({required this.filter});

  @override
  State<_AlertList> createState() => _AlertListState();
}

class _AlertListState extends State<_AlertList> {
  Key _refreshKey = UniqueKey();

  void _refresh() {
    setState(() {
      _refreshKey = UniqueKey();
    });
  }

  @override
  Widget build(BuildContext context) {
    final api = Provider.of<ApiService>(context);
    final user = FirebaseAuth.instance.currentUser;

    if (user == null) return const Center(child: Text('Please log in'));

    return FutureBuilder(
      key: _refreshKey,
      future: api.getAlerts(
        user.uid,
        severity: widget.filter == 'critical' ? 'critical' : null,
      ),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        if (snapshot.hasError) {
          return Center(child: Text('Error: ${snapshot.error}'));
        }

        List alerts = snapshot.data?.data as List? ?? [];
        
        // Manual filter for unresolved if needed
        if (widget.filter == 'unresolved') {
          alerts = alerts.where((a) => a['status'] != 'resolved').toList();
        }

        if (alerts.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.check_circle_outline_rounded, size: 64, color: Colors.grey.shade300),
                const SizedBox(height: 16),
                const Text('No alerts found', style: TextStyle(color: Colors.grey, fontWeight: FontWeight.w600)),
              ],
            ),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.all(22),
          itemCount: alerts.length,
          itemBuilder: (context, index) {
            final a = alerts[index];
            final severity = a['severity']?.toString().toLowerCase() ?? 'low';
            final isResolved = a['status'] == 'resolved';

            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: _alertCard(
                context,
                a['id'],
                '${severity[0].toUpperCase()}${severity.substring(1)} Risk Alert',
                formatTimestamp(a['timestamp']),
                a['title'] ?? 'Abnormal Activity',
                a['message'] ?? '',
                isResolved,
                _getColorForSeverity(severity),
              ),
            );
          },
        );
      },
    );
  }

  Color _getColorForSeverity(String severity) {
    switch (severity) {
      case 'critical': return AxonColors.primaryRed;
      case 'medium': return Colors.orange.shade800;
      default: return Colors.blue.shade600;
    }
  }

  Widget _alertCard(BuildContext context, String id, String alertLevel, String time, String title, String desc, bool addressed, Color color) {
    return Container(
      decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: AxonColors.borderLight, width: 1.5),
          boxShadow: [BoxShadow(color: color.withOpacity(0.08), blurRadius: 15, offset: const Offset(0, 6))]),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              color: color.withOpacity(0.05),
              child: Row(
                children: [
                  Icon(Icons.error_outline_rounded, size: 18, color: color),
                  const SizedBox(width: 8),
                  Expanded(child: Text(alertLevel.toUpperCase(), style: TextStyle(color: color, fontWeight: FontWeight.w900, fontSize: 11, letterSpacing: 0.5))),
                  StatusBadge(isAddressed: addressed),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                    Expanded(child: Text(title, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 16, color: AxonColors.heading))),
                    Text(time, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: Colors.grey)),
                  ]),
                  const SizedBox(height: 8),
                  Text(desc, style: const TextStyle(fontSize: 13, color: AxonColors.bodyGrey, height: 1.4, fontWeight: FontWeight.w500)),
                  const SizedBox(height: 16),
                  Row(children: [
                    TextButton(
                      onPressed: addressed ? null : () => _resolveAlert(context, id),
                      child: Text(addressed ? 'Resolved' : 'Mark as Resolved', style: TextStyle(color: addressed ? Colors.grey : color, fontWeight: FontWeight.w800, fontSize: 13)),
                    ),
                    const Spacer(),
                    Container(
                      decoration: BoxDecoration(
                        color: AxonColors.pageBgAlt,
                        shape: BoxShape.circle,
                      ),
                      child: IconButton(
                        icon: const Icon(Icons.share_rounded, size: 18, color: AxonColors.heading),
                        onPressed: () => _showShareSheet(context, title, desc),
                      ),
                    ),
                  ]),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showShareSheet(BuildContext context, String title, String desc) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(child: Container(width: 40, height: 4, decoration: BoxDecoration(color: Colors.grey[300], borderRadius: BorderRadius.circular(2)))),
            const SizedBox(height: 24),
            const Text('Share Alert Details', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: AxonColors.heading)),
            const SizedBox(height: 8),
            Text('Select who you want to share this health alert with.', style: TextStyle(color: Colors.grey[600], fontWeight: FontWeight.w500)),
            const SizedBox(height: 32),
            _shareOption(context, 'Family Members', Icons.family_restroom_rounded, Colors.blue, title, desc),
            _shareOption(context, 'Primary Doctor', Icons.medical_services_rounded, Colors.red, title, desc),
            _shareOption(context, 'Friends', Icons.people_rounded, Colors.orange, title, desc),
            _shareOption(context, 'Others', Icons.more_horiz_rounded, Colors.teal, title, desc),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Cancel', style: TextStyle(color: Colors.grey, fontWeight: FontWeight.w700)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _shareOption(BuildContext context, String title, IconData icon, Color color, String alertTitle, String alertDesc) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(12)),
        child: Icon(icon, color: color, size: 22),
      ),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 16, color: AxonColors.heading)),
      trailing: const Icon(Icons.chevron_right_rounded, color: Colors.grey),
      onTap: () {
        Navigator.pop(context);
        _showShareChannelsSheet(context, title, alertTitle, alertDesc);
      },
    );
  }

  void _showShareChannelsSheet(BuildContext context, String recipient, String title, String desc) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(child: Container(width: 40, height: 4, decoration: BoxDecoration(color: Colors.grey[300], borderRadius: BorderRadius.circular(2)))),
            const SizedBox(height: 24),
            Text('Share with $recipient', style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: AxonColors.heading)),
            const SizedBox(height: 8),
            const Text('Choose your preferred communication channel.', style: TextStyle(color: Colors.grey, fontWeight: FontWeight.w500)),
            const SizedBox(height: 32),
            _channelTile(context, 'WhatsApp', Icons.chat_bubble_rounded, const Color(0xFF25D366), recipient, title, desc),
            _channelTile(context, 'Email Address', Icons.email_rounded, Colors.blue.shade700, recipient, title, desc),
            _channelTile(context, 'Phone (SMS)', Icons.sms_rounded, Colors.orange.shade700, recipient, title, desc),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                style: axonPrimaryButtonStyle().copyWith(
                  backgroundColor: WidgetStateProperty.all(Colors.grey.shade100),
                  foregroundColor: WidgetStateProperty.all(AxonColors.heading),
                ),
                child: const Text('Back'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _channelTile(BuildContext context, String name, IconData icon, Color color, String recipient, String alertTitle, String alertDesc) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(vertical: 4),
      leading: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(12)),
        child: Icon(icon, color: color, size: 22),
      ),
      title: Text(name, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 16)),
      trailing: const Icon(Icons.send_rounded, color: AxonColors.primaryRed, size: 20),
      onTap: () async {
        Navigator.pop(context);
        
        final String message = "Axon Health Alert: $alertTitle\n\nDetails: $alertDesc\n\nShared with $recipient.";
        Uri? url;

        if (name == 'WhatsApp') {
          url = Uri.parse("whatsapp://send?text=${Uri.encodeComponent(message)}");
        } else if (name == 'Email Address') {
          url = Uri.parse("mailto:?subject=${Uri.encodeComponent("Axon Health Alert: $alertTitle")}&body=${Uri.encodeComponent(message)}");
        } else if (name == 'Phone (SMS)') {
          url = Uri.parse("sms:?body=${Uri.encodeComponent(message)}");
        }

        if (url != null) {
          if (await canLaunchUrl(url)) {
            await launchUrl(url);
          } else {
            // Fallback for web or if protocol fails
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(
              content: Text('Could not launch $name. Check if the app is installed.'),
              backgroundColor: Colors.red.shade700,
            ));
          }
        }
      },
    );
  }

  Future<void> _resolveAlert(BuildContext context, String id) async {
    try {
      final api = Provider.of<ApiService>(context, listen: false);
      await api.resolveAlert(id);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Alert resolved successfully')));
        _refresh();
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error: $e')));
      }
    }
  }
}

class StatusBadge extends StatelessWidget {
  final bool isAddressed;
  const StatusBadge({super.key, required this.isAddressed});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: isAddressed ? Colors.green.withOpacity(0.1) : Colors.orange.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        isAddressed ? 'RESOLVED' : 'PENDING',
        style: TextStyle(
          color: isAddressed ? Colors.green : Colors.orange,
          fontSize: 9,
          fontWeight: FontWeight.w900,
        ),
      ),
    );
  }
}
