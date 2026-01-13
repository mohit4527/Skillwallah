import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'app_color.dart';

class TermsConditionsScreen extends StatelessWidget {
  const TermsConditionsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:  Text(
          'terms_conditions'.tr,
          style: TextStyle(
            color: AppColors.textWhite,
            fontWeight: FontWeight.w600,
          ),
        ),
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: AppColors.primaryGradient,
          ),
        ),
        iconTheme: const IconThemeData(color: AppColors.textWhite),
      ),
      backgroundColor: AppColors.background,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppColors.cardBackground,
                borderRadius: BorderRadius.circular(15),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.grey300.withOpacity(0.3),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(15),
                    decoration: BoxDecoration(
                      gradient: AppColors.primaryGradient,
                      borderRadius: BorderRadius.circular(50),
                    ),
                    child: const Icon(
                      Icons.description,
                      size: 30,
                      color: AppColors.textWhite,
                    ),
                  ),
                  const SizedBox(height: 15),
                   Text(
                    'terms_conditions'.tr,
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Last Updated: October 10, 2025',
                    style: TextStyle(
                      fontSize: 12,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            // Terms Content
            _buildSectionCard(
              '1. Acceptance of Terms',
              'By using this mobile application, you agree to be bound by these Terms and Conditions. If you do not agree to these terms, please do not use this application.',
              Icons.check_circle,
            ),

            const SizedBox(height: 15),

            _buildSectionCard(
              '2. Service Description',
              'Skill Wallah is an educational platform providing live classes, recorded lectures, quizzes, and assignments for students in classes 6-12. We offer comprehensive learning management system features.',
              Icons.school,
            ),

            const SizedBox(height: 15),

            _buildSectionCard(
              '3. User Account',
              'You must provide accurate and complete information when creating an account. You are responsible for maintaining the security of your account and must not share your password with others.',
              Icons.account_circle,
            ),

            const SizedBox(height: 15),

            _buildSectionCard(
              '4. Payment Policy',
              'All payments are processed through secure payment gateways. Course purchases are subject to our 7-day refund policy. Subscription fees are non-refundable after the trial period.',
              Icons.payment,
            ),

            const SizedBox(height: 15),

            _buildSectionCard(
              '5. Content Usage',
              'All educational content is for personal use only. Content may not be copied, downloaded, or distributed without permission. Unauthorized sharing may result in legal action and account termination.',
              Icons.copyright,
            ),

            const SizedBox(height: 15),

            _buildSectionCard(
              '6. Prohibited Activities',
              '• Providing false information\n• Harassing or harming other users\n• Interfering with technical systems\n• Copyright infringement\n• Creating multiple accounts\n• Commercial use of content',
              Icons.block,
            ),

            const SizedBox(height: 15),

            _buildSectionCard(
              '7. Privacy Protection',
              'Your personal information is protected according to our Privacy Policy. We do not share your data with third parties without consent, except as required by law.',
              Icons.privacy_tip,
            ),

            const SizedBox(height: 15),

            _buildSectionCard(
              '8. Service Modifications',
              'The Company reserves the right to modify, suspend, or discontinue the service at any time. Users will be notified of significant changes via email or in-app notifications.',
              Icons.update,
            ),

            const SizedBox(height: 15),

            _buildSectionCard(
              '9. Limitation of Liability',
              'The Company is not liable for technical issues, internet connectivity problems, or data loss. The service is provided "as is" without warranties of any kind.',
              Icons.warning,
            ),

            const SizedBox(height: 15),

            _buildSectionCard(
              '10. Intellectual Property',
              'All content, trademarks, logos, and intellectual property belong to Skill Wallah or its licensors. Users may not use our intellectual property without written permission.',
              Icons.copyright,
            ),

            const SizedBox(height: 15),

            _buildSectionCard(
              '11. Termination',
              'We may terminate or suspend your account for violation of these terms. Upon termination, your access to paid content will be revoked without refund.',
              Icons.cancel,
            ),

            const SizedBox(height: 15),

            _buildSectionCard(
              '12. Contact Information',
              'For questions about these Terms and Conditions:\nEmail: legal@skillwallah.com\nPhone: +91 98765 43210\nAddress: Tech Hub, Sector 18, Noida, UP - 201301, India',
              Icons.contact_support,
            ),

            const SizedBox(height: 30),

            // Footer
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: AppColors.primaryGradient,
                borderRadius: BorderRadius.circular(15),
              ),
              child: const Text(
                'By accepting these Terms and Conditions, you are beginning a safe and productive educational journey with Skill Wallah.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14,
                  color: AppColors.textWhite,
                  height: 1.5,
                ),
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionCard(String title, String content, IconData icon) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: AppColors.grey300.withOpacity(0.3),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  gradient: AppColors.primaryGradient,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  icon,
                  color: AppColors.textWhite,
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 15),
          Text(
            content,
            style: const TextStyle(
              fontSize: 14,
              color: AppColors.textSecondary,
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }
}
