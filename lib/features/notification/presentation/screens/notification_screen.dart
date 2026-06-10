import 'package:flutter/material.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../widgets/notification_item_tile.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  // Mock tracking list architecture for incoming transaction pushes
  final List<Map<String, dynamic>> _notifications = [
    {
      'id': '1',
      'title': 'Booking Confirmed!',
      'description':
          'Your premium professional execution package has been safely scheduled for June 3rd at 10:00 AM.',
      'timestamp': '2m ago',
      'type': 'booking',
      'isRead': false,
    },
    {
      'id': '2',
      'title': 'Payment Success via M-Pesa',
      'description':
          'Transaction reference ID MP827391849 confirmed. Total cost clearance received securely.',
      'timestamp': '1h ago',
      'type': 'payment',
      'isRead': false,
    },
    {
      'id': '3',
      'title': 'Special Discount inside!',
      'description':
          'Enjoy up to 15% off on your next residential dashboard configuration order. Voucher code: NEXT15.',
      'timestamp': '1d ago',
      'type': 'promo',
      'isRead': true,
    },
  ];

  void _markAllAsRead() {
    setState(() {
      for (var item in _notifications) {
        item['isRead'] = true;
      }
    });
  }

  void _toggleItemRead(int index) {
    setState(() {
      _notifications[index]['isRead'] = true;
    });
  }

  // Pure styling layout helper to map notification categories to material items
  Map<String, dynamic> _getStyleParameters(String type, ThemeData theme) {
    switch (type) {
      case 'booking':
        return {
          'icon': Icons.calendar_today_rounded,
          'color': theme.colorScheme.primary,
          'bg': theme.colorScheme.primaryContainer.withValues(alpha: 0.3),
        };
      case 'payment':
        return {
          'icon': Icons.payment_rounded,
          'color': Colors.green,
          'bg': Colors.green.withValues(alpha: 0.15),
        };
      case 'promo':
      default:
        return {
          'icon': Icons.local_offer_outlined,
          'color': Colors.amber.shade800,
          'bg': Colors.amber.withValues(alpha: 0.15),
        };
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.colorScheme.surface,
      appBar: AppBar(
        backgroundColor: theme.colorScheme.surface,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 18),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Notifications',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        actions: [
          TextButton(
            onPressed: _markAllAsRead,
            child: Text(
              'Clear All',
              style: TextStyle(
                color: theme.colorScheme.primary,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: AppDimensions.maxDashboardWidth,
            ),
            child: _notifications.isEmpty
                ? _buildEmptyState(theme)
                : ListView.separated(
                    padding: const EdgeInsets.all(AppDimensions.paddingM),
                    itemCount: _notifications.length,
                    separatorBuilder: (context, index) => AppDimensions.gapM,
                    itemBuilder: (context, index) {
                      final item = _notifications[index];
                      final style = _getStyleParameters(item['type'], theme);

                      return NotificationItemTile(
                        title: item['title'],
                        description: item['description'],
                        timestamp: item['timestamp'],
                        icon: style['icon'],
                        iconColor: style['color'],
                        iconBackgroundColor: style['bg'],
                        isRead: item['isRead'],
                        onTap: () => _toggleItemRead(index),
                      );
                    },
                  ),
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyState(ThemeData theme) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(
          Icons.notifications_off_outlined,
          size: 64,
          color: theme.colorScheme.outline,
        ),
        AppDimensions.gapM,
        Text(
          'All Caught Up!',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        AppDimensions.gapXS,
        Text(
          'Your active system transaction log is currently empty.',
          style: theme.textTheme.bodyMedium?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}
