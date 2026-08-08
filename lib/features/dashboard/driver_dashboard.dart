import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_constants.dart';
import '../../core/providers/driver_provider.dart';
import '../../shared/widgets/app_cards.dart';
import '../../shared/widgets/app_error_widget.dart';

class DriverDashboard extends ConsumerWidget {
  const DriverDashboard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final driverState = ref.watch(driverProvider);

    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text('Ahmed Al-Mansoori', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
            Text('Driver • Qatar Fleet Division', style: TextStyle(fontSize: 11, color: AppColors.textSecondaryLight)),
          ],
        ),
      ),
      body: driverState.isLoading && driverState.assignedTrips.isEmpty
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
                  if (driverState.error != null)
                    AppErrorWidget(
                      message: driverState.error!,
                      compact: true,
                      onRetry: () => ref.read(driverProvider.notifier).clearError(),
                    ),

                  // Active Trip Banner
                  if (driverState.assignedTrips.isNotEmpty) ...[
                    Card(
                      color: AppColors.primary,
                      child: Padding(
                        padding: const EdgeInsets.all(AppConstants.cardPaddingH),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                AppStatusBadge(
                                  status: driverState.assignedTrips.first.status,
                                  customColor: AppColors.secondary,
                                ),
                                Text(
                                  driverState.assignedTrips.first.id,
                                  style: const TextStyle(color: Colors.white70, fontSize: 12, fontWeight: FontWeight.bold),
                                ),
                              ],
                            ),
                            const SizedBox(height: AppConstants.spaceM),
                            Row(
                              children: [
                                const Icon(Icons.directions_car_outlined, color: Colors.white, size: 24),
                                const SizedBox(width: AppConstants.spaceS),
                                Text(
                                  driverState.assignedTrips.first.vehicleNo,
                                  style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                                ),
                                const Spacer(),
                                Text(
                                  driverState.assignedTrips.first.vehicleModel,
                                  style: const TextStyle(color: Colors.white70, fontSize: 12),
                                ),
                              ],
                            ),
                            const Divider(color: Colors.white24, height: 24),
                            Row(
                              children: [
                                const Icon(Icons.trip_origin, color: AppColors.secondary, size: 16),
                                const SizedBox(width: AppConstants.spaceS),
                                Expanded(
                                  child: Text(
                                    'Pickup: ${driverState.assignedTrips.first.pickup}',
                                    style: const TextStyle(color: Colors.white, fontSize: 13),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: AppConstants.spaceXS),
                            Row(
                              children: [
                                const Icon(Icons.location_on, color: AppColors.tertiary, size: 16),
                                const SizedBox(width: AppConstants.spaceS),
                                Expanded(
                                  child: Text(
                                    'Drop: ${driverState.assignedTrips.first.drop}',
                                    style: const TextStyle(color: Colors.white, fontSize: 13),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: AppConstants.sectionSpacing),
                  ],

                  Text('Driver Tools', style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: AppConstants.itemSpacing),
                  Row(
                    children: [
                      Expanded(
                        child: AppStatCard(
                          title: 'Fuel Claims',
                          value: '${driverState.fuelRequests.length} Recorded',
                          icon: Icons.local_gas_station,
                          color: AppColors.secondary,
                        ),
                      ),
                      const SizedBox(width: AppConstants.itemSpacing),
                      const Expanded(
                        child: AppStatCard(
                          title: 'Inspections',
                          value: 'Passed Today',
                          icon: Icons.fact_check_outlined,
                          color: AppColors.info,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: AppConstants.sectionSpacing),
                  Text('Assigned Trips Overview', style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: AppConstants.itemSpacing),
                  ...driverState.assignedTrips.map((trip) => Card(
                    margin: const EdgeInsets.only(bottom: AppConstants.spaceS),
                    child: ListTile(
                      leading: Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: AppColors.primaryContainer,
                          borderRadius: BorderRadius.circular(AppConstants.radiusS),
                        ),
                        child: const Icon(Icons.route_outlined, color: AppColors.primary),
                      ),
                      title: Text('${trip.pickup} ➔ ${trip.drop}', style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold)),
                      subtitle: Text('Vehicle: ${trip.vehicleNo} • Time: ${trip.time}'),
                      trailing: AppStatusBadge(status: trip.status),
                    ),
                  )),
                ],
              ),
            ),
    );
  }
}
