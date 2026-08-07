import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../shared/dummy_data/mock_data.dart';
import '../../shared/widgets/app_buttons.dart';
import '../../shared/widgets/app_cards.dart';
import '../../shared/widgets/app_text_field.dart';

class LeaveScreen extends StatefulWidget {
  const LeaveScreen({super.key});

  @override
  State<LeaveScreen> createState() => _LeaveScreenState();
}

class _LeaveScreenState extends State<LeaveScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  String _selectedLeaveType = 'Annual Leave';
  final _reasonController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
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
          // Apply Leave Tab
          SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Leave Type', style: TextStyle(fontWeight: FontWeight.w600)),
                const SizedBox(height: 8),
                DropdownButtonFormField<String>(
                  value: _selectedLeaveType,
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
                  children: const [
                    Expanded(child: AppTextField(label: 'From Date', hint: '2026-08-15', prefixIcon: Icons.calendar_month_outlined)),
                    SizedBox(width: 12),
                    Expanded(child: AppTextField(label: 'To Date', hint: '2026-08-22', prefixIcon: Icons.calendar_month_outlined)),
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
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Leave Request Submitted Successfully!')),
                    );
                  },
                ),
              ],
            ),
          ),

          // Leave History Tab
          ListView(
            padding: const EdgeInsets.all(16.0),
            children: MockData.leaveRequests.map((req) => Card(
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
