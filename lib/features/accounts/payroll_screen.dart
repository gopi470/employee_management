import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/constants/app_colors.dart';
import '../../core/providers/accounts_provider.dart';
import '../../shared/widgets/app_buttons.dart';
import '../../shared/widgets/app_cards.dart';

class PayrollScreen extends ConsumerWidget {
  const PayrollScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final accountsState = ref.watch(accountsProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Payroll & Salary Slips')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              color: AppColors.primary,
              child: Padding(
                padding: const EdgeInsets.all(18.0),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: const [
                        Text('AUGUST 2026 PAYROLL', style: TextStyle(color: Colors.white70, fontSize: 12, fontWeight: FontWeight.bold)),
                        AppStatusBadge(status: 'Ready to Process', customColor: AppColors.secondary),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text('284,500.00 QAR', style: Theme.of(context).textTheme.displayLarge?.copyWith(color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 4),
                    const Text('Total Net Salaries for 142 Active Staff', style: TextStyle(color: Colors.white70, fontSize: 12)),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),
            Text('Employee Salary Breakdowns', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 10),

            ...accountsState.payrollList.map((item) => Card(
              margin: const EdgeInsets.only(bottom: 8),
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: AppColors.primaryContainer,
                  child: const Icon(Icons.attach_money_rounded, color: AppColors.primary),
                ),
                title: Text('${item['name']} (${item['id']})', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                subtitle: Text(item['subtitle']),
                trailing: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(item['salary'], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: AppColors.primary)),
                    const SizedBox(height: 2),
                    AppStatusBadge(status: item['status']),
                  ],
                ),
              ),
            )),

            const SizedBox(height: 24),
            AppPrimaryButton(
              text: 'Process & Generate All Payslips',
              icon: Icons.receipt_long_rounded,
              onPressed: () {
                ref.read(accountsProvider.notifier).processAllPayroll();
                ScaffoldMessenger.of(context).showSnackBar(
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
