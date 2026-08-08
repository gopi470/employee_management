import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/constants/app_colors.dart';
import '../../core/providers/driver_provider.dart';
import '../../shared/widgets/app_buttons.dart';

class VehicleInspectionScreen extends ConsumerWidget {
  const VehicleInspectionScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final driverState = ref.watch(driverProvider);
    final checklist = driverState.inspectionChecklist;

    return Scaffold(
      appBar: AppBar(title: const Text('Daily Vehicle Inspection')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              color: AppColors.primary,
              child: const Padding(
                padding: EdgeInsets.all(14.0),
                child: Row(
                  children: [
                    Icon(Icons.minor_crash_outlined, color: Colors.white, size: 28),
                    SizedBox(width: 12),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('QATAR-44912', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                        Text('Pre-Shift Safety Inspection Checklist', style: TextStyle(color: Colors.white70, fontSize: 12)),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),
            Text('Safety Check Points', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),

            ...checklist.keys.map((item) {
              final isPassed = checklist[item] ?? false;
              return Card(
                margin: const EdgeInsets.only(bottom: 8),
                child: SwitchListTile(
                  title: Text(item, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
                  value: isPassed,
                  activeColor: AppColors.success,
                  secondary: Icon(
                    isPassed ? Icons.check_circle_outlined : Icons.warning_amber_rounded,
                    color: isPassed ? AppColors.success : AppColors.error,
                  ),
                  onChanged: (val) {
                    ref.read(driverProvider.notifier).toggleInspectionItem(item, val);
                  },
                ),
              );
            }).toList(),

            const SizedBox(height: 20),
            AppPrimaryButton(
              text: 'Complete & Log Inspection',
              icon: Icons.fact_check_rounded,
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Daily Vehicle Inspection Completed & Sent to HR!')),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
