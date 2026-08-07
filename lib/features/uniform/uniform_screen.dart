import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../shared/widgets/app_buttons.dart';
import '../../shared/widgets/app_text_field.dart';

class UniformScreen extends StatefulWidget {
  const UniformScreen({super.key});

  @override
  State<UniformScreen> createState() => _UniformScreenState();
}

class _UniformScreenState extends State<UniformScreen> {
  String _selectedItem = 'Work Uniform Shirt';
  String _selectedSize = 'L';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Uniform & Equipment Request')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              color: AppColors.primaryContainer.withOpacity(0.4),
              child: const Padding(
                padding: EdgeInsets.all(14.0),
                child: Row(
                  children: [
                    Icon(Icons.info_outline, color: AppColors.primary),
                    SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'Requests are fulfilled by HR & Logistics depot upon manager approval.',
                        style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),
            const Text('Item Type', style: TextStyle(fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),
            DropdownButtonFormField<String>(
              value: _selectedItem,
              decoration: const InputDecoration(prefixIcon: Icon(Icons.checkroom_outlined)),
              items: ['Work Uniform Shirt', 'Safety Steel Boots', 'Lusail ID Card Re-issue', 'Company Tie', 'Safety Helmet']
                  .map((item) => DropdownMenuItem(value: item, child: Text(item)))
                  .toList(),
              onChanged: (val) {
                if (val != null) setState(() => _selectedItem = val);
              },
            ),

            const SizedBox(height: 16),
            const Text('Size', style: TextStyle(fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),
            Row(
              children: ['S', 'M', 'L', 'XL', 'XXL'].map((size) {
                final isSelected = size == _selectedSize;
                return Padding(
                  padding: const EdgeInsets.only(right: 8.0),
                  child: ChoiceChip(
                    label: Text(size),
                    selected: isSelected,
                    selectedColor: AppColors.primary,
                    labelStyle: TextStyle(color: isSelected ? Colors.white : AppColors.textPrimaryLight),
                    onSelected: (selected) {
                      if (selected) setState(() => _selectedSize = size);
                    },
                  ),
                );
              }).toList(),
            ),

            const SizedBox(height: 16),
            const AppTextField(label: 'Reason for Replacement', hint: 'e.g. Size exchange, worn out item...', maxLines: 2),

            const SizedBox(height: 24),
            AppPrimaryButton(
              text: 'Submit Item Request',
              icon: Icons.send_rounded,
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Item Request Submitted to HR Logistics!')),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
