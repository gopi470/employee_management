import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../shared/dummy_data/mock_data.dart';
import '../../shared/widgets/app_cards.dart';

class HrDashboard extends StatelessWidget {
  final VoidCallback onLogout;

  const HrDashboard({super.key, required this.onLogout});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text('Fatima Al-Kuwari', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
            Text('HR Manager • Employee Administration', style: TextStyle(fontSize: 11, color: AppColors.textSecondaryLight)),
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
            // Analytics Overview Grid
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              childAspectRatio: 1.4,
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
              children: const [
                AppStatCard(title: 'Total Staff', value: '142', icon: Icons.badge_outlined, color: AppColors.primary),
                AppStatCard(title: 'Active Today', value: '128', icon: Icons.person_pin_circle_outlined, color: AppColors.success),
                AppStatCard(title: 'On Leave', value: '9', icon: Icons.event_busy_outlined, color: AppColors.tertiary),
                AppStatCard(title: 'Pending Leaves', value: '5', icon: Icons.pending_actions_outlined, color: AppColors.warning),
              ],
            ),

            const SizedBox(height: 24),
            Text('HR Quick Actions', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.person_add_alt_1_outlined),
                    label: const Text('Add Staff'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.map_outlined),
                    label: const Text('Live GPS Map'),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Pending Leave Approvals', style: Theme.of(context).textTheme.titleMedium),
                TextButton(onPressed: () {}, child: const Text('View All')),
              ],
            ),
            const SizedBox(height: 8),
            ...MockData.leaveRequests.map((req) => Card(
              margin: const EdgeInsets.only(bottom: 8),
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Row(
                  children: [
                    const CircleAvatar(
                      backgroundImage: NetworkImage('https://i.pravatar.cc/150?img=11'),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('Ahmed Al-Mansoori', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                          Text('${req['type']} (${req['days']} days)', style: const TextStyle(fontSize: 12, color: AppColors.textSecondaryLight)),
                          Text('${req['fromDate']} to ${req['toDate']}', style: const TextStyle(fontSize: 11)),
                        ],
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.check_circle_outline, color: AppColors.success),
                      onPressed: () {},
                    ),
                    IconButton(
                      icon: const Icon(Icons.highlight_off, color: AppColors.error),
                      onPressed: () {},
                    ),
                  ],
                ),
              ),
            )),
          ],
        ),
      ),
    );
  }
}
