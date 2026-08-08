import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/constants/app_colors.dart';
import '../../core/providers/attendance_provider.dart';
import '../../shared/widgets/app_buttons.dart';
import '../../shared/widgets/app_cards.dart';

class AttendanceScreen extends ConsumerWidget {
  const AttendanceScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final attendanceState = ref.watch(attendanceProvider);
    final isCheckedIn = attendanceState.isCheckedIn;

    return Scaffold(
      appBar: AppBar(title: const Text('Attendance & Check-In')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Live Digital Clock & Status Card
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  children: [
                    const Text('CURRENT SHIFT TIME', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1, color: AppColors.textSecondaryLight)),
                    const SizedBox(height: 8),
                    Text(
                      '08:42:15 AM',
                      style: Theme.of(context).textTheme.displayLarge?.copyWith(fontSize: 34, fontWeight: FontWeight.bold, color: AppColors.primary),
                    ),
                    const SizedBox(height: 4),
                    const Text('Friday, 07 August 2026', style: TextStyle(fontSize: 14, color: AppColors.textSecondaryLight)),
                    const Divider(height: 32),
                    
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _buildTimeStat('CHECK IN', attendanceState.checkInTime, Icons.login_rounded, AppColors.success),
                        _buildTimeStat('CHECK OUT', attendanceState.checkOutTime, Icons.logout_rounded, AppColors.error),
                        _buildTimeStat('WORKING', attendanceState.workingHours, Icons.timer_outlined, AppColors.primary),
                      ],
                    ),
                    
                    const SizedBox(height: 24),
                    // Animated Check-In / Check-Out Toggle Button (Riverpod Action)
                    AppPrimaryButton(
                      text: isCheckedIn ? 'SWIPE TO CHECK OUT' : 'SWIPE TO CHECK IN',
                      icon: isCheckedIn ? Icons.logout_rounded : Icons.fingerprint,
                      backgroundColor: isCheckedIn ? AppColors.error : AppColors.success,
                      onPressed: () {
                        ref.read(attendanceProvider.notifier).toggleCheckIn();
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text(!isCheckedIn ? 'Successfully Checked In!' : 'Successfully Checked Out!')),
                        );
                      },
                    ),

                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        Icon(Icons.location_on_outlined, size: 16, color: AppColors.textSecondaryLight),
                        SizedBox(width: 4),
                        Text('GPS Stamp: Lusail HQ Depot (25.3892° N, 51.5364° E)', style: TextStyle(fontSize: 11, color: AppColors.textSecondaryLight)),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Monthly History Log', style: Theme.of(context).textTheme.titleMedium),
                const Icon(Icons.filter_list_rounded),
              ],
            ),
            const SizedBox(height: 10),
            ...attendanceState.history.map((item) => Card(
              margin: const EdgeInsets.only(bottom: 8),
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: AppColors.primaryContainer,
                  child: const Icon(Icons.calendar_today_outlined, size: 18, color: AppColors.primary),
                ),
                title: Text(item['date'], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                subtitle: Text('Check-In: ${item['checkIn']} • Out: ${item['checkOut']} (${item['hours']})'),
                trailing: AppStatusBadge(status: item['status']),
              ),
            )),
          ],
        ),
      ),
    );
  }

  Widget _buildTimeStat(String label, String value, IconData icon, Color color) {
    return Column(
      children: [
        Icon(icon, color: color, size: 20),
        const SizedBox(height: 4),
        Text(label, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: AppColors.textSecondaryLight)),
        const SizedBox(height: 2),
        Text(value, style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: color)),
      ],
    );
  }
}
