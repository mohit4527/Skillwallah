import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'app_color.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:  Text(
          'privacy_policy'.tr,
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
                      Icons.shield,
                      size: 30,
                      color: AppColors.textWhite,
                    ),
                  ),
                  const SizedBox(height: 15),
                   Text(
                    'privacy_policy'.tr,
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Your privacy is our priority',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 14,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 5),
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

            // Privacy Content
            _buildSectionCard(
              '1. Information We Collect',
              'We collect the following types of information:\n• Personal information (name, email, phone number)\n• Educational progress and performance data\n• Device information and app usage analytics\n• Payment and transaction information\n• Location data (with permission)',
              Icons.info,
            ),

            const SizedBox(height: 15),

            _buildSectionCard(
              '2. How We Use Information',
              'Your information is used for the following purposes:\n• Providing personalized learning experiences\n• Progress tracking and generating reports\n• Customer support and communication\n• Service improvement and analytics\n• Processing payments and transactions',
              Icons.how_to_reg,
            ),

            const SizedBox(height: 15),

            _buildSectionCard(
              '3. Data Security',
              'We implement industry-standard security measures:\n• SSL encryption for data transmission\n• Secure server storage with encryption\n• Regular security audits and monitoring\n• Limited access controls\n• Firewall protection and intrusion detection',
              Icons.security,
            ),

            const SizedBox(height: 15),

            _buildSectionCard(
              '4. Information Sharing',
              'We share your information only in the following circumstances:\n• With your explicit consent\n• For legal compliance and law enforcement\n• With payment processors for transactions\n• With service providers (anonymized data only)\n• In case of business transfer or acquisition',
              Icons.share,
            ),

            const SizedBox(height: 15),

            _buildSectionCard(
              '5. Cookies and Tracking',
              'We use the following types of cookies:\n• Essential cookies (for app functionality)\n• Performance cookies (to understand usage patterns)\n• Personalization cookies (for better user experience)\n• Analytics cookies (for service improvement)',
              Icons.track_changes,
            ),

            const SizedBox(height: 15),

            _buildSectionCard(
              '6. Your Rights',
              'You have the following data protection rights:\n• Right to access your personal information\n• Right to correct inaccurate information\n• Right to delete your account and data\n• Right to data portability\n• Right to opt-out of marketing communications',
              Icons.verified_user,
            ),

            const SizedBox(height: 15),

            _buildSectionCard(
              '7. Children\'s Privacy',
              'Privacy protection for children under 13 is our special concern:\n• Parental consent required for data collection\n• Minimal data collection practices\n• Enhanced security measures\n• Regular data review and purging\n• COPPA compliance',
              Icons.child_care,
            ),

            const SizedBox(height: 15),

            _buildSectionCard(
              '8. Data Retention',
              'We retain your data for the following periods:\n• Active accounts: During service usage\n• Inactive accounts: Up to 3 years\n• Legal requirements: As required by law\n• Anonymous data: For research purposes indefinitely',
              Icons.schedule,
            ),

            const SizedBox(height: 15),

            _buildSectionCard(
              '9. International Transfers',
              'Your information may be processed securely:\n• Primary storage on servers located in India\n• Cloud service providers for backup and redundancy\n• Appropriate security safeguards in place\n• GDPR compliance for EU users',
              Icons.public,
            ),

            const SizedBox(height: 15),

            _buildSectionCard(
              '10. Third-Party Services',
              'We integrate with the following services:\n• Google Analytics for usage analytics\n• Payment gateways (Razorpay, Stripe)\n• Cloud storage providers (AWS, Google Cloud)\n• Communication services (email, SMS)\n• Social media platforms (optional)',
              Icons.integration_instructions,
            ),

            const SizedBox(height: 15),

            _buildSectionCard(
              '11. Policy Changes',
              'We will notify you of privacy policy changes through:\n• Email notifications to registered users\n• In-app notifications and alerts\n• Website updates and announcements\n• 30-day advance notice for major changes',
              Icons.update,
            ),

            const SizedBox(height: 30),

            // Contact for Privacy
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppColors.cardBackground,
                borderRadius: BorderRadius.circular(15),
                border: Border.all(color: AppColors.info, width: 1),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.contact_support, color: AppColors.info),
                      const SizedBox(width: 10),
                      const Text(
                        'Privacy-Related Inquiries',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 15),
                  const Text(
                    'For any questions about this Privacy Policy or data protection:\n\nEmail: privacy@skillwallah.com\nPhone: +91 98765 43210\nData Protection Officer: dpo@skillwallah.com\nAddress: Tech Hub, Sector 18, Noida, UP - 201301, India',
                    style: TextStyle(
                      fontSize: 14,
                      color: AppColors.textSecondary,
                      height: 1.6,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Footer
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: AppColors.primaryGradient,
                borderRadius: BorderRadius.circular(15),
              ),
              child: const Text(
                'Respecting your privacy is our responsibility. We are committed to protecting your data and maintaining your trust.',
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
