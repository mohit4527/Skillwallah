import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart'; // Add this import
import '../../../const/app_color.dart';
import '../../deshboard/quiz_screen.dart';
import '../../deshboard/test_page.dart';


class QuickAccessSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            'quick_access'.tr,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
        ),
        SizedBox(height: 16),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              Expanded(
                child: _buildQuickCard(
                  'tests'.tr,
                  Icons.task,
                  AppColors.info,
                      () => Get.to(() => TestScreen()), // GetX navigation
                ),
              ),
              SizedBox(width: 12),
              Expanded(
                child: _buildQuickCard(
                  'Question Paper',
                  Icons.description_outlined,
                  AppColors.warning,
                      () => Get.to(() => QuizScreen()), // GetX navigation
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 12),
        // Padding(
        //   padding: EdgeInsets.symmetric(horizontal: 16),
        //   child: Row(
        //     children: [
        //       Expanded(
        //         child: _buildQuickCard(
        //           'Certificates',
        //           Icons.workspace_premium,
        //           AppColors.success,
        //               () {
        //             Get.snackbar(
        //               'Coming Soon',
        //               'Certificates screen will be available soon!',
        //               backgroundColor: AppColors.success,
        //               colorText: AppColors.textWhite,
        //               snackPosition: SnackPosition.BOTTOM,
        //               borderRadius: 10,
        //               margin: EdgeInsets.all(10),
        //             );
        //           },
        //         ),
        //       ),
        //       SizedBox(width: 12),
        //       Expanded(
        //         child: _buildQuickCard(
        //           'Payments',
        //           Icons.payment,
        //           AppColors.categoryBusiness,
        //               () {
        //             Get.snackbar(
        //               'Coming Soon',
        //               'Payments screen will be available soon!',
        //               backgroundColor: AppColors.categoryBusiness,
        //               colorText: AppColors.textWhite,
        //               snackPosition: SnackPosition.BOTTOM,
        //               borderRadius: 10,
        //               margin: EdgeInsets.all(10),
        //             );
        //           },
        //         ),
        //       ),
        //     ],
        //   ),
        // ),
      ],
    );
  }

  Widget _buildQuickCard(
      String title,
      IconData icon,
      Color color,
      VoidCallback onTap,
      ) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: AppColors.cardBackground,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: AppColors.grey300.withOpacity(0.5),
              blurRadius: 10,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: color.withOpacity(0.15),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: color, size: 28),
            ),
            SizedBox(height: 12),
            Text(
              title,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
