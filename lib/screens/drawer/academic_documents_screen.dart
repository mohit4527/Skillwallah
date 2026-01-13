import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../const/app_color.dart';
import 'certificate_screen.dart';
import 'admit_card_screen.dart';
import 'id_card_screen.dart';
import 'marksheet_screen.dart';

class AcademicDocumentsScreen extends StatelessWidget {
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
          'academic_documents'.tr,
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
              icon: Icons.badge_outlined,
              title: 'admit_card'.tr,
              subtitle: 'download_admit_card'.tr,
              color: Colors.deepPurple,
              onTap: () {
                Get.to(() => AdmitCardScreen());
              },
            ),
            SizedBox(height: 16),
            _buildMaterialCard(
              icon: Icons.credit_card_rounded,
              title: 'id_card'.tr,
              subtitle: 'download_id_card'.tr,
              color: Colors.teal,
              onTap: () {
                Get.to(() => IdCardScreen());
              },
            ),
            SizedBox(height: 16),
            _buildMaterialCard(
              icon: Icons.description_outlined,
              title: 'marksheet'.tr,
              subtitle: 'view_download_marksheet'.tr,
              color: Colors.orange,
              onTap: () {
                Get.to(() => MarksheetScreen());
              },
            ),
            SizedBox(height: 16),
            _buildMaterialCard(
              icon: Icons.workspace_premium_rounded,
              title: 'certificate_results'.tr,
              subtitle: 'view_download_certificates'.tr,
              color: Colors.pink,
              onTap: () {
                Get.to(() => CertificateScreen());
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
