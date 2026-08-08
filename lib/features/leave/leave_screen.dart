import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/constants/app_colors.dart';
import '../../core/providers/leave_provider.dart';
import '../../shared/widgets/app_buttons.dart';
import '../../shared/widgets/app_cards.dart';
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
  Widget build(BuildContext context) {
    final leaveState = ref.watch(leaveProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Leave Management'),
        bottom: TabBar(
          controller: _tabController,
          labelColor: AppColors.primary,
          indicatorColor: AppColors.primary,
          tabs: const [
            Tab(text: 'Apply Leave'),
            Tab(text: 'My Leave History'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          // Apply Leave Tab (Riverpod Submit Action)
          SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Leave Type', style: TextStyle(fontWeight: FontWeight.w600)),
                const SizedBox(height: 8),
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
                const SizedBox(height: 16),

                Row(
                  children: [
                    Expanded(child: AppTextField(label: 'From Date', hint: '2026-08-15', prefixIcon: Icons.calendar_month_outlined, controller: _fromDateController)),
                    const SizedBox(width: 12),
                    Expanded(child: AppTextField(label: 'To Date', hint: '2026-08-22', prefixIcon: Icons.calendar_month_outlined, controller: _toDateController)),
                  ],
                ),
                const SizedBox(height: 16),

                AppTextField(
                  label: 'Reason for Leave',
                  hint: 'Describe reason for leave request...',
                  maxLines: 3,
                  controller: _reasonController,
                ),

                const SizedBox(height: 24),
                AppPrimaryButton(
                  text: 'Submit Leave Request',
                  icon: Icons.send_rounded,
                  isLoading: leaveState.isSubmitting,
                  onPressed: () {
                    if (_reasonController.text.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Please enter a reason for leave request.')),
                      );
                      return;
                    }
                    ref.read(leaveProvider.notifier).applyLeave(
                      type: _selectedLeaveType,
                      fromDate: _fromDateController.text,
                      toDate: _toDateController.text,
                      reason: _reasonController.text,
                      days: 7,
                    );
                    _reasonController.clear();
                    _tabController.animateTo(1);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Leave Request Submitted Successfully!')),
                    );
                  },
                ),
              ],
            ),
          ),

          // Leave History Tab (Reactive State Stream)
          ListView(
            padding: const EdgeInsets.all(16.0),
            children: leaveState.leaveRequests.map((req) => Card(
              margin: const EdgeInsets.only(bottom: 12),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(req['id'], style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.textSecondaryLight)),
                        AppStatusBadge(status: req['status']),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(req['type'], style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 4),
                    Text('${req['fromDate']}  ➔  ${req['toDate']} (${req['days']} Days)', style: const TextStyle(fontSize: 13)),
                    const SizedBox(height: 8),
                    Text('Reason: ${req['reason']}', style: const TextStyle(fontSize: 12, color: AppColors.textSecondaryLight)),
                  ],
                ),
              ),
            )).toList(),
          ),
        ],
      ),
    );
  }
}
