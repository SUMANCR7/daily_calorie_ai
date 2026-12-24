import 'package:daily_calorie_ai/features/profile/presentation/calorie_goal_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../auth/presentation/controllers/auth_controller.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  late final AuthController authController;

  @override
  void initState() {
    super.initState();

    authController = Get.find<AuthController>();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      authController.loadUserProfile();
    });
  }

  void _handleLogout(BuildContext context) {
    Get.dialog(
      AlertDialog(
        title: const Text('Logout'),
        content: const Text('Are you sure you want to logout?'),
        actions: [
          TextButton(onPressed: () => Get.back(), child: const Text('Cancel')),
          TextButton(
            onPressed: () async {
              Get.back();
              await authController.logout();
            },
            child: const Text('Logout', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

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
          TextButton(onPressed: () => Get.back(), child: const Text('Cancel')),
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

    await authController.recoverUserProfile(fullName: result);

    if (authController.errorMessage.value.isEmpty) {
      await authController.loadUserProfile();

      Get.snackbar(
        'Success',
        'User profile saved to Firestore!',
        snackPosition: SnackPosition.BOTTOM,
      );
    } else {
      Get.snackbar(
        'Error',
        authController.errorMessage.value,
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  Future<void> _handleEditProfile() async {
    final currentName = authController.userProfile.value?['fullName'] ?? '';

    String fullName = currentName;

    final result = await Get.dialog<String>(
      AlertDialog(
        title: const Text('Edit Profile'),
        content: TextField(
          controller: TextEditingController(text: currentName),
          onChanged: (value) {
            fullName = value;
          },
          decoration: const InputDecoration(
            labelText: 'Full Name',
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(onPressed: () => Get.back(), child: const Text('Cancel')),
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

    await authController.updateProfile(fullName: result);

    if (authController.errorMessage.value.isEmpty) {
      Get.snackbar(
        'Success',
        'Profile updated successfully!',
        snackPosition: SnackPosition.BOTTOM,
      );
    } else {
      Get.snackbar(
        'Error',
        authController.errorMessage.value,
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  Future<void> _handleRemoveProfilePhoto() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Remove Profile Photo'),
        content: const Text(
          'Are you sure you want to remove your profile photo?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Remove'),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      await authController.removeProfilePhoto();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'My Profile',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Obx(() {
              final photoUrl = authController.userProfile.value?['photoUrl'];

              return CircleAvatar(
                radius: 60,
                backgroundColor: const Color(0xFFDDF4E8),
                backgroundImage: photoUrl != null && photoUrl.isNotEmpty
                    ? NetworkImage(photoUrl)
                    : null,
                child: photoUrl == null || photoUrl.isEmpty
                    ? const Icon(
                        Icons.person,
                        size: 50,
                        color: Color(0xFF16A36A),
                      )
                    : null,
              );
            }),
            const SizedBox(height: 12),

            Obx(() {
              if (authController.isProfileLoading.value) {
                return const CircularProgressIndicator();
              }

              final profile = authController.userProfile.value;

              return Column(
                children: [
                  Text(
                    profile?['fullName'] ?? 'Your Name',
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    profile?['email'] ?? 'Email not available',
                    style: TextStyle(color: Colors.grey.shade600),
                  ),
                ],
              );
            }),

            const SizedBox(height: 12),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                OutlinedButton.icon(
                  onPressed: _handleEditProfile,
                  icon: const Icon(Icons.edit_outlined),
                  label: const Text('Edit Profile'),
                ),

                const SizedBox(width: 10),


                Obx(() {
                  return OutlinedButton.icon(
                    onPressed: authController.isLoading.value
                        ? null
                        : authController.pickAndUploadProfilePhoto,
                    icon: authController.isLoading.value
                        ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                      ),
                    )
                        : const Icon(Icons.camera_alt_outlined),
                    label: Text(
                      authController.isLoading.value
                          ? 'Uploading...'
                          : 'Change Photo',
                    ),
                  );
                }),
              ],
            ),

            Obx(() {
              final photoUrl =
              authController.userProfile.value?['photoUrl'];

              if (photoUrl == null || photoUrl.isEmpty) {
                return const SizedBox.shrink();
              }

              return TextButton.icon(
                onPressed: authController.isLoading.value
                    ? null
                    : _handleRemoveProfilePhoto,
                icon: const Icon(
                  Icons.delete_outline,
                  color: Colors.red,
                ),
                label: const Text(
                  'Remove Photo',
                  style: TextStyle(color: Colors.red),
                ),
              );
            }),

            const SizedBox(height: 8),

            OutlinedButton.icon(
              onPressed: _handleProfileRecovery,
              icon: const Icon(Icons.cloud_upload_outlined),
              label: const Text('Create Firestore Profile'),
            ),

            const SizedBox(height: 24),

            _buildSectionTitle('Health Goals'),

            _buildSettingTile(
              icon: Icons.local_fire_department,
              title: 'Daily Calorie Goal',
              subtitle: '2,000 kcal per day',
              onTap: () {
                Get.to(() => CalorieGoalScreen());
              },
            ),

            _buildSettingTile(
              icon: Icons.restaurant_menu,
              title: 'Nutrition Preferences',
              subtitle: 'Manage your food preferences',
              onTap: () {},
            ),

            const SizedBox(height: 20),

            _buildSectionTitle('Notifications'),

            SwitchListTile(
              secondary: const Icon(
                Icons.notifications_outlined,
                color: Color(0xFF16A36A),
              ),
              title: const Text('Daily Reminders'),
              subtitle: const Text('Get reminders to track your meals'),
              value: true,
              activeTrackColor: const Color(0xFF16A36A),
              onChanged: (value) {},
            ),

            const SizedBox(height: 20),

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

            const SizedBox(height: 24),

            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () => _handleLogout(context),
                icon: const Icon(Icons.logout),
                label: const Text('Logout'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.red,
                  side: const BorderSide(color: Colors.red),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
              ),
            ),

            const SizedBox(height: 20),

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
        padding: const EdgeInsets.only(bottom: 8),
        child: Text(
          title,
          style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
        ),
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
      contentPadding: const EdgeInsets.symmetric(horizontal: 4),
      leading: Icon(icon, color: const Color(0xFF16A36A)),
      title: Text(title),
      subtitle: Text(subtitle),
      trailing: const Icon(Icons.chevron_right),
      onTap: onTap,
    );
  }
}
