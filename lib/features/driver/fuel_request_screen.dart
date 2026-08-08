import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_constants.dart';
import '../../core/providers/driver_provider.dart';
import '../../core/services/image_picker_service.dart';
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
  String? _receiptName;

  @override
  void dispose() {
    _odometerController.dispose();
    _amountController.dispose();
    _litersController.dispose();
    _stationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final driverState = ref.watch(driverProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Fuel Refill & Reimbursement')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(
          horizontal: AppConstants.pagePaddingH,
          vertical: AppConstants.pagePaddingV,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(AppConstants.cardPaddingH),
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
            const SizedBox(height: AppConstants.spaceL),

            TextField(
              controller: _odometerController,
              decoration: const InputDecoration(
                labelText: 'Current Odometer Reading (km)',
                hintText: 'e.g. 142,850',
                prefixIcon: Icon(Icons.speed_outlined),
              ),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: AppConstants.spaceM),

            TextField(
              controller: _amountController,
              decoration: const InputDecoration(
                labelText: 'Fuel Refill Amount (QAR)',
                hintText: 'e.g. 150.00',
                prefixIcon: Icon(Icons.payments_outlined),
              ),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: AppConstants.spaceM),

            TextField(
              controller: _litersController,
              decoration: const InputDecoration(
                labelText: 'Refill Volume (Liters)',
                hintText: 'e.g. 65 L',
                prefixIcon: Icon(Icons.local_gas_station_outlined),
              ),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: AppConstants.spaceM),

            TextField(
              controller: _stationController,
              decoration: const InputDecoration(
                labelText: 'Fuel Station Name',
                hintText: 'e.g. Woqod Lusail Express',
                prefixIcon: Icon(Icons.location_on_outlined),
              ),
            ),
            const SizedBox(height: AppConstants.spaceL),

            // Receipt Photo Upload Widget
            GestureDetector(
              onTap: () async {
                final image = await ImagePickerService.instance.pickReceiptImage();
                if (image != null) {
                  setState(() => _receiptName = image.name);
                }
              },
              child: Container(
                height: 120,
                decoration: BoxDecoration(
                  color: AppColors.primaryContainer.withValues(alpha: 0.3),
                  borderRadius: BorderRadius.circular(AppConstants.radiusM),
                  border: Border.all(color: AppColors.primary.withValues(alpha: 0.3), style: BorderStyle.solid),
                ),
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        _receiptName != null ? Icons.check_circle_rounded : Icons.camera_alt_outlined,
                        size: 32,
                        color: _receiptName != null ? AppColors.success : AppColors.primary,
                      ),
                      const SizedBox(height: 6),
                      Text(
                        _receiptName != null ? 'Attached: $_receiptName' : 'Tap to Snap Fuel Receipt Photo',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: _receiptName != null ? AppColors.success : AppColors.primary,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            const SizedBox(height: AppConstants.spaceXXL),
            AppPrimaryButton(
              text: 'Submit Fuel Claim for Approval',
              icon: Icons.send_rounded,
              isLoading: driverState.isLoading,
              onPressed: () async {
                if (_amountController.text.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Please enter refill amount.')),
                  );
                  return;
                }
                final messenger = ScaffoldMessenger.of(context);
                await ref.read(driverProvider.notifier).submitFuelClaim(
                  vehicle: 'QATAR-44912',
                  amount: _amountController.text,
                  liters: _litersController.text.isEmpty ? '65' : _litersController.text,
                  station: _stationController.text,
                );
                if (mounted) {
                  _amountController.clear();
                  _litersController.clear();
                  messenger.showSnackBar(
                    const SnackBar(content: Text('Fuel Refill Claim Submitted to Accounts!')),
                  );
                }
              },
            ),

            const SizedBox(height: AppConstants.sectionSpacing),
            Text('Submitted Fuel Claims', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: AppConstants.itemSpacing),
            ...driverState.fuelRequests.map((fuel) => Card(
              margin: const EdgeInsets.only(bottom: AppConstants.spaceS),
              child: ListTile(
                leading: Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: AppColors.primaryContainer,
                    borderRadius: BorderRadius.circular(AppConstants.radiusS),
                  ),
                  child: const Icon(Icons.local_gas_station, color: AppColors.primary),
                ),
                title: Text('${fuel.vehicle} • ${fuel.amount}', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                subtitle: Text('Station: ${fuel.station} • Liters: ${fuel.liters}'),
                trailing: AppStatusBadge(status: fuel.status),
              ),
            )),
          ],
        ),
      ),
    );
  }
}
