import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../shared/widgets/app_buttons.dart';
import '../../shared/widgets/app_cards.dart';

class FuelRequestScreen extends StatelessWidget {
  const FuelRequestScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Fuel Refill & Reimbursement')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: const [
                        Text('Assigned Vehicle', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.textSecondaryLight)),
                        AppStatusBadge(status: 'Active Trip'),
                      ],
                    ),
                    const SizedBox(height: 6),
                    const Text('QATAR-44912 (Toyota Land Cruiser)', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),

            const TextField(
              decoration: InputDecoration(
                labelText: 'Current Odometer Reading (km)',
                hintText: 'e.g. 142,850',
                prefixIcon: Icon(Icons.speed_outlined),
              ),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 14),

            const TextField(
              decoration: InputDecoration(
                labelText: 'Fuel Refill Amount (QAR)',
                hintText: 'e.g. 150.00',
                prefixIcon: Icon(Icons.payments_outlined),
              ),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 14),

            const TextField(
              decoration: InputDecoration(
                labelText: 'Fuel Station Name',
                hintText: 'e.g. Woqod Lusail Express',
                prefixIcon: Icon(Icons.local_gas_station_outlined),
              ),
            ),
            const SizedBox(height: 16),

            // Receipt Photo Placeholder Upload Widget
            Container(
              height: 120,
              decoration: BoxDecoration(
                color: AppColors.primaryContainer.withOpacity(0.3),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.primary.withOpacity(0.3), style: BorderStyle.solid),
              ),
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    Icon(Icons.camera_alt_outlined, size: 32, color: AppColors.primary),
                    SizedBox(height: 6),
                    Text('Tap to Snap Fuel Receipt Photo', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.primary)),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),
            AppPrimaryButton(
              text: 'Submit Fuel Claim for Approval',
              icon: Icons.send_rounded,
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Fuel Refill Claim Submitted to Accounts!')),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
