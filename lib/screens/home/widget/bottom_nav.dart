// widget/bottom_nav.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../const/app_color.dart';
import '../../../controller/home_controller.dart';

class CustomBottomNav extends StatelessWidget {
  final HomeController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        boxShadow: [
          BoxShadow(
            color: AppColors.grey300.withOpacity(0.3),
            blurRadius: 15,
            offset: Offset(0, -5),
          ),
        ],
      ),
      child: SafeArea(
        child: Obx(
          () => Container(
            height: 70,
            padding: EdgeInsets.symmetric(horizontal: 4, vertical: 6),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Expanded(
                  child: _buildNavItem(0, Icons.home_rounded, 'home'.tr),
                ), // ✅ Updated
                Expanded(
                  child: _buildNavItem(1, Icons.school, 'courses'.tr),
                ), // ✅ Updated
                Expanded(
                  child: _buildNavItem(2, Icons.task, 'tests'.tr),
                ), // ✅ Updated
                Expanded(
                  child: _buildNavItem(
                    3,
                    Icons.workspace_premium_rounded,
                    'Programs',
                  ),
                ), // ✅ Programs
                Expanded(
                  child: _buildNavItem(4, Icons.person_rounded, 'profile'.tr),
                ), // ✅ Updated
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(int index, IconData icon, String label) {
    final isSelected = controller.selectedIndex.value == index;
    return GestureDetector(
      onTap: () => controller.changeTab(index),
      child: AnimatedContainer(
        duration: Duration(milliseconds: 300),
        padding: EdgeInsets.symmetric(horizontal: 4, vertical: 6),
        margin: EdgeInsets.symmetric(horizontal: 2),
        decoration: BoxDecoration(
          gradient: isSelected ? AppColors.primaryGradient : null,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              color: isSelected ? AppColors.textWhite : AppColors.textSecondary,
              size: 20,
            ),
            if (isSelected) ...[
              SizedBox(height: 2),
              Text(
                label,
                style: TextStyle(
                  color: AppColors.textWhite,
                  fontWeight: FontWeight.w600,
                  fontSize: 10,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
