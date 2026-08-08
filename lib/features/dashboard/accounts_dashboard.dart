import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_constants.dart';
import '../../core/providers/accounts_provider.dart';
import '../../shared/widgets/app_cards.dart';

class AccountsDashboard extends ConsumerWidget {
  const AccountsDashboard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final accountsState = ref.watch(accountsProvider);

    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text('Tariq Hassan', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
            Text('Finance Officer • Accounts Portal', style: TextStyle(fontSize: 11, color: AppColors.textSecondaryLight)),
          ],
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(
          horizontal: AppConstants.pagePaddingH,
          vertical: AppConstants.pagePaddingV,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              childAspectRatio: 1.3,
              mainAxisSpacing: AppConstants.spaceS,
              crossAxisSpacing: AppConstants.spaceS,
              children: const [
                AppStatCard(title: 'Fuel Expenses', value: '14,250 QAR', icon: Icons.local_gas_station_outlined, color: AppColors.primary),
                AppStatCard(title: 'Pending Claims', value: '3,800 QAR', icon: Icons.warning_amber_rounded, color: AppColors.tertiary),
                AppStatCard(title: 'Monthly Payroll', value: '284,000 QAR', icon: Icons.payments_outlined, color: AppColors.success),
                AppStatCard(title: 'Approved Repairs', value: '8,400 QAR', icon: Icons.build_circle_outlined, color: AppColors.info),
              ],
            ),

            const SizedBox(height: AppConstants.sectionSpacing),
            Text('Payroll Overview', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: AppConstants.itemSpacing),
            ...accountsState.payrollList.map((item) => Card(
              margin: const EdgeInsets.only(bottom: AppConstants.spaceS),
              child: ListTile(
                leading: Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: AppColors.primaryContainer,
                    borderRadius: BorderRadius.circular(AppConstants.radiusS),
                  ),
                  child: const Icon(Icons.payments_outlined, color: AppColors.primary),
                ),
                title: Text('${item.name} • ${item.salary}', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                subtitle: Text(item.subtitle),
                trailing: AppStatusBadge(status: item.status),
              ),
            )),
          ],
        ),
      ),
    );
  }
}
