import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_constants.dart';
import '../../core/providers/attendance_provider.dart';
import '../../core/services/location_service.dart';
import '../../shared/widgets/app_buttons.dart';
import '../../shared/widgets/app_cards.dart';
import '../../shared/widgets/app_error_widget.dart';

class AttendanceScreen extends ConsumerWidget {
  const AttendanceScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final attendanceState = ref.watch(attendanceProvider);
    final isCheckedIn = attendanceState.isCheckedIn;

    return Scaffold(
      appBar: AppBar(title: const Text('Attendance & Check-In')),
      body: attendanceState.isLoading && attendanceState.history.isEmpty
          ? const Padding(
              padding: EdgeInsets.all(AppConstants.pagePaddingH),
              child: AppSkeletonLoader(itemCount: 5),
            )
          : SingleChildScrollView(
              padding: const EdgeInsets.symmetric(
                horizontal: AppConstants.pagePaddingH,
                vertical: AppConstants.pagePaddingV,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Error Banner
                  if (attendanceState.error != null)
                    AppErrorWidget(
                      message: attendanceState.error!,
                      compact: true,
                      onRetry: () => ref.read(attendanceProvider.notifier).refresh(),
                    ),

                  // ── Status Card ──────────────────────────────────────────
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(AppConstants.cardPaddingH),
                      child: Column(
                        children: [
                          Text(
                            'CURRENT SHIFT TIME',
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 1.5,
                              color: AppColors.textSecondaryLight,
                            ),
                          ),
                          const SizedBox(height: AppConstants.spaceS),
                          Text(
                            '08:42:15 AM',
                            style: Theme.of(context).textTheme.displayLarge?.copyWith(
                                  fontSize: 36,
                                  fontWeight: FontWeight.w800,
                                  color: AppColors.primary,
                                  letterSpacing: -1,
                                ),
                          ),
                          const SizedBox(height: AppConstants.spaceXS),
                          Text(
                            'Friday, 07 August 2026',
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                          const Divider(height: 32),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              _TimeStat(label: 'CHECK IN', value: attendanceState.checkInTime, icon: Icons.login_rounded, color: AppColors.success),
                              Container(width: 1, height: 40, color: Theme.of(context).colorScheme.outline),
                              _TimeStat(label: 'CHECK OUT', value: attendanceState.checkOutTime, icon: Icons.logout_rounded, color: AppColors.error),
                              Container(width: 1, height: 40, color: Theme.of(context).colorScheme.outline),
                              _TimeStat(label: 'WORKING', value: attendanceState.workingHours, icon: Icons.timer_outlined, color: AppColors.primary),
                            ],
                          ),
                          const SizedBox(height: AppConstants.spaceXL),
                          AppPrimaryButton(
                            text: isCheckedIn ? 'Check Out' : 'Check In',
                            icon: isCheckedIn ? Icons.logout_rounded : Icons.fingerprint,
                            backgroundColor: isCheckedIn ? AppColors.error : AppColors.success,
                            isLoading: attendanceState.isLoading,
                            onPressed: () async {
                              final loc = await LocationService.instance.getCurrentLocation();
                              ref.read(attendanceProvider.notifier).toggleCheckIn(location: loc.formattedStamp);
                            },
                          ),
                          const SizedBox(height: AppConstants.spaceM),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(Icons.location_on_outlined, size: 13, color: AppColors.textSecondaryLight),
                              const SizedBox(width: 4),
                              Expanded(
                                child: Text(
                                  LocationData.defaultLusailHQ.formattedStamp,
                                  style: const TextStyle(fontSize: 11, color: AppColors.textSecondaryLight),
                                  textAlign: TextAlign.center,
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

                  // ── History ─────────────────────────────────────────────
                  AppSectionHeader(
                    title: 'Monthly History',
                    actionLabel: 'Filter',
                    onAction: () {},
                  ),
                  const SizedBox(height: AppConstants.itemSpacing),
                  ...attendanceState.history.map((record) => Container(
                    margin: const EdgeInsets.only(bottom: AppConstants.spaceS),
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.surface,
                      borderRadius: BorderRadius.circular(AppConstants.radiusM),
                      border: Border.all(color: Theme.of(context).colorScheme.outline),
                    ),
                    child: ListTile(
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: AppConstants.spaceL,
                        vertical: AppConstants.spaceXS,
                      ),
                      leading: Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: AppColors.primaryContainer,
                          borderRadius: BorderRadius.circular(AppConstants.radiusS),
                        ),
                        child: const Icon(Icons.calendar_today_outlined, size: AppConstants.iconS, color: AppColors.primary),
                      ),
                      title: Text(record.date, style: Theme.of(context).textTheme.titleSmall),
                      subtitle: Text(
                        'In: ${record.checkIn}  ·  Out: ${record.checkOut}  ·  ${record.hours}',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                      trailing: AppStatusBadge(status: record.status),
                    ),
                  )),
                ],
              ),
            ),
    );
  }
}

class _TimeStat extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final Color color;

  const _TimeStat({required this.label, required this.value, required this.icon, required this.color});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: color, size: AppConstants.iconS),
        const SizedBox(height: AppConstants.spaceXS),
        Text(label, style: TextStyle(fontSize: 9, fontWeight: FontWeight.w700, color: AppColors.textSecondaryLight, letterSpacing: 1)),
        const SizedBox(height: 2),
        Text(value, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: color)),
      ],
    );
  }
}
