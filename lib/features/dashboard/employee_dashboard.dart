import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_constants.dart';
import '../../core/models/attendance_model.dart';
import '../../core/providers/attendance_provider.dart';
import '../../core/providers/auth_provider.dart';
import '../../shared/widgets/app_cards.dart';

class EmployeeDashboard extends ConsumerWidget {
  const EmployeeDashboard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authProvider);
    final attendanceState = ref.watch(attendanceProvider);
    final user = authState.currentUser;
    final isCheckedIn = attendanceState.isCheckedIn;

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            CircleAvatar(
              radius: 20,
              backgroundImage: NetworkImage(
                user?.avatar ?? 'https://i.pravatar.cc/150?img=11',
              ),
            ),
            const SizedBox(width: AppConstants.spaceM),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  user?.name ?? 'Ahmed Al-Mansoori',
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                ),
                Text(
                  user?.department ?? 'Logistics Department',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined),
            onPressed: () {},
            tooltip: 'Notifications',
          ),
          IconButton(
            icon: const Icon(Icons.logout_rounded),
            onPressed: () => ref.read(authProvider.notifier).logout(),
            tooltip: 'Sign Out',
          ),
        ],
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(
          horizontal: AppConstants.pagePaddingH,
          vertical: AppConstants.pagePaddingV,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Hero Status Card ─────────────────────────────────────────
            _HeroStatusCard(
              isCheckedIn: isCheckedIn,
              checkInTime: attendanceState.checkInTime,
              checkOutTime: attendanceState.checkOutTime,
              workingHours: attendanceState.workingHours,
              onToggle: () => ref.read(attendanceProvider.notifier).toggleCheckIn(),
            ),

            const SizedBox(height: AppConstants.sectionSpacing),

            // ── Quick Actions ────────────────────────────────────────────
            const AppSectionHeader(title: 'Quick Access'),
            const SizedBox(height: AppConstants.itemSpacing),
            _QuickActionsGrid(),

            const SizedBox(height: AppConstants.sectionSpacing),

            // ── Month Summary ────────────────────────────────────────────
            const AppSectionHeader(title: 'This Month'),
            const SizedBox(height: AppConstants.itemSpacing),
            Row(
              children: const [
                Expanded(
                  child: AppStatCard(
                    title: 'Days Present',
                    value: '21',
                    icon: Icons.check_circle_outline,
                    color: AppColors.success,
                    subtitle: 'of 26 working days',
                  ),
                ),
                SizedBox(width: AppConstants.itemSpacing),
                Expanded(
                  child: AppStatCard(
                    title: 'Pending Leaves',
                    value: '2',
                    icon: Icons.event_busy_outlined,
                    color: AppColors.tertiary,
                    subtitle: 'Annual & Casual',
                  ),
                ),
              ],
            ),

            const SizedBox(height: AppConstants.sectionSpacing),

            // ── Recent Activity ──────────────────────────────────────────
            AppSectionHeader(
              title: 'Recent Activity',
              actionLabel: 'View All',
              onAction: () {},
            ),
            const SizedBox(height: AppConstants.itemSpacing),
            ...attendanceState.history.take(4).map(
                  (item) => _AttendanceHistoryTile(item: item),
                ),
          ],
        ),
      ),
    );
  }
}

// ── Hero Status Card ──────────────────────────────────────────────────────────
class _HeroStatusCard extends StatelessWidget {
  final bool isCheckedIn;
  final String checkInTime;
  final String checkOutTime;
  final String workingHours;
  final VoidCallback onToggle;

