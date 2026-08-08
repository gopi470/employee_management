import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/constants/app_constants.dart';
import '../../core/providers/leave_provider.dart';
import '../../shared/widgets/app_buttons.dart';
import '../../shared/widgets/app_cards.dart';
import '../../shared/widgets/app_error_widget.dart';
import '../../shared/widgets/app_text_field.dart';

class LeaveScreen extends ConsumerStatefulWidget {
  const LeaveScreen({super.key});

  @override
  ConsumerState<LeaveScreen> createState() => _LeaveScreenState();
}

class _LeaveScreenState extends ConsumerState<LeaveScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  String _selectedLeaveType = 'Annual Leave';
  final _reasonController = TextEditingController();
  final _fromDateController = TextEditingController(text: '2026-08-15');
  final _toDateController = TextEditingController(text: '2026-08-22');

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _reasonController.dispose();
    _fromDateController.dispose();
    _toDateController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final leaveState = ref.watch(leaveProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Leave Management'),
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'Apply Leave'),
            Tab(text: 'My Leave History'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          // Apply Leave Tab
          SingleChildScrollView(
            padding: const EdgeInsets.symmetric(
              horizontal: AppConstants.pagePaddingH,
              vertical: AppConstants.pagePaddingV,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (leaveState.error != null)
                  AppErrorWidget(
                    message: leaveState.error!,
                    compact: true,
                    onRetry: () => ref.read(leaveProvider.notifier).clearError(),
                  ),

                Text('Leave Type', style: Theme.of(context).textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w700)),
                const SizedBox(height: AppConstants.spaceS),
                DropdownButtonFormField<String>(
                  initialValue: _selectedLeaveType,
                  decoration: const InputDecoration(prefixIcon: Icon(Icons.category_outlined)),
                  items: ['Annual Leave', 'Sick Leave', 'Casual Leave', 'Emergency Leave']
                      .map((type) => DropdownMenuItem(value: type, child: Text(type)))
                      .toList(),
                  onChanged: (val) {
                    if (val != null) setState(() => _selectedLeaveType = val);
                  },
                ),
                const SizedBox(height: AppConstants.spaceL),

                Row(
                  children: [
                    Expanded(child: AppTextField(label: 'From Date', hint: '2026-08-15', prefixIcon: Icons.calendar_month_outlined, controller: _fromDateController)),
                    const SizedBox(width: AppConstants.spaceM),
                    Expanded(child: AppTextField(label: 'To Date', hint: '2026-08-22', prefixIcon: Icons.calendar_month_outlined, controller: _toDateController)),
                  ],
                ),
                const SizedBox(height: AppConstants.spaceL),

                AppTextField(
                  label: 'Reason for Leave',
                  hint: 'Describe reason for leave request...',
                  maxLines: 3,
                  controller: _reasonController,
                ),

                const SizedBox(height: AppConstants.spaceXXL),
                AppPrimaryButton(
                  text: 'Submit Leave Request',
                  icon: Icons.send_rounded,
                  isLoading: leaveState.isLoading,
                  onPressed: () async {
                    if (_reasonController.text.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Please enter a reason for leave request.')),
                      );
                      return;
                    }
                    final messenger = ScaffoldMessenger.of(context);
                    await ref.read(leaveProvider.notifier).applyLeave(
                      type: _selectedLeaveType,
                      fromDate: _fromDateController.text,
                      toDate: _toDateController.text,
                      reason: _reasonController.text,
                      days: 7,
                    );
                    if (mounted && ref.read(leaveProvider).error == null) {
                      _reasonController.clear();
                      _tabController.animateTo(1);
                      messenger.showSnackBar(
                        SnackBar(content: Text(ref.read(leaveProvider).successMessage ?? 'Leave Request Submitted Successfully!')),
                      );
                    }
                  },
                ),
              ],
            ),
          ),

          // Leave History Tab
          leaveState.isLoading && leaveState.requests.isEmpty
              ? const Padding(
                  padding: EdgeInsets.all(AppConstants.pagePaddingH),
                  child: AppSkeletonLoader(itemCount: 4),
                )
              : ListView.builder(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppConstants.pagePaddingH,
                    vertical: AppConstants.pagePaddingV,
                  ),
                  itemCount: leaveState.requests.length,
                  itemBuilder: (context, index) {
                    final req = leaveState.requests[index];
                    return Card(
                      margin: const EdgeInsets.only(bottom: AppConstants.spaceM),
                      child: Padding(
                        padding: const EdgeInsets.all(AppConstants.cardPaddingH),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(req.id, style: Theme.of(context).textTheme.labelSmall?.copyWith(fontWeight: FontWeight.w700)),
                                AppStatusBadge(status: req.status),
                              ],
                            ),
                            const SizedBox(height: AppConstants.spaceS),
                            Text(req.type, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
                            const SizedBox(height: AppConstants.spaceXS),
                            Text('${req.fromDate}  ➔  ${req.toDate} (${req.days} Days)', style: Theme.of(context).textTheme.bodyMedium),
                            const SizedBox(height: AppConstants.spaceS),
                            Text('Reason: ${req.reason}', style: Theme.of(context).textTheme.bodySmall),
                          ],
                        ),
                      ),
                    );
                  },
                ),
        ],
      ),
    );
  }
}
