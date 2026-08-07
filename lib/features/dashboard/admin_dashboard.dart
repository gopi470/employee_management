import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../shared/widgets/app_cards.dart';

class AdminDashboard extends StatelessWidget {
  final VoidCallback onLogout;

  const AdminDashboard({super.key, required this.onLogout});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text('Khalid Al-Thani', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
            Text('Operations Director • Super Admin', style: TextStyle(fontSize: 11, color: AppColors.textSecondaryLight)),
          ],
        ),
        actions: [
          IconButton(icon: const Icon(Icons.logout_rounded), onPressed: onLogout),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              color: AppColors.primary,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  children: [
                    const Icon(Icons.admin_panel_settings_rounded, color: Colors.white, size: 36),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text('System Operational Status', style: TextStyle(color: Colors.white70, fontSize: 12)),
                          SizedBox(height: 2),
                          Text('All Systems Healthy', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                        ],
                      ),
                    ),
                    const AppStatusBadge(status: 'Online', customColor: AppColors.success),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),
            Text('System Master Configs', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 12),
            ListView(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                _buildConfigTile(context, Icons.category_outlined, 'Employee Categories & Roles', 'Manage Driver, Office, Cleaning Staff roles'),
                _buildConfigTile(context, Icons.policy_outlined, 'Leave Rules & Policies', 'Configure max annual leave, sick leave limits'),
                _buildConfigTile(context, Icons.checklist_outlined, 'Vehicle Inspection Master Checklist', 'Edit daily inspection checklist items'),
                _buildConfigTile(context, Icons.campaign_outlined, 'Broadcast Notification Dispatcher', 'Send company-wide push announcements'),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildConfigTile(BuildContext context, IconData icon, String title, String subtitle) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: AppColors.primaryContainer,
          child: Icon(icon, color: AppColors.primary),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
        subtitle: Text(subtitle, style: const TextStyle(fontSize: 12)),
        trailing: const Icon(Icons.chevron_right),
      ),
    );
  }
}
