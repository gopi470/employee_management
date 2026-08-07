import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../shared/widgets/app_buttons.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Notifications Inbox')),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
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
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: color.withOpacity(0.15),
          child: Icon(icon, color: color, size: 20),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 4),
            Text(body, style: const TextStyle(fontSize: 12)),
            const SizedBox(height: 4),
            Text(time, style: const TextStyle(fontSize: 10, color: AppColors.textSecondaryLight)),
          ],
        ),
      ),
    );
  }
}
