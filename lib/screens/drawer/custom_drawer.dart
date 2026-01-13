// ============ CUSTOM DRAWER ============ (सिर्फ ये 2 changes)
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:skillwallah/screens/drawer/test_quiz.dart';
import 'package:skillwallah/screens/drawer/academic_documents_screen.dart';
import 'package:skillwallah/screens/drawer/study_material_screen.dart';

import '../../const/app_color.dart';
import '../auth/login_screen.dart';
import 'setting.dart';
import 'assignment_screen.dart';

class CustomDrawer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Container(
        color: AppColors.cardBackground,
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            Container(
              height: 220,
              decoration: BoxDecoration(gradient: AppColors.primaryGradient),
              child: SafeArea(
                child: Center(
                  // ← सिर्फ ये add किया
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center, // ← और ये
                    children: [
                      CircleAvatar(
                        radius: 40,
                        backgroundImage: NetworkImage(
                          'https://i.pravatar.cc/150?img=12',
                        ),
                        backgroundColor: Colors.white,
                      ),
                      SizedBox(height: 10),
                      Text(
                        'Rajdax Nene',
                        style: TextStyle(
                          color: AppColors.textWhite,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'rajdax@example.com',
                        style: TextStyle(
                          color: AppColors.textWhite.withOpacity(0.9),
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            SizedBox(height: 4),
            _buildDrawerItem(Icons.book_rounded, 'study_material'.tr, () {
              Get.to(() => StudyMaterialScreen());
            }),
            _buildDrawerItem(
              Icons.folder_special_rounded,
              'academic_documents'.tr,
              () {
                Get.to(() => AcademicDocumentsScreen());
              },
            ),

            _buildDrawerItem(Icons.settings_rounded, 'settings'.tr, () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => AccountSettingsSection(),
                ),
              );
            }),
            Divider(height: 32, thickness: 1),
            _buildDrawerItem(Icons.logout_rounded, 'logout'.tr, () {
              showDialog(
                context: context,
                builder:
                    (context) => AlertDialog(
                      backgroundColor: Colors.transparent,
                      content: Container(
                        decoration: BoxDecoration(
                          gradient: AppColors.primaryGradient,
                          borderRadius: BorderRadius.circular(15),
                        ),
                        padding: EdgeInsets.all(20),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              'logout'.tr,
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: AppColors.textWhite,
                              ),
                            ),
                            SizedBox(height: 12),
                            Text(
                              'logout_message'.tr,
                              style: TextStyle(
                                fontSize: 16,
                                color: AppColors.textWhite.withOpacity(0.9),
                              ),
                              textAlign: TextAlign.center,
                            ),
                            SizedBox(height: 20),
                            Row(
                              children: [
                                Expanded(
                                  child: TextButton(
                                    onPressed: () => Navigator.pop(context),
                                    child: Text(
                                      'cancel'.tr,
                                      style: TextStyle(
                                        color: AppColors.textWhite,
                                      ),
                                    ),
                                  ),
                                ),
                                SizedBox(width: 12),
                                Expanded(
                                  child: TextButton(
                                    onPressed: () {
                                      Navigator.pushAndRemoveUntil(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) => LoginScreen(),
                                        ),
                                        (route) =>
                                            false, // Clear all previous routes
                                      );
                                    },
                                    child: Text(
                                      'logout'.tr,
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 20,
                                        color: AppColors.textWhite,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
              );
            }, color: AppColors.error),
          ],
        ),
      ),
    );
  }

  Widget _buildDrawerItem(
    IconData icon,
    String title,
    VoidCallback onTap, {
    Color? color,
  }) {
    return ListTile(
      leading: Container(
        padding: EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: (color ?? AppColors.primaryBlue).withOpacity(0.1),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, color: color ?? AppColors.primaryBlue, size: 22),
      ),
      title: Text(
        title,
        style: TextStyle(
          color: color ?? AppColors.textPrimary,
          fontWeight: FontWeight.w500,
          fontSize: 15,
        ),
      ),
      trailing: Icon(
        Icons.arrow_forward_ios_rounded,
        size: 16,
        color: AppColors.textSecondary,
      ),
      onTap: onTap,
    );
  }
}