  const _HeroStatusCard({
    required this.isCheckedIn,
    required this.checkInTime,
    required this.checkOutTime,
    required this.workingHours,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.gradientStart, AppColors.gradientEnd],
        ),
        borderRadius: BorderRadius.circular(AppConstants.radiusXL),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppConstants.cardPaddingH + 4),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Today's Shift",
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.7),
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    letterSpacing: 0.3,
                  ),
                ),
                AppStatusBadge(status: isCheckedIn ? 'Present' : 'Logged Out'),
              ],
            ),

            const SizedBox(height: AppConstants.spaceM),

            Text(
              isCheckedIn
                  ? 'Checked In at $checkInTime'
                  : 'Checked Out at $checkOutTime',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.w700,
                letterSpacing: -0.2,
              ),
            ),
            const SizedBox(height: AppConstants.spaceXS),
            Row(
              children: [
                Icon(Icons.location_on_outlined, size: 13, color: Colors.white.withValues(alpha: 0.6)),
                const SizedBox(width: 4),
                Text(
                  'Lusail HQ Depot',
                  style: TextStyle(color: Colors.white.withValues(alpha: 0.6), fontSize: 12),
                ),
              ],
            ),

            // Stats row
            const SizedBox(height: AppConstants.spaceXXL),
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: AppConstants.spaceL,
                vertical: AppConstants.spaceM,
              ),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(AppConstants.radiusM),
                border: Border.all(color: Colors.white.withValues(alpha: 0.12)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _ShiftStat(label: 'Check In', value: checkInTime, icon: Icons.login_rounded),
                  _ShiftStatDivider(),
                  _ShiftStat(label: 'Check Out', value: checkOutTime, icon: Icons.logout_rounded),
                  _ShiftStatDivider(),
                  _ShiftStat(label: 'Duration', value: workingHours, icon: Icons.timer_outlined),
                ],
              ),
            ),

            const SizedBox(height: AppConstants.spaceL),

            // CTA Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: onToggle,
                icon: Icon(
                  isCheckedIn ? Icons.logout_rounded : Icons.fingerprint,
                  size: 18,
                ),
                label: Text(
                  isCheckedIn ? 'Swipe to Check Out' : 'Swipe to Check In',
                  style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: isCheckedIn ? AppColors.error : AppColors.success,
                  foregroundColor: Colors.white,
                  minimumSize: const Size(0, 48),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppConstants.radiusM),
                  ),
                  elevation: 0,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ShiftStat extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;

  const _ShiftStat({required this.label, required this.value, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, size: 14, color: Colors.white.withValues(alpha: 0.7)),
        const SizedBox(height: 4),
        Text(label, style: TextStyle(color: Colors.white.withValues(alpha: 0.6), fontSize: 10, letterSpacing: 0.2)),
        const SizedBox(height: 2),
        Text(value, style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w700)),
      ],
    );
  }
}

class _ShiftStatDivider extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 1,
      height: 36,
      color: Colors.white.withValues(alpha: 0.15),
    );
  }
}

// ── Quick Actions Grid ────────────────────────────────────────────────────────
class _QuickActionsGrid extends StatelessWidget {
  final _actions = const [
    (Icons.fingerprint, 'Attendance', AppColors.primary),
    (Icons.event_available_outlined, 'Apply Leave', AppColors.secondary),
    (Icons.assignment_outlined, 'Work Log', AppColors.tertiary),
    (Icons.checkroom_outlined, 'Uniforms', AppColors.info),
  ];

  @override
  Widget build(BuildContext context) {
    return Row(
      children: _actions.map((action) {
        return Expanded(
          child: Padding(
            padding: EdgeInsets.only(
              right: action == _actions.last ? 0 : AppConstants.spaceS,
            ),
            child: _QuickActionItem(
              icon: action.$1,
              label: action.$2,
              color: action.$3,
            ),
          ),
        );
      }).toList(),
    );
  }
}

class _QuickActionItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;

  const _QuickActionItem({
    required this.icon,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {},
      child: Column(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.10),
              borderRadius: BorderRadius.circular(AppConstants.radiusL),
              border: Border.all(color: color.withValues(alpha: 0.2)),
            ),
            child: Icon(icon, color: color, size: AppConstants.iconM),
          ),
          const SizedBox(height: AppConstants.tightSpacing),
          Text(
            label,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: Theme.of(context).colorScheme.onSurface,
                ),
            textAlign: TextAlign.center,
            maxLines: 2,
          ),
        ],
      ),
    );
  }
}

// ── Attendance History Tile ────────────────────────────────────────────────────
class _AttendanceHistoryTile extends StatelessWidget {
  final AttendanceRecord item;

  const _AttendanceHistoryTile({required this.item});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: AppConstants.spaceS),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(AppConstants.radiusM),
        border: Border.all(color: Theme.of(context).colorScheme.outline),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppConstants.spaceL,
          vertical: AppConstants.spaceM,
        ),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: AppColors.primaryContainer,
                borderRadius: BorderRadius.circular(AppConstants.radiusS),
              ),
              child: const Icon(
                Icons.calendar_today_outlined,
                size: AppConstants.iconS,
                color: AppColors.primary,
              ),
            ),
            const SizedBox(width: AppConstants.spaceM),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.date,
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'In: ${item.checkIn}  ·  Out: ${item.checkOut}  ·  ${item.hours}',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
            ),
            AppStatusBadge(status: item.status),
          ],
        ),
      ),
    );
  }
}
