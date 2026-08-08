import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/constants/app_colors.dart';
import '../../core/providers/driver_provider.dart';
import '../../shared/widgets/app_buttons.dart';
import '../../shared/widgets/app_cards.dart';

class FuelRequestScreen extends ConsumerStatefulWidget {
  const FuelRequestScreen({super.key});

  @override
  ConsumerState<FuelRequestScreen> createState() => _FuelRequestScreenState();
}

class _FuelRequestScreenState extends ConsumerState<FuelRequestScreen> {
  final _odometerController = TextEditingController();
  final _amountController = TextEditingController();
  final _litersController = TextEditingController();
  final _stationController = TextEditingController(text: 'Woqod Lusail Express');

  @override
  Widget build(BuildContext context) {
    final driverState = ref.watch(driverProvider);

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
                  children: const [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Assigned Vehicle', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.textSecondaryLight)),
                        AppStatusBadge(status: 'Active Trip'),
                      ],
                    ),
                    SizedBox(height: 6),
                    Text('QATAR-44912 (Toyota Land Cruiser)', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),

            TextField(
              controller: _odometerController,
              decoration: const InputDecoration(
                labelText: 'Current Odometer Reading (km)',
                hintText: 'e.g. 142,850',
                prefixIcon: Icon(Icons.speed_outlined),
              ),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 14),

            TextField(
              controller: _amountController,
              decoration: const InputDecoration(
                labelText: 'Fuel Refill Amount (QAR)',
                hintText: 'e.g. 150.00',
                prefixIcon: Icon(Icons.payments_outlined),
              ),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 14),

            TextField(
              controller: _litersController,
              decoration: const InputDecoration(
                labelText: 'Refill Volume (Liters)',
                hintText: 'e.g. 65 L',
                prefixIcon: Icon(Icons.local_gas_station_outlined),
              ),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 14),

            TextField(
              controller: _stationController,
              decoration: const InputDecoration(
                labelText: 'Fuel Station Name',
                hintText: 'e.g. Woqod Lusail Express',
                prefixIcon: Icon(Icons.location_on_outlined),
              ),
            ),
            const SizedBox(height: 16),

            // Receipt Photo Placeholder Upload Widget
            Container(
              height: 120,
              decoration: BoxDecoration(
                color: AppColors.primaryContainer.withValues(alpha: 0.3),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.primary.withValues(alpha: 0.3), style: BorderStyle.solid),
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
                if (_amountController.text.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Please enter refill amount.')),
                  );
                  return;
                }
                ref.read(driverProvider.notifier).submitFuelClaim(
                  vehicle: 'QATAR-44912',
                  amount: _amountController.text,
                  liters: _litersController.text.isEmpty ? '65' : _litersController.text,
                  station: _stationController.text,
                );
                _amountController.clear();
                _litersController.clear();
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Fuel Refill Claim Submitted to Accounts!')),
                );
              },
            ),

            const SizedBox(height: 24),
            Text('Submitted Fuel Claims', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 10),
            ...driverState.fuelRequests.map((fuel) => Card(
              margin: const EdgeInsets.only(bottom: 8),
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: AppColors.primaryContainer,
                  child: const Icon(Icons.local_gas_station, color: AppColors.primary),
                ),
                title: Text('${fuel['vehicle']} • ${fuel['amount']}', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                subtitle: Text('Station: ${fuel['station']} • Liters: ${fuel['liters']}'),
                trailing: AppStatusBadge(status: fuel['status']),
              ),
            )),
          ],
        ),
      ),
    );
  }
}
