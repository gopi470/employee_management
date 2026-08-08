import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_constants.dart';
import '../../shared/dummy_data/mock_data.dart';
import '../../shared/widgets/app_cards.dart';

class EmployeeDirectoryScreen extends StatelessWidget {
  const EmployeeDirectoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Employee Directory'),
        actions: [
          IconButton(icon: const Icon(Icons.person_add_alt_outlined), onPressed: () {}),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppConstants.pagePaddingH,
              vertical: AppConstants.spaceM,
            ),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search staff by name, ID, department...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: const Icon(Icons.tune),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(AppConstants.radiusL)),
              ),
            ),
          ),

          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: AppConstants.pagePaddingH),
              itemCount: MockData.mockUsers.length,
              itemBuilder: (context, index) {
                final user = MockData.mockUsers[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: AppConstants.spaceS),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundImage: NetworkImage(user['avatar']),
                    ),
                    title: Text(user['name'], style: Theme.of(context).textTheme.titleSmall),
                    subtitle: Text('${user['roleLabel']} • ${user['department']} (${user['id']})'),
                    trailing: AppStatusBadge(status: 'Active', customColor: AppColors.success),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
