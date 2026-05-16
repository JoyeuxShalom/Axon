import 'package:flutter/material.dart';
import '../axon_theme.dart';
import 'package:url_launcher/url_launcher.dart';

class AlertDetailScreen extends StatelessWidget {
  static const routeName = '/alert-detail';

  const AlertDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final Map<String, dynamic> args = ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;
    
    final IconData icon = args['icon'];
    final String title = args['title'];
    final String status = args['status'];
    final Color statusColor = args['statusColor'];
    final String dateTime = args['dateTime'];
    final String description = args['description'];

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Alert Details'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: statusColor.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: statusColor, size: 48),
              ),
            ),
            const SizedBox(height: 24),
            Center(
              child: Column(
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w900,
                      color: AxonColors.heading,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                    decoration: BoxDecoration(
                      color: statusColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      status,
                      style: TextStyle(
                        color: statusColor,
                        fontWeight: FontWeight.w900,
                        fontSize: 12,
                        letterSpacing: 1.0,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    dateTime,
                    style: TextStyle(
                      color: Colors.grey.shade500,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 40),
            const Text(
              'DESCRIPTION',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w900,
                color: Colors.grey,
                letterSpacing: 1.5,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              description,
              style: const TextStyle(
                fontSize: 16,
                color: AxonColors.heading,
                height: 1.6,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 40),
            const Text(
              'ACTION TAKEN',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w900,
                color: Colors.grey,
                letterSpacing: 1.5,
              ),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFF5F7F9),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  const Icon(Icons.info_outline_rounded, color: Colors.blueGrey, size: 20),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'No actions have been logged for this alert yet.',
                      style: TextStyle(
                        color: Colors.grey.shade700,
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 60),
            ElevatedButton(
              onPressed: () => _showShareSheet(context, title, description),
              style: ElevatedButton.styleFrom(
                backgroundColor: AxonColors.primaryRed,
                foregroundColor: Colors.white,
                minimumSize: const Size.fromHeight(56),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                elevation: 0,
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.share_rounded, size: 20),
                  SizedBox(width: 12),
                  Text(
                    'SHARE ALERT',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w900),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            OutlinedButton(
              onPressed: () => Navigator.pop(context),
              style: OutlinedButton.styleFrom(
                minimumSize: const Size.fromHeight(56),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                side: BorderSide(color: Colors.grey.shade300),
              ),
              child: const Text(
                'CLOSE',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w900, color: Colors.grey),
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
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.grey.shade100,
                  foregroundColor: AxonColors.heading,
                  minimumSize: const Size.fromHeight(50),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  elevation: 0,
                ),
                child: const Text('Back', style: TextStyle(fontWeight: FontWeight.w700)),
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
}
