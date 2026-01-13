import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../const/app_color.dart';

class ContactUsScreen extends StatelessWidget {
  const ContactUsScreen({Key? key}) : super(key: key);

  Future<void> _makePhoneCall(String phoneNumber) async {
    final Uri launchUri = Uri(
      scheme: 'tel',
      path: phoneNumber,
    );
    await launchUrl(launchUri);
  }

  Future<void> _openWhatsApp(String phoneNumber) async {
    final Uri launchUri = Uri(
      scheme: 'https',
      host: 'wa.me',
      path: phoneNumber,
    );
    await launchUrl(launchUri, mode: LaunchMode.externalApplication);
  }

  Future<void> _sendEmail(String email) async {
    final Uri launchUri = Uri(
      scheme: 'mailto',
      path: email,
      queryParameters: {
        'subject': 'Contact from Skill Wallah App',
        'body': 'Hi Team,\n\nI would like to get in touch regarding...'
      },
    );
    await launchUrl(launchUri);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:  Text(
          'contact_us'.tr,
          style: TextStyle(
            color: AppColors.textWhite,
            fontWeight: FontWeight.w600,
          ),
        ),
        flexibleSpace: Container(
          decoration:  BoxDecoration(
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
            // Header Section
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
                      Icons.support_agent,
                      size: 30,
                      color: AppColors.textWhite,
                    ),
                  ),
                  const SizedBox(height: 15),
                   Text(
                    'get_in_touch'.tr,
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 8),
                   Text(
                     'contact_help_text'.tr,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 14,
                      color: AppColors.textSecondary,
                      height: 1.5,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            // Contact Options
             Text(
              'contact_options'.tr,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 15),

            // Phone Contact Card
            _buildContactCard(
              icon: Icons.phone,
              title: 'phone_call'.tr,
              subtitle: '+91 98765 43210',
              description: 'call_assistance'.tr,
              onTap: () => _makePhoneCall('+919876543210'),
              gradientColors: [AppColors.info, AppColors.categoryTech],
            ),

            const SizedBox(height: 15),

            // WhatsApp Contact Card
            _buildContactCard(
              icon: Icons.chat,
              title: 'whatsapp'.tr,
              subtitle: '+91 98765 43210',
              description: 'message_whatsapp'.tr,
              onTap: () => _openWhatsApp('+919876543210'),
              gradientColors: [AppColors.success, AppColors.accentGreen],
            ),

            const SizedBox(height: 15),

            // Email Contact Card
            _buildContactCard(
              icon: Icons.email,
              title: 'email'.tr,
              subtitle: 'support@skillwallah.com',
              description: 'send_inquiries'.tr,
              onTap: () => _sendEmail('support@skillwallah.com'),
              gradientColors: [AppColors.warning, AppColors.primaryOrange],
            ),

            const SizedBox(height: 30),

            // // Office Address
            // Container(
            //   width: double.infinity,
            //   padding: const EdgeInsets.all(20),
            //   decoration: BoxDecoration(
            //     color: AppColors.cardBackground,
            //     borderRadius: BorderRadius.circular(15),
            //     boxShadow: [
            //       BoxShadow(
            //         color: AppColors.grey300.withOpacity(0.3),
            //         blurRadius: 8,
            //         offset: const Offset(0, 2),
            //       ),
            //     ],
            //   ),
            //   child: Column(
            //     crossAxisAlignment: CrossAxisAlignment.start,
            //     children: [
            //       Row(
            //         children: [
            //           Container(
            //             padding: const EdgeInsets.all(8),
            //             decoration: BoxDecoration(
            //               gradient: AppColors.primaryGradient,
            //               borderRadius: BorderRadius.circular(8),
            //             ),
            //             child: const Icon(
            //               Icons.location_on,
            //               color: AppColors.textWhite,
            //               size: 20,
            //             ),
            //           ),
            //           const SizedBox(width: 12),
            //           const Text(
            //             'Office Address',
            //             style: TextStyle(
            //               fontSize: 16,
            //               fontWeight: FontWeight.w600,
            //               color: AppColors.textPrimary,
            //             ),
            //           ),
            //         ],
            //       ),
            //       const SizedBox(height: 15),
            //       const Text(
            //         'Skill Wallah EdTech Pvt. Ltd.\n'
            //             'Tech Hub, 3rd Floor\n'
            //             'Sector 18, Noida\n'
            //             'Uttar Pradesh - 201301\n'
            //             'India',
            //         style: TextStyle(
            //           fontSize: 14,
            //           color: AppColors.textSecondary,
            //           height: 1.6,
            //         ),
            //       ),
            //     ],
            //   ),
            // ),
            //
            // const SizedBox(height: 25),
            //
            // // Business Hours
            // Container(
            //   width: double.infinity,
            //   padding: const EdgeInsets.all(20),
            //   decoration: BoxDecoration(
            //     color: AppColors.cardBackground,
            //     borderRadius: BorderRadius.circular(15),
            //     boxShadow: [
            //       BoxShadow(
            //         color: AppColors.grey300.withOpacity(0.3),
            //         blurRadius: 8,
            //         offset: const Offset(0, 2),
            //       ),
            //     ],
            //   ),
            //   child: Column(
            //     crossAxisAlignment: CrossAxisAlignment.start,
            //     children: [
            //       Row(
            //         children: [
            //           Container(
            //             padding: const EdgeInsets.all(8),
            //             decoration: BoxDecoration(
            //               gradient: AppColors.primaryGradient,
            //               borderRadius: BorderRadius.circular(8),
            //             ),
            //             child: const Icon(
            //               Icons.access_time,
            //               color: AppColors.textWhite,
            //               size: 20,
            //             ),
            //           ),
            //           const SizedBox(width: 12),
            //           const Text(
            //             'Business Hours',
            //             style: TextStyle(
            //               fontSize: 16,
            //               fontWeight: FontWeight.w600,
            //               color: AppColors.textPrimary,
            //             ),
            //           ),
            //         ],
            //       ),
            //       const SizedBox(height: 15),
            //       const Text(
            //         'Monday - Friday: 9:00 AM - 7:00 PM\n'
            //             'Saturday: 10:00 AM - 5:00 PM\n'
            //             'Sunday: Closed',
            //         style: TextStyle(
            //           fontSize: 14,
            //           color: AppColors.textSecondary,
            //           height: 1.6,
            //         ),
            //       ),
            //     ],
            //   ),
            // ),
            //
            // const SizedBox(height: 25),
            //
            // // Support Team Section
            // Container(
            //   width: double.infinity,
            //   padding: const EdgeInsets.all(20),
            //   decoration: BoxDecoration(
            //     color: AppColors.cardBackground,
            //     borderRadius: BorderRadius.circular(15),
            //     boxShadow: [
            //       BoxShadow(
            //         color: AppColors.grey300.withOpacity(0.3),
            //         blurRadius: 8,
            //         offset: const Offset(0, 2),
            //       ),
            //     ],
            //   ),
            //   child: Column(
            //     crossAxisAlignment: CrossAxisAlignment.start,
            //     children: [
            //       Row(
            //         children: [
            //           Container(
            //             padding: const EdgeInsets.all(8),
            //             decoration: BoxDecoration(
            //               gradient: AppColors.primaryGradient,
            //               borderRadius: BorderRadius.circular(8),
            //             ),
            //             child: const Icon(
            //               Icons.headset_mic,
            //               color: AppColors.textWhite,
            //               size: 20,
            //             ),
            //           ),
            //           const SizedBox(width: 12),
            //           const Text(
            //             'Our Support Team',
            //             style: TextStyle(
            //               fontSize: 16,
            //               fontWeight: FontWeight.w600,
            //               color: AppColors.textPrimary,
            //             ),
            //           ),
            //         ],
            //       ),
            //       const SizedBox(height: 15),
            //       const Text(
            //         '• Technical Support: tech@skillwallah.com\n'
            //             '• Academic Support: academic@skillwallah.com\n'
            //             '• Billing Support: billing@skillwallah.com\n'
            //             '• General Inquiries: info@skillwallah.com',
            //         style: TextStyle(
            //           fontSize: 14,
            //           color: AppColors.textSecondary,
            //           height: 1.8,
            //         ),
            //       ),
            //     ],
            //   ),
            // ),
            //
            // const SizedBox(height: 25),
            //
            // // Response Time
            // Container(
            //   width: double.infinity,
            //   padding: const EdgeInsets.all(20),
            //   decoration: BoxDecoration(
            //     color: AppColors.cardBackground,
            //     borderRadius: BorderRadius.circular(15),
            //     border: Border.all(color: AppColors.accentGreen, width: 1),
            //   ),
            //   child: Column(
            //     crossAxisAlignment: CrossAxisAlignment.start,
            //     children: [
            //       Row(
            //         children: [
            //           const Icon(Icons.schedule, color: AppColors.accentGreen),
            //           const SizedBox(width: 10),
            //           const Text(
            //             'Response Time',
            //             style: TextStyle(
            //               fontSize: 16,
            //               fontWeight: FontWeight.w600,
            //               color: AppColors.textPrimary,
            //             ),
            //           ),
            //         ],
            //       ),
            //       const SizedBox(height: 15),
            //       const Text(
            //         '• Phone & WhatsApp: Immediate response\n'
            //             '• Email: Within 24 hours\n'
            //             '• Technical Issues: Within 2-4 hours\n'
            //             '• General Queries: Same business day',
            //         style: TextStyle(
            //           fontSize: 14,
            //           color: AppColors.textSecondary,
            //           height: 1.8,
            //         ),
            //       ),
            //     ],
            //   ),
            //),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildContactCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required String description,
    required VoidCallback onTap,
    required List<Color> gradientColors,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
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
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: gradientColors,
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                icon,
                color: AppColors.textWhite,
                size: 24,
              ),
            ),
            const SizedBox(width: 15),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    description,
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.arrow_forward_ios,
              size: 16,
              color: AppColors.grey400,
            ),
          ],
        ),
      ),
    );
  }
}
