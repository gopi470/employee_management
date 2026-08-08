import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/constants/app_colors.dart';
import '../../core/providers/auth_provider.dart';
import '../../core/providers/settings_provider.dart';
import '../../shared/widgets/app_buttons.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authProvider);
    final settingsState = ref.watch(settingsProvider);
    final user = authState.currentUser ?? {};
    final isDark = settingsState.themeMode == ThemeMode.dark;

    return Scaffold(
      appBar: AppBar(title: const Text('My Profile & Settings')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            CircleAvatar(
              radius: 44,
              backgroundImage: NetworkImage(user['avatar'] ?? 'https://i.pravatar.cc/150?img=11'),
            ),
            const SizedBox(height: 12),
            Text(user['name'] ?? 'Ahmed Al-Mansoori', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            Text('${user['roleLabel'] ?? "Lead Driver"} • ${user['department'] ?? "Logistics"} (${user['id'] ?? "EMP001"})', style: const TextStyle(fontSize: 13, color: AppColors.textSecondaryLight)),

            const SizedBox(height: 24),
            Card(
              child: Column(
                children: [
                  _buildSettingTile(
                    icon: Icons.brightness_6_outlined,
                    title: 'Dark Theme Mode',
                    subtitle: isDark ? 'Dark mode enabled' : 'Light mode enabled',
                    trailing: Switch(
                      value: isDark,
                      onChanged: (val) {
                        ref.read(settingsProvider.notifier).toggleTheme(val ? ThemeMode.dark : ThemeMode.light);
                      },
                    ),
                  ),
                  const Divider(height: 1),
                  _buildSettingTile(
                    icon: Icons.person_outline,
                    title: 'Personal Information',
                    subtitle: 'Name, Mobile, Emergency Contact',
                  ),
                  const Divider(height: 1),
                  _buildSettingTile(
                    icon: Icons.lock_outline,
                    title: 'Security & Password',
                    subtitle: 'Change Password, Biometric Auth',
                  ),
                  const Divider(height: 1),
                  _buildSettingTile(
                    icon: Icons.language,
                    title: 'Language Options',
                    subtitle: settingsState.languageCode == 'en' ? 'English (US)' : 'Arabic (العربية)',
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),
            AppSecondaryButton(
              text: 'Sign Out of Account',
              icon: Icons.logout_rounded,
              onPressed: () => ref.read(authProvider.notifier).logout(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSettingTile({
    required IconData icon,
    required String title,
    required String subtitle,
    Widget? trailing,
  }) {
    return ListTile(
      leading: Icon(icon, color: AppColors.primary),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
      subtitle: Text(subtitle, style: const TextStyle(fontSize: 12)),
      trailing: trailing ?? const Icon(Icons.chevron_right),
    );
  }
}
