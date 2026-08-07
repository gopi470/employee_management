import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../shared/dummy_data/mock_data.dart';
import '../../shared/widgets/app_cards.dart';

class DriverDashboard extends StatelessWidget {
  final VoidCallback onLogout;

  const DriverDashboard({super.key, required this.onLogout});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text('Ahmed Al-Mansoori', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
            Text('Driver • Qatar Fleet Division', style: TextStyle(fontSize: 11, color: AppColors.textSecondaryLight)),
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
            // Active Trip Banner
            Card(
              color: AppColors.primary,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: const [
                        AppStatusBadge(status: 'In Progress', customColor: AppColors.secondary),
                        Text('TRIP-9081', style: TextStyle(color: Colors.white70, fontSize: 12, fontWeight: FontWeight.bold)),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: const [
                        Icon(Icons.directions_car_outlined, color: Colors.white, size: 24),
                        SizedBox(width: 8),
                        Text('QATAR-44912', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                        Spacer(),
                        Text('Toyota Land Cruiser', style: TextStyle(color: Colors.white70, fontSize: 12)),
                      ],
                    ),
                    const Divider(color: Colors.white24, height: 24),
                    Row(
                      children: const [
                        Icon(Icons.trip_origin, color: AppColors.secondary, size: 16),
                        SizedBox(width: 8),
                        Text('Pickup: Lusail GSS Head Office', style: TextStyle(color: Colors.white, fontSize: 13)),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: const [
                        Icon(Icons.location_on, color: AppColors.tertiary, size: 16),
                        SizedBox(width: 8),
                        Text('Drop: Doha Port Terminal 2', style: TextStyle(color: Colors.white, fontSize: 13)),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),
            Text('Driver Tools', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: AppStatCard(
                    title: 'Fuel Expenses',
                    value: '185 QAR',
                    icon: Icons.local_gas_station,
                    color: AppColors.secondary,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: AppStatCard(
                    title: 'Inspections',
                    value: 'Passed Today',
                    icon: Icons.fact_check_outlined,
                    color: AppColors.info,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),
            Text('Assigned Trips Overview', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 10),
            ...MockData.assignedTrips.map((trip) => Card(
              margin: const EdgeInsets.only(bottom: 8),
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: AppColors.primaryContainer,
                  child: const Icon(Icons.route_outlined, color: AppColors.primary),
                ),
                title: Text(trip['pickup'] + ' ➔ ' + trip['drop'], style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold)),
                subtitle: Text('Vehicle: ${trip['vehicleNo']} • Time: ${trip['time']}'),
                trailing: AppStatusBadge(status: trip['status']),
              ),
            )),
          ],
        ),
      ),
    );
  }
}
