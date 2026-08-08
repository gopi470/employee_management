import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_constants.dart';
import '../../core/services/notification_service.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Notifications Inbox')),
      body: ListView(
        padding: const EdgeInsets.symmetric(
          horizontal: AppConstants.pagePaddingH,
          vertical: AppConstants.pagePaddingV,
        ),
        children: [
          _buildNotifTile(context, 'Leave Request Approved', 'Your annual leave request (LV-2026-028) was approved by HR.', '10 mins ago', Icons.event_available, AppColors.success),
          _buildNotifTile(context, 'New Trip Assigned', 'Trip TRIP-9081 (Lusail ➔ Doha Port) has been assigned to you.', '1 hour ago', Icons.directions_car, AppColors.primary),
          _buildNotifTile(context, 'Fuel Claim Processed', 'Your fuel reimbursement (FL-8812) of 185 QAR has been paid.', 'Yesterday', Icons.local_gas_station, AppColors.secondary),
          _buildNotifTile(context, 'Company Announcement', 'Lusail HQ will undergo scheduled maintenance this Saturday.', '2 days ago', Icons.campaign, AppColors.tertiary),
        ],
      ),
    );
  }

  Widget _buildNotifTile(BuildContext context, String title, String body, String time, IconData icon, Color color) {
    return Card(
      margin: const EdgeInsets.only(bottom: AppConstants.spaceS),
      child: ListTile(
        onTap: () {
          NotificationService.instance.showNotification(
            id: title.hashCode,
            title: title,
            body: body,
          );
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Alert dispatched: $title')),
          );
        },
        leading: CircleAvatar(
          backgroundColor: color.withValues(alpha: 0.14),
          child: Icon(icon, color: color, size: AppConstants.iconS),
        ),
        title: Text(title, style: Theme.of(context).textTheme.titleSmall),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: AppConstants.spaceXS),
            Text(body, style: Theme.of(context).textTheme.bodySmall),
            const SizedBox(height: AppConstants.spaceXS),
            Text(time, style: Theme.of(context).textTheme.labelSmall),
          ],
        ),
      ),
    );
  }
}
