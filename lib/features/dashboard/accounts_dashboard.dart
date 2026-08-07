import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../shared/dummy_data/mock_data.dart';
import '../../shared/widgets/app_cards.dart';

class AccountsDashboard extends StatelessWidget {
  final VoidCallback onLogout;

  const AccountsDashboard({super.key, required this.onLogout});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text('Tariq Hassan', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
            Text('Finance Officer • Accounts Portal', style: TextStyle(fontSize: 11, color: AppColors.textSecondaryLight)),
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
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              childAspectRatio: 1.3,
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
              children: const [
                AppStatCard(title: 'Fuel Expenses', value: '14,250 QAR', icon: Icons.local_gas_station_outlined, color: AppColors.primary),
                AppStatCard(title: 'Pending Claims', value: '3,800 QAR', icon: Icons.receipt_long_outlined, color: AppColors.warning),
                AppStatCard(title: 'Monthly Payroll', value: '284,000 QAR', icon: Icons.payments_outlined, color: AppColors.success),
                AppStatCard(title: 'Approved Repairs', value: '8,400 QAR', icon: Icons.build_circle_outlined, color: AppColors.info),
              ],
            ),

            const SizedBox(height: 24),
            Text('Pending Fuel & Expense Approvals', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 10),
            ...MockData.fuelRequests.map((fuel) => Card(
              margin: const EdgeInsets.only(bottom: 8),
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: AppColors.primaryContainer,
                  child: const Icon(Icons.local_gas_station, color: AppColors.primary),
                ),
                title: Text('${fuel['vehicle']} • ${fuel['amount']}', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                subtitle: Text('Station: ${fuel['station']} • Liters: ${fuel['liters']}'),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    AppStatusBadge(status: fuel['status']),
                    const SizedBox(width: 8),
                    const Icon(Icons.chevron_right),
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
