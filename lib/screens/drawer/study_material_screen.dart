import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../const/app_color.dart';
import 'test_quiz.dart';
import 'assignment_screen.dart';
import 'video_classes_screen.dart';
import 'programs_screen.dart';
import 'subjects_screen.dart';

class StudyMaterialScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        flexibleSpace: Container(
          decoration: BoxDecoration(gradient: AppColors.primaryGradient),
        ),
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios_new_rounded,
            color: AppColors.textWhite,
          ),
          onPressed: () => Get.back(),
        ),
        title: Text(
          'study_material'.tr,
          style: TextStyle(
            color: AppColors.textWhite,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            SizedBox(height: 8),
            _buildMaterialCard(
              icon: Icons.school_rounded,
              title: 'Courses',
              subtitle: 'access_all_learning'.tr,
              color: Colors.purple,
              onTap: () {
                Get.to(() => TestQuizScreen());
              },
            ),
            SizedBox(height: 16),
            _buildMaterialCard(
              icon: Icons.workspace_premium_rounded,
              title: 'Programs',
              subtitle: 'View all available programs',
              color: Colors.orange,
              onTap: () {
                Get.to(() => ProgramsScreen());
              },
            ),
            SizedBox(height: 16),
            _buildMaterialCard(
              icon: Icons.subject_rounded,
              title: 'Subjects',
              subtitle: 'Browse all subjects',
              color: Colors.teal,
              onTap: () {
                Get.to(() => SubjectsScreen());
              },
            ),
            SizedBox(height: 16),
            _buildMaterialCard(
              icon: Icons.assignment_outlined,
              title: 'my_assignments'.tr,
              subtitle: 'view_submit_assignments'.tr,
              color: Colors.indigo,
              onTap: () {
                Get.to(() => AssignmentsScreen());
              },
            ),
            SizedBox(height: 16),
            _buildMaterialCard(
              icon: Icons.video_library_rounded,
              title: 'All Video Classes',
              subtitle: 'Watch recorded video classes',
              color: Colors.redAccent,
              onTap: () {
                Get.to(() => AllVideoClassesScreen());
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMaterialCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: AppColors.cardBackground,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: color.withOpacity(0.3), width: 1.5),
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.15),
              blurRadius: 12,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [color, color.withOpacity(0.7)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(14),
                boxShadow: [
                  BoxShadow(
                    color: color.withOpacity(0.3),
                    blurRadius: 8,
                    offset: Offset(0, 3),
                  ),
                ],
              ),
              child: Icon(icon, color: Colors.white, size: 32),
            ),
            SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
            Icon(Icons.arrow_forward_ios_rounded, color: color, size: 20),
          ],
        ),
      ),
    );
  }
}
