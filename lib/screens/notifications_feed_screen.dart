import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/api_service.dart';
import '../widgets/shared/helpers.dart';
import '../axon_theme.dart';

class NotificationsFeedScreen extends StatefulWidget {
  final VoidCallback? onBack;
  const NotificationsFeedScreen({super.key, this.onBack});

  static const routeName = '/notifications-feed';

  @override
  State<NotificationsFeedScreen> createState() => _NotificationsFeedScreenState();
}

class _NotificationsFeedScreenState extends State<NotificationsFeedScreen> {
  bool _isMarkingRead = false;

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_rounded, color: AxonColors.heading),
            onPressed: widget.onBack ??
                () {
                  if (Navigator.of(context).canPop()) {
                    Navigator.of(context).pop();
                  }
                },
          ),
          title: const Text('Notifications',
              style: TextStyle(
                  fontWeight: FontWeight.w900,
                  fontSize: 20,
                  color: AxonColors.heading)),
          centerTitle: true,
          actions: [
            if (_isMarkingRead)
              const Center(child: SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2)))
            else
              IconButton(
                icon: const Icon(Icons.check_box_outlined, color: AxonColors.heading),
                onPressed: _markAllAsRead,
              ),
            const SizedBox(width: 8),
          ],
          bottom: const TabBar(
            indicatorColor: AxonColors.primaryRed,
            indicatorSize: TabBarIndicatorSize.label,
            labelColor: AxonColors.navy,
            unselectedLabelColor: AxonColors.bodyGrey,
            labelStyle: TextStyle(fontWeight: FontWeight.w800, fontSize: 13),
            tabs: [
              Tab(text: 'All'),
              Tab(text: 'Health'),
              Tab(text: 'System'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _NotificationList(filter: null),
            _NotificationList(filter: 'health'),
            _NotificationList(filter: 'system'),
          ],
        ),
      ),
    );
  }

  Future<void> _markAllAsRead() async {
    setState(() => _isMarkingRead = true);
    try {
      final api = Provider.of<ApiService>(context, listen: false);
      await api.markAllNotificationsAsRead();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('All notifications marked as read')),
        );
      }
    } catch (e) {
      print('Error marking all as read: $e');
    } finally {
      if (mounted) setState(() => _isMarkingRead = false);
    }
  }
}

class _NotificationList extends StatelessWidget {
  final String? filter;
  const _NotificationList({this.filter});

  @override
  Widget build(BuildContext context) {
    final api = Provider.of<ApiService>(context);
    
    return FutureBuilder(
      future: api.getNotifications(type: filter),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        
        if (snapshot.hasError) {
          return Center(child: Text('Error: ${snapshot.error}'));
        }

        final notifications = snapshot.data?.data as List? ?? [];
        
        if (notifications.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.notifications_off_outlined, size: 64, color: Colors.grey.shade300),
                const SizedBox(height: 16),
                const Text('No notifications yet', style: TextStyle(color: Colors.grey, fontWeight: FontWeight.w600)),
              ],
            ),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
          itemCount: notifications.length,
          itemBuilder: (context, index) {
            final n = notifications[index];
            return _NotificationFeedTile(
              icon: _getIconForType(n['type']),
              color: _getColorForType(n['type']),
              title: n['title'] ?? 'Notification',
              subtitle: n['message'] ?? '',
              time: formatTimestamp(n['timestamp']),
              isCritical: n['isCritical'] ?? false,
              isRead: n['isRead'] ?? false,
            );
          },
        );
      },
    );
  }

  IconData _getIconForType(String? type) {
    switch (type) {
      case 'health': return Icons.monitor_heart_rounded;
      case 'system': return Icons.settings_rounded;
      default: return Icons.notifications_rounded;
    }
  }

  Color _getColorForType(String? type) {
    switch (type) {
      case 'health': return Colors.red;
      case 'system': return Colors.blueGrey;
      default: return Colors.blue;
    }
  }
}

class _NotificationFeedTile extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String title;
  final String subtitle;
  final String time;
  final bool isCritical;
  final bool isRead;

  const _NotificationFeedTile({
    required this.icon,
    required this.color,
    required this.title,
    required this.subtitle,
    required this.time,
    this.isCritical = false,
    this.isRead = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: isCritical ? Colors.red.shade50.withOpacity(0.5) : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.black.withOpacity(0.05)),
        boxShadow: isRead ? null : [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          )
        ],
      ),
      child: Stack(
        children: [
          if (isCritical)
            Positioned(
              left: 0,
              top: 12,
              bottom: 12,
              width: 4,
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.red,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(icon, color: color, size: 24),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Row(
                              children: [
                                Text(
                                  title,
                                  style: TextStyle(
                                    fontWeight: isRead ? FontWeight.w700 : FontWeight.w900,
                                    fontSize: 15,
                                    color: AxonColors.heading,
                                  ),
                                ),
                                if (!isRead) ...[
                                  const SizedBox(width: 8),
                                  Container(
                                    width: 8,
                                    height: 8,
                                    decoration: const BoxDecoration(
                                      color: AxonColors.primaryRed,
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                ],
                              ],
                            ),
                          ),
                          Text(
                            time,
                            style: TextStyle(
                              fontSize: 11,
                              color: AxonColors.bodyGrey.withOpacity(0.7),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        subtitle,
                        style: TextStyle(
                          fontSize: 12.5,
                          color: isRead ? AxonColors.bodyGrey : AxonColors.heading.withOpacity(0.8),
                          height: 1.4,
                        ),
                      ),
                    ],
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
