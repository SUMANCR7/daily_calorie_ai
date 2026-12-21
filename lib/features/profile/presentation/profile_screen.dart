import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../auth/presentation/controllers/auth_controller.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  void _handleLogout(BuildContext context) {
    Get.dialog(
      AlertDialog(
        title: const Text('Logout'),
        content: const Text('Are you sure you want to logout?'),
        actions: [
          TextButton(
            onPressed: () {
              Get.back();
            },
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () async {
              Get.back();

              await Get.find<AuthController>().logout();
            },
            child: const Text(
              'Logout',
              style: TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );
  }

  // handleProfileRecovery

  Future<void> _handleProfileRecovery() async {
    String fullName = '';

    final result = await Get.dialog<String>(
      AlertDialog(
        title: const Text('Create User Profile'),
        content: TextField(
          onChanged: (value) {
            fullName = value;
          },
          decoration: const InputDecoration(
            labelText: 'Full Name',
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Get.back(result: fullName.trim());
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );

    if (result == null || result.isEmpty) return;

    final controller = Get.find<AuthController>();

    await controller.recoverUserProfile(
      fullName: result,
    );

    if (controller.errorMessage.value.isEmpty) {
      Get.snackbar(
        'Success',
        'User profile saved to Firestore!',
        snackPosition: SnackPosition.BOTTOM,
      );
    } else {
      Get.snackbar(
        'Error',
        controller.errorMessage.value,
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('My Profile', style: TextStyle(fontWeight: .bold)),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            // User Profile
            CircleAvatar(
              radius: 45,
              backgroundColor: Color(0xFFDDF4E8),
              child: Icon(Icons.person, size: 50, color: Color(0xFF16A36A)),
            ),
            SizedBox(height: 12),

            Text(
              'Your Name',
              style: TextStyle(fontSize: 22, fontWeight: .bold),
            ),
            SizedBox(height: 4),

            Text(
              'user@example.com',
              style: TextStyle(color: Colors.grey.shade600),
            ),
            OutlinedButton.icon(
              onPressed: () {},
              icon: Icon(Icons.edit_outlined),
              label: Text('Edit Profile'),
            ),

            const SizedBox(height: 12),

            OutlinedButton.icon(
              onPressed: _handleProfileRecovery,
              icon: const Icon(Icons.cloud_upload_outlined),
              label: const Text('Create Firestore Profile'),
            ),

           const SizedBox(height: 24),

            // Health Goals
            _buildSectionTitle('Health Goals'),

            _buildSettingTile(
              icon: Icons.local_fire_department,
              title: 'Daily Calorie Goal',
              subtitle: '2,000 kcal per day',
              onTap: () {},
            ),
            _buildSettingTile(
              icon: Icons.restaurant_menu,
              title: 'Nutrition Preferences',
              subtitle: 'Manage your food preferences',
              onTap: () {},
            ),
            SizedBox(height: 20),

            //Notifications
            _buildSectionTitle('Notifications'),

            SwitchListTile(
              secondary: Icon(
                Icons.notifications_outlined,
                color: Color(0xFF16A36A),
              ),
              title: Text('Daily Reminders'),
              subtitle: Text('Get reminders to track your meals'),
              value: true,
              activeTrackColor: Color(0xFF16A36A),
              onChanged: (value) {},
            ),
            SizedBox(height: 20),

            // App Settings
            _buildSectionTitle('App Settings'),

            _buildSettingTile(
              icon: Icons.language,
              title: 'Language',
              subtitle: 'English',
              onTap: () {},
            ),
            _buildSettingTile(
              icon: Icons.info_outline,
              title: 'About DailyCal AI',
              subtitle: 'App information',
              onTap: () {},
            ),
            SizedBox(height: 24),

            // Logout
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () => _handleLogout(context),
                icon: Icon(Icons.logout),
                label: Text('Logout'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.red,
                  side: BorderSide(color: Colors.red),
                  padding: EdgeInsets.symmetric(vertical: 14),
                ),
              ),
            ),
            SizedBox(height: 20),
            Text(
              'DailyCal AI • Version 1.0.0',
              style: TextStyle(color: Colors.grey.shade500, fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Padding(
        padding: EdgeInsets.only(bottom: 8),
        child: Text(title, style: TextStyle(fontSize: 17, fontWeight: .bold)),
      ),
    );
  }

  Widget _buildSettingTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return ListTile(
      contentPadding: EdgeInsets.symmetric(horizontal: 4),
      leading: Icon(icon, color: Color(0xFF16A36A)),
      title: Text(title),
      subtitle: Text(subtitle),
      trailing: Icon(Icons.chevron_right),
      onTap: onTap,
    );
  }
}
