import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/date_formatter.dart';
import '../../core/widgets/loading_widget.dart';
import '../../core/widgets/status_badge.dart';
import '../../models/notification_model.dart';
import '../../providers/notification_provider.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _load());
  }

  void _load() {
    context.read<NotificationProvider>().loadNotifications();
  }

  @override
  Widget build(BuildContext context) {
    final notifProv = context.watch<NotificationProvider>();

    return Scaffold(
      backgroundColor: AppTheme.backgroundLight,
      appBar: AppBar(
        title: const Text('Notifications'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh, color: Colors.white),
            onPressed: _load,
          ),
        ],
      ),
      body: notifProv.isLoading
          ? const LoadingWidget()
          : notifProv.error != null
              ? ErrorState(message: notifProv.error!, onRetry: _load)
              : notifProv.notifications.isEmpty
                  ? const EmptyState(
                      message: 'No notifications yet',
                      icon: Icons.notifications_off_outlined,
                    )
                  : RefreshIndicator(
                      color: AppTheme.primaryGreen,
                      onRefresh: () async => _load(),
                      child: ListView.builder(
                        padding: const EdgeInsets.all(16),
                        itemCount: notifProv.notifications.length,
                        itemBuilder: (_, i) =>
                            _NotificationCard(
                                notification: notifProv.notifications[i]),
                      ),
                    ),
    );
  }
}

class _NotificationCard extends StatelessWidget {
  final NotificationModel notification;
  const _NotificationCard({required this.notification});

  @override
  Widget build(BuildContext context) {
    final n = notification;
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 20,
                  backgroundColor: _channelColor(n.channel).withOpacity(0.1),
                  child: Text(
                    n.channelIcon,
                    style: const TextStyle(fontSize: 16),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        n.messageType.replaceAll('_', ' '),
                        style: const TextStyle(
                            fontWeight: FontWeight.w700, fontSize: 14),
                      ),
                      Text(
                        '${n.channel} • ${DateFormatter.timeAgo(n.sentAt ?? DateTime.now())}',
                        style: const TextStyle(
                            fontSize: 11, color: AppTheme.textSecondary),
                      ),
                    ],
                  ),
                ),
                StatusBadge(status: n.status),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              n.messageBody,
              style: const TextStyle(
                  fontSize: 13, color: AppTheme.textSecondary),
            ),
          ],
        ),
      ),
    );
  }

  Color _channelColor(String channel) {
    switch (channel) {
      case 'WHATSAPP':
        return const Color(0xFF25D366);
      case 'EMAIL':
        return const Color(0xFF1565C0);
      case 'PUSH':
        return AppTheme.accentAmber;
      default:
        return AppTheme.textSecondary;
    }
  }
}
