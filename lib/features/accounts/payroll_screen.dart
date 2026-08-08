import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_constants.dart';
import '../../core/providers/accounts_provider.dart';
import '../../shared/widgets/app_buttons.dart';
import '../../shared/widgets/app_cards.dart';
import '../../shared/widgets/app_error_widget.dart';

class PayrollScreen extends ConsumerWidget {
  const PayrollScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final accountsState = ref.watch(accountsProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Payroll & Salary Slips')),
      body: accountsState.isLoading && accountsState.payrollList.isEmpty
          ? const Padding(
              padding: EdgeInsets.all(AppConstants.pagePaddingH),
              child: AppSkeletonLoader(itemCount: 4),
            )
          : SingleChildScrollView(
              padding: const EdgeInsets.symmetric(
                horizontal: AppConstants.pagePaddingH,
                vertical: AppConstants.pagePaddingV,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (accountsState.error != null)
                    AppErrorWidget(
                      message: accountsState.error!,
                      compact: true,
                      onRetry: () => ref.read(accountsProvider.notifier).clearError(),
                    ),

                  Card(
                    color: AppColors.primary,
                    child: Padding(
                      padding: const EdgeInsets.all(AppConstants.cardPaddingH),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: const [
                              Text('AUGUST 2026 PAYROLL', style: TextStyle(color: Colors.white70, fontSize: 12, fontWeight: FontWeight.bold)),
                              AppStatusBadge(status: 'Ready to Process', customColor: AppColors.secondary),
                            ],
                          ),
                          const SizedBox(height: AppConstants.spaceM),
                          Text('284,500.00 QAR', style: Theme.of(context).textTheme.displayLarge?.copyWith(color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold)),
                          const SizedBox(height: AppConstants.spaceXS),
                          const Text('Total Net Salaries for 142 Active Staff', style: TextStyle(color: Colors.white70, fontSize: 12)),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: AppConstants.sectionSpacing),
                  Text('Employee Salary Breakdowns', style: Theme.of(context).textTheme.titleMedium),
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
                        child: const Icon(Icons.attach_money_rounded, color: AppColors.primary),
                      ),
                      title: Text('${item.name} (${item.id})', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                      subtitle: Text(item.subtitle),
                      trailing: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(item.salary, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: AppColors.primary)),
                          const SizedBox(height: 2),
                          AppStatusBadge(status: item.status),
                        ],
                      ),
                    ),
                  )),

                  const SizedBox(height: AppConstants.spaceXXL),
                  AppPrimaryButton(
                    text: 'Process & Generate All Payslips',
                    icon: Icons.receipt_long_rounded,
                    isLoading: accountsState.isLoading,
                    onPressed: () async {
                      final messenger = ScaffoldMessenger.of(context);
                      await ref.read(accountsProvider.notifier).processAllPayroll();
                      messenger.showSnackBar(
                        const SnackBar(content: Text('Monthly Payroll Processed & Payslips Generated!')),
                      );
                    },
                  ),
                ],
              ),
            ),
    );
  }
}
