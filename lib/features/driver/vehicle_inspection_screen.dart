import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../shared/widgets/app_buttons.dart';

class VehicleInspectionScreen extends StatefulWidget {
  const VehicleInspectionScreen({super.key});

  @override
  State<VehicleInspectionScreen> createState() => _VehicleInspectionScreenState();
}

class _VehicleInspectionScreenState extends State<VehicleInspectionScreen> {
  final Map<String, bool> _checklist = {
    'Tire Pressure & Tread Condition': true,
    'Brake Response & Fluid Level': true,
    'Engine Oil & Coolant Levels': true,
    'Headlights, Indicators & Tail Lights': true,
    'Windshield Wipers & Washer Fluid': true,
    'Emergency First Aid & Fire Extinguisher': true,
    'Cleanliness & Body Condition': true,
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Daily Vehicle Inspection')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              color: AppColors.primary,
              child: const Padding(
                padding: EdgeInsets.all(14.0),
                child: Row(
                  children: [
                    Icon(Icons.minor_crash_outlined, color: Colors.white, size: 28),
                    SizedBox(width: 12),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('QATAR-44912', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                        Text('Pre-Shift Safety Inspection Checklist', style: TextStyle(color: Colors.white70, fontSize: 12)),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),
            Text('Safety Check Points', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),

            ..._checklist.keys.map((item) {
              final isPassed = _checklist[item] ?? false;
              return Card(
                margin: const EdgeInsets.only(bottom: 8),
                child: SwitchListTile(
                  title: Text(item, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
                  value: isPassed,
                  activeColor: AppColors.success,
                  secondary: Icon(
                    isPassed ? Icons.check_circle_outlined : Icons.warning_amber_rounded,
                    color: isPassed ? AppColors.success : AppColors.error,
                  ),
                  onChanged: (val) {
                    setState(() => _checklist[item] = val);
                  },
                ),
              );
            }).toList(),

            const SizedBox(height: 20),
            AppPrimaryButton(
              text: 'Complete & Log Inspection',
              icon: Icons.fact_check_rounded,
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Daily Vehicle Inspection Completed & Sent to HR!')),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
