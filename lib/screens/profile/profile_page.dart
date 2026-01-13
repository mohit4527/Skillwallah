// profile_screen.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../const/app_color.dart';
import 'widget/contact_us.dart';
import '../../const/privacy_policy.dart';
import '../../const/term_condition.dart';
import '../../controller/profile_controller.dart';
import '../auth/login_screen.dart';

// ============ PROFILE SCREEN ============
class ProfileScreen extends StatelessWidget {
  final ProfileController controller = Get.put(ProfileController());
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: AppColors.background,
      appBar: _buildAppBar(),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Profile Header
            ProfileHeader(),

            // Profile Details Section
            ProfileDetailsSection(),
            SizedBox(height: 10),

            // Account Settings Section
            // AccountSettingsSection(),
            //  SizedBox(height: 24),

            // Help & Support Section
            HelpSupportSection(),
            SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: AppColors.cardBackground,
      elevation: 0,
      centerTitle: true,
      title: Text(
        'profile'.tr,
        style: TextStyle(
          color: AppColors.textPrimary,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

// ============ PROFILE HEADER ============
class ProfileHeader extends StatelessWidget {
  final ProfileController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.isLoading.value) {
        return Container(
          width: double.infinity,
          height: 236,
          margin: EdgeInsets.all(15),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            gradient: AppColors.primaryGradient,
          ),
          child: Center(child: CircularProgressIndicator(color: Colors.white)),
        );
      }

      final profile = controller.profileData.value;
      if (profile == null) {
        return Container(
          height: 236,
          margin: EdgeInsets.all(15),
          child: Center(child: Text('No profile data')),
        );
      }

      return Container(
        width: double.infinity,
        height: 236,
        margin: EdgeInsets.all(15),
        padding: EdgeInsets.symmetric(vertical: 20, horizontal: 16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: AppColors.primaryGradient,
        ),
        child: Column(
          children: [
            Stack(
              children: [
                CircleAvatar(
                  radius: 50,
                  backgroundColor: Colors.white,
                  child: Text(
                    profile.name.isNotEmpty
                        ? profile.name[0].toUpperCase()
                        : 'S',
                    style: TextStyle(
                      fontSize: 40,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primaryBlue,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 15),
            Text(
              profile.name,
              style: TextStyle(
                color: AppColors.textWhite,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 6),
            Text(
              profile.email,
              style: TextStyle(
                color: AppColors.textWhite.withOpacity(0.9),
                fontSize: 14,
              ),
            ),
            SizedBox(height: 4),
            Text(
              profile.registrationNo,
              style: TextStyle(
                color: AppColors.textWhite.withOpacity(0.85),
                fontSize: 12,
              ),
            ),
            SizedBox(height: 2),
          ],
        ),
      );
    });
  }
}

// ============ PROFILE DETAILS SECTION ============
class ProfileDetailsSection extends StatelessWidget {
  final ProfileController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.isLoading.value) {
        return Container(
          margin: EdgeInsets.symmetric(horizontal: 16),
          padding: EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: AppColors.cardBackground,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Center(child: CircularProgressIndicator()),
        );
      }

      final profile = controller.profileData.value;
      if (profile == null) return SizedBox.shrink();

      return Container(
        margin: EdgeInsets.symmetric(horizontal: 16),
        padding: EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: AppColors.cardBackground,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: AppColors.grey300.withOpacity(0.5),
              blurRadius: 12,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'personal_details'.tr,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
            SizedBox(height: 16),
            _buildDetailRow(Icons.phone, 'Phone', profile.phone),
            Divider(height: 24),
            _buildDetailRow(Icons.email, 'Email', profile.email),
            Divider(height: 24),
            _buildDetailRow(Icons.school, 'Course', profile.courseName),
            Divider(height: 24),
            _buildDetailRow(Icons.group, 'Batch', profile.batchName),
            Divider(height: 24),
            _buildDetailRow(Icons.business, 'Branch Code', profile.branchCode),
            Divider(height: 24),
            _buildDetailRow(
              Icons.store,
              'Franchise Code',
              profile.franchiseCode,
            ),
            Divider(height: 24),
            _buildDetailRow(
              Icons.badge,
              'Registration No',
              profile.registrationNo,
            ),
            Divider(height: 24),
            _buildDetailRow(Icons.person, 'Father Name', profile.fatherName),
            Divider(height: 24),
            _buildDetailRow(
              Icons.phone_android,
              'Father Phone',
              profile.fatherPhone,
            ),
            Divider(height: 24),
            _buildDetailRow(
              Icons.person_outline,
              'Mother Name',
              profile.motherName,
            ),
            Divider(height: 24),
            _buildDetailRow(Icons.home, 'Address', profile.address),
            Divider(height: 24),
            _buildDetailRow(Icons.info, 'Status', profile.status),
          ],
        ),
      );
    });
  }

  Widget _buildDetailRow(IconData icon, String label, String value) {
    return Row(
      children: [
        Icon(icon, color: AppColors.primaryBlue, size: 20),
        SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(color: AppColors.textSecondary, fontSize: 12),
              ),
              SizedBox(height: 4),
              Text(
                value.isEmpty ? 'N/A' : value,
                style: TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// ============ HELP & SUPPORT SECTION ============
class HelpSupportSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            'help_support'.tr,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
        ),
        SizedBox(height: 12),
        // _buildHelpItem(Icons.help_outline_rounded, 'FAQs', 'Common questions answered'),
        _buildHelpItem(
          context,
          Icons.mail_outline_rounded,
          'contact_us'.tr, // ✅ Updated
          'get_in_touch'.tr, // ✅ Updated
          () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => ContactUsScreen()),
            );
          },
        ),
        _buildHelpItem(
          context,
          Icons.description_outlined,
          'terms_conditions'.tr, // ✅ Updated
          'read_policies'.tr, // ✅ Updated
          () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => TermsConditionsScreen()),
            );
          },
        ),
        _buildHelpItem(
          context,
          Icons.shield_outlined,
          'privacy_policy'.tr, // ✅ Updated
          'data_safe'.tr, // ✅ Updated
          () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => PrivacyPolicyScreen()),
            );
          },
        ),
        SizedBox(height: 16),

        // Logout Button
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: GestureDetector(
            onTap: () => _showLogoutDialog(context),
            child: Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(vertical: 14),
              decoration: BoxDecoration(
                color: AppColors.error.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.error.withOpacity(0.3)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.logout_rounded, color: AppColors.error, size: 20),
                  SizedBox(width: 8),
                  Text(
                    'logout'.tr,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: AppColors.error,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildHelpItem(
    BuildContext context,
    IconData icon,
    String title,
    String subtitle,
    VoidCallback onTap,
  ) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: AppColors.cardBackground,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: AppColors.grey300.withOpacity(0.3),
              blurRadius: 8,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: AppColors.accentGreen.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: AppColors.accentGreen, size: 22),
            ),
            SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 12,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.arrow_forward_ios_rounded,
              color: AppColors.textSecondary,
              size: 16,
            ),
          ],
        ),
      ),
    );
  }

  // Logout Dialog Function
  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          title: Row(
            children: [
              Icon(Icons.logout_rounded, color: AppColors.error),
              SizedBox(width: 10),
              Text(
                'logout'.tr,
                style: TextStyle(
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          content: Text(
            'logout_message'.tr,
            style: TextStyle(color: AppColors.textSecondary, fontSize: 16),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(
                'cancel'.tr,
                style: TextStyle(color: AppColors.textSecondary, fontSize: 16),
              ),
            ),
            Container(
              decoration: BoxDecoration(
                gradient: AppColors.primaryGradient,
                borderRadius: BorderRadius.circular(8),
              ),
              child: TextButton(
                onPressed: () {
                  Navigator.of(context).pop();
                  _performLogout(context);
                },
                child: Text(
                  'logout'.tr,
                  style: TextStyle(
                    color: AppColors.textWhite,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  // Actual Logout Function
  void _performLogout(BuildContext context) {
    // Clear user data, tokens, SharedPreferences etc.
    // Example:
    // SharedPreferences.getInstance().then((prefs) {
    //   prefs.clear();
    // });

    // Navigate to Login Screen
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(
        builder: (context) => LoginScreen(),
      ), // Replace with your login screen
      (Route<dynamic> route) => false,
    );

    // Show success message
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Logged out successfully'),
        backgroundColor: AppColors.success,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }
}
