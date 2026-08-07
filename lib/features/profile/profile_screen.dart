import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../shared/widgets/app_buttons.dart';

class ProfileScreen extends StatelessWidget {
  final VoidCallback onLogout;

  const ProfileScreen({super.key, required this.onLogout});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Profile & Settings')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const CircleAvatar(
              radius: 44,
              backgroundImage: NetworkImage('https://i.pravatar.cc/150?img=11'),
            ),
            const SizedBox(height: 12),
            const Text('Ahmed Al-Mansoori', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const Text('Lead Driver • Logistics Division (EMP001)', style: TextStyle(fontSize: 13, color: AppColors.textSecondaryLight)),

            const SizedBox(height: 24),
            Card(
              child: Column(
                children: [
                  _buildSettingTile(Icons.person_outline, 'Personal Information', 'Name, Mobile, Emergency Contact'),
                  const Divider(height: 1),
                  _buildSettingTile(Icons.lock_outline, 'Security & Password', 'Change Password, Biometric Auth'),
                  const Divider(height: 1),
                  _buildSettingTile(Icons.notifications_none, 'Notification Preferences', 'Push alerts, Email digests'),
                  const Divider(height: 1),
                  _buildSettingTile(Icons.language, 'Language Options', 'English (US), Arabic (العربية)'),
                ],
              ),
            ),

            const SizedBox(height: 24),
            AppSecondaryButton(
              text: 'Sign Out of Account',
              icon: Icons.logout_rounded,
              onPressed: onLogout,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSettingTile(IconData icon, String title, String subtitle) {
    return ListTile(
      leading: Icon(icon, color: AppColors.primary),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
      subtitle: Text(subtitle, style: const TextStyle(fontSize: 12)),
      trailing: const Icon(Icons.chevron_right),
    );
  }
}
