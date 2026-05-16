import 'package:flutter/material.dart';
import '../../axon_theme.dart';
import '../../screens/alert_detail_screen.dart';
import 'package:url_launcher/url_launcher.dart';

class EmbeddedAlertsHistoryTab extends StatefulWidget {
  final VoidCallback onBack;
  final Function(int)? onTabChange;
  
  const EmbeddedAlertsHistoryTab({
    super.key, 
    required this.onBack,
    this.onTabChange,
  });

  @override
  State<EmbeddedAlertsHistoryTab> createState() => _EmbeddedAlertsHistoryTabState();
}

class _EmbeddedAlertsHistoryTabState extends State<EmbeddedAlertsHistoryTab> {
  String _selectedFilter = 'ALL RECORDS';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // Custom Header Bar
            _buildCustomAppBar(),
            
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                children: [
                  const SizedBox(height: 24),
                  // "SAFETY MONITOR" Subtitle
                  Text(
                    'SAFETY MONITOR',
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w900,
                      color: AxonColors.primaryRed.withOpacity(0.8),
                      letterSpacing: 1.2,
                    ),
                  ),
                  const SizedBox(height: 8),
                  // "Alerts History" Title
                  const Text(
                    'Alerts History',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.w900,
                      color: AxonColors.heading,
                    ),
                  ),
                  const SizedBox(height: 24),
                  
                  // Search and Filter Bar
                  _buildSearchAndFilter(),
                  const SizedBox(height: 24),
                  
                  // Filter Chips
                  _buildFilterChips(),
                  const SizedBox(height: 24),
                  
                  // Alert Cards
                  _alertCard(
                    icon: Icons.monitor_heart_rounded,
                    title: 'Heart Rate Spike',
                    status: 'CRITICAL',
                    statusColor: AxonColors.primaryRed,
                    dateTime: '12 OCT 2023 • 14:22',
                    description: 'Significant elevation detected: 142 BPM while resting. Sustained for 4 minutes.',
                  ),
                  _alertCard(
                    icon: Icons.speed_rounded,
                    title: 'BP Fluctuation',
                    status: 'WARNING',
                    statusColor: Colors.orange.shade700,
                    dateTime: '11 OCT 2023 • 09:15',
                    description: 'Blood pressure reading of 145/95 mmHg. Slightly higher than your baseline average.',
                  ),
                  _alertCard(
                    icon: Icons.air_rounded,
                    title: 'SpO2 Drop',
                    status: 'STABLE',
                    statusColor: Colors.teal.shade400,
                    dateTime: '10 OCT 2023 • 23:45',
                    description: 'Oxygen saturation briefly touched 92% during sleep. Returned to normal within 60s.',
                  ),
                  
                  const SizedBox(height: 32),
                  // "END OF HISTORY" indicator
                  Center(
                    child: Column(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: Colors.grey.shade300,
                              width: 1.5,
                              style: BorderStyle.solid,
                            ),
                          ),
                          child: Icon(Icons.history_rounded, color: Colors.grey.shade400, size: 24),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'END OF HISTORY',
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w800,
                            color: Colors.grey.shade400,
                            letterSpacing: 1.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 48),
                ],
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddManualAlertSheet(context),
        backgroundColor: AxonColors.primaryRed,
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: const Icon(Icons.add, color: Colors.white, size: 30),
      ),
    );
  }

  void _showAddManualAlertSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom + 32,
          top: 32,
          left: 24,
          right: 24,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(child: Container(width: 40, height: 4, decoration: BoxDecoration(color: Colors.grey[300], borderRadius: BorderRadius.circular(2)))),
            const SizedBox(height: 24),
            const Text('Log Manual Incident', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900, color: AxonColors.heading)),
            const SizedBox(height: 8),
            const Text('Record a health event that was not automatically detected.', style: TextStyle(color: Colors.grey, fontWeight: FontWeight.w500)),
            const SizedBox(height: 32),
            
            _textFieldLabel('Incident Title'),
            TextField(
              decoration: _inputDecoration('e.g., Shortness of breath'),
            ),
            const SizedBox(height: 20),
            
            _textFieldLabel('Severity Level'),
            DropdownButtonFormField<String>(
              decoration: _inputDecoration('Select severity'),
              items: ['Low Risk', 'Warning', 'Critical'].map((s) => DropdownMenuItem(value: s, child: Text(s))).toList(),
              onChanged: (v) {},
            ),
            const SizedBox(height: 20),
            
            _textFieldLabel('Description & Symptoms'),
            TextField(
              maxLines: 3,
              decoration: _inputDecoration('Describe how you feel...'),
            ),
            const SizedBox(height: 40),
            
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                    content: Text('Manual incident logged successfully'),
                    backgroundColor: Colors.green,
                  ));
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AxonColors.primaryRed,
                  foregroundColor: Colors.white,
                  minimumSize: const Size.fromHeight(56),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  elevation: 0,
                ),
                child: const Text('Save Record', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 16)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _textFieldLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8, left: 4),
      child: Text(
        text,
        style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 13, color: AxonColors.heading),
      ),
    );
  }

  InputDecoration _inputDecoration(String hint) {
    return InputDecoration(
      hintText: hint,
      filled: true,
      fillColor: const Color(0xFFF5F7F9),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
    );
  }

  Widget _buildCustomAppBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(bottom: BorderSide(color: Colors.grey.withOpacity(0.05))),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
            onPressed: widget.onBack,
            icon: const Icon(Icons.arrow_back_ios_new_rounded, color: AxonColors.heading, size: 22),
          ),
          // "VITAL PULSE" branding removed per user request
          const Spacer(),
          GestureDetector(
            onTap: () => widget.onTabChange?.call(3), // Navigate to Profile/Settings tab
            child: Container(
              padding: const EdgeInsets.all(2),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.teal.shade200, width: 2),
              ),
              child: const CircleAvatar(
                radius: 18,
                backgroundColor: Color(0xFFE0F2F1),
                child: Icon(Icons.person_rounded, color: Colors.teal, size: 24),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchAndFilter() {
    return Row(
      children: [
        Expanded(
          child: Container(
            height: 52,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              color: const Color(0xFFF5F7F9),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                Icon(Icons.search_rounded, color: Colors.grey.shade400, size: 22),
                const SizedBox(width: 12),
                const Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: 'Search alerts...',
                      hintStyle: TextStyle(color: Colors.grey, fontSize: 14),
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.zero,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(width: 12),
        Container(
          height: 52,
          width: 52,
          decoration: BoxDecoration(
            color: const Color(0xFFF5F7F9),
            borderRadius: BorderRadius.circular(12),
          ),
          child: IconButton(
            onPressed: () {},
            icon: const Icon(Icons.tune_rounded, color: AxonColors.heading),
          ),
        ),
      ],
    );
  }

  Widget _buildFilterChips() {
    final filters = ['ALL RECORDS', 'CRITICAL', 'HEART RATE', 'SPO2', 'BP'];
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: filters.map((filter) {
          final isSelected = _selectedFilter == filter;
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: GestureDetector(
              onTap: () => setState(() => _selectedFilter = filter),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: isSelected ? AxonColors.primaryRed : Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: isSelected ? AxonColors.primaryRed : Colors.grey.shade300,
                  ),
                ),
                child: Text(
                  filter,
                  style: TextStyle(
                    color: isSelected ? Colors.white : Colors.grey.shade600,
                    fontSize: 11,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _alertCard({
    required IconData icon,
    required String title,
    required String status,
    required Color statusColor,
    required String dateTime,
    required String description,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: IntrinsicHeight(
        child: Row(
          children: [
            // Left Accent Bar
            Container(
              width: 4,
              decoration: BoxDecoration(
                color: statusColor,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(16),
                  bottomLeft: Radius.circular(16),
                ),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: statusColor.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Icon(icon, color: statusColor, size: 20),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    title,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w900,
                                      fontSize: 16,
                                      color: AxonColors.heading,
                                    ),
                                  ),
                                  _statusBadge(status, statusColor),
                                ],
                              ),
                              const SizedBox(height: 2),
                              Text(
                                dateTime,
                                style: TextStyle(
                                  color: Colors.grey.shade500,
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(
                      description,
                      style: TextStyle(
                        color: Colors.grey.shade600,
                        fontSize: 13,
                        height: 1.4,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton(
                            onPressed: () {
                              Navigator.pushNamed(context, AlertDetailScreen.routeName, arguments: {
                                'icon': icon,
                                'title': title,
                                'status': status,
                                'statusColor': statusColor,
                                'dateTime': dateTime,
                                'description': description,
                              });
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AxonColors.primaryRed,
                              foregroundColor: Colors.white,
                              elevation: 0,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                              minimumSize: const Size.fromHeight(40),
                            ),
                            child: const Text(
                              'VIEW DETAILS',
                              style: TextStyle(fontWeight: FontWeight.w900, fontSize: 13),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Container(
                          decoration: BoxDecoration(
                            color: const Color(0xFFF5F7F9),
                            shape: BoxShape.circle,
                          ),
                          child: IconButton(
                            onPressed: () => _showShareSheet(context, title, description),
                            icon: const Icon(Icons.share_outlined, size: 18, color: Colors.blueGrey),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _statusBadge(String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: color,
          fontSize: 9,
          fontWeight: FontWeight.w900,
          letterSpacing: 0.5,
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
}
