// lib/translations.dart
import 'package:get/get.dart';

class AppTranslations extends Translations {
  @override
  Map<String, Map<String, String>> get keys => {
    'en_US': {
      // Navigation & Bottom Nav
      'home': 'Home',
      'courses': 'Courses',
      'tests': 'Tests',
      'quizzes': 'Quizzes',
      'profile': 'Profile',

      // Home Screen
      'welcome_back': 'Welcome back',
      'nice_experience': 'Have a nice experience today',
      'explore_courses': 'Explore Courses',
      'free_premium_courses': 'Free and Premium courses for you',
      'upcoming_live_classes': 'Upcoming Online Live Classes',
      'join_interactive_sessions': 'Join interactive sessions',

      // Today's Overview Section
      'todays_overview': "Today's Overview",
      'classes_today': 'Classes\nToday',
      'pending_tasks': 'Pending\nTasks',
      'progress_rate': 'Progress\nRate',

      // ============ Ask Doubt Section ============
      'ask_doubt': 'Ask Doubt',
      'have_doubt': 'Have a Doubt?',
      'ask_instantly': 'Ask instantly and get help',

      // ============ Quick Access Section ============
      'quick_access': 'Quick Access',
      'test': 'Test',
      'quiz': 'Quiz',

      // ============ Custom Drawer ============
      'course_test_quizzes': 'Course & Test & Quizzes',
      'study_material': 'Study Material',
      'academic_documents': 'Academic Documents',
      'settings': 'Settings',

      // Study Material Items
      'courses_tests_quizzes': 'Courses, Tests & Quizzes',
      'access_all_learning': 'Access all learning resources',
      'view_submit_assignments': 'View and submit your assignments',
      'all_live_classes': 'All Live Classes',
      'join_live_sessions': 'Join interactive live sessions',
      'logout': 'Logout',
      'logout_message': 'Are you sure you want to logout?',
      'cancel': 'Cancel',

      // Profile Screen
      'personal_details': 'Personal Details',
      'account_settings': 'Account Settings',
      'help_support': 'Help & Support',
      'phone': 'Phone',
      'email': 'Email',
      'bio': 'Bio',
      'save_changes': 'Save Changes',
      'logout_success': 'Logged out successfully',

      // Settings
      'change_password': 'Change Password',
      'language': 'Language',
      'select_language': 'Select Language',

      // Help & Support
      'faqs': 'FAQs',
      'contact_us': 'Contact Us',
      'get_in_touch': 'Get in touch with our team',
      'terms_conditions': 'Terms & Conditions',
      'read_policies': 'Read our policies',
      'privacy_policy': 'Privacy Policy',
      'data_safe': 'Your data is safe',

      // Courses
      'my_courses': 'My Courses',
      'no_enrolled_courses': 'No Enrolled Courses Yet',
      'go_to_home': 'Go to Home',
      'start_learning': 'Start Learning',
      'enrolled': 'ENROLLED',
      'progress': 'Progress',

      // Tests & Quizzes
      'completed': 'Completed',
      'start_test': 'Start Test',
      'start_quiz': 'Start Quiz',
      'questions': 'Questions',
      'score': 'Score',
      'time': 'Time',

      // Certificates
      'my_certificates': 'My Certificates',
      'no_certificates_yet': 'No Certificates Yet',
      'view': 'View',
      'download': 'Download',
      'share': 'Share',
      'downloaded': 'Downloaded',

      // ============ Assignments Screen ============
      'assignments': 'Assignments',
      'my_assignments': 'My Assignments',
      'no_assignments_available': 'No assignments available',
      'pending': 'PENDING',
      'submit': 'Submit',
      'submitted': 'SUBMITTED',
      'details': 'Details',

      // Contact Us
      'contact_options': 'Contact Options',
      'contact_help_text':
          "We're here to help you succeed. Reach out to us for any questions or support you need.",
      'phone_call': 'Phone Call',
      'whatsapp': 'WhatsApp',
      'office_address': 'Office Address',
      'business_hours': 'Business Hours',
      'our_support_team': 'Our Support Team',
      'response_time': 'Response Time',
      'call_assistance': 'Call us for immediate assistance',
      'message_whatsapp': 'Message us on WhatsApp',
      'send_inquiries': 'Send us detailed inquiries',

      // Study Material Items
      'admit_card': 'Admit Card',
      'download_admit_card': 'Download your admit card',
      'id_card': 'ID Card',
      'download_id_card': 'Download your ID card',
      'marksheet': 'Marksheet',
      'view_download_marksheet': 'View and download marksheet',
      'certificate_results': 'Certificate/Results',
      'view_download_certificates': 'View and download certificates',

      // Common
      'all': 'All',
      'mathematics': 'Mathematics',
      'science': 'Science',
      'english': 'English',
      'history': 'History',
      'easy': 'Easy',
      'medium': 'Medium',
      'hard': 'Hard',
      'cancel': 'Cancel',
      'ok': 'OK',
      'error': 'Error',
      'success': 'Success',
      'loading': 'Loading...',
    },
    'hi_IN': {
      // Navigation & Bottom Nav
      'home': 'होम',
      'courses': 'कोर्स',
      'tests': 'टेस्ट',
      'quizzes': 'क्विज़',
      'profile': 'प्रोफाइल',

      // Home Screen
      'welcome_back': 'वापस स्वागत है',
      'nice_experience': 'आज का दिन शानदार हो',
      'explore_courses': 'कोर्स एक्सप्लोर करें',
      'free_premium_courses': 'आपके लिए मुफ्त और प्रीमियम कोर्स',
      'upcoming_live_classes': 'आने वाली ऑनलाइन लाइव क्लासेस',
      'join_interactive_sessions': 'इंटरैक्टिव सेशन में जुड़ें',

      // Today's Overview Section
      'todays_overview': 'आज का विवरण',
      'classes_today': 'आज की\nक्लासेस',
      'pending_tasks': 'बाकी\nकार्य',
      'progress_rate': 'प्रगति\nदर',

      // ============ Ask Doubt Section ============
      'ask_doubt': 'शंका पूछें',
      'have_doubt': 'कोई शंका है?',
      'ask_instantly': 'तुरंत पूछें और मदद पाएं',

      // ============ Quick Access Section ============
      'quick_access': 'त्वरित पहुंच',
      'test': 'टेस्ट',
      'quiz': 'क्विज़',

      // ============ Custom Drawer ============
      'course_test_quizzes': 'कोर्स और टेस्ट और क्विज़',
      'study_material': 'अध्ययन सामग्री',
      'academic_documents': 'शैक्षिक दस्तावेज़',
      'settings': 'सेटिंग्स',

      // Study Material Items
      'courses_tests_quizzes': 'कोर्स, टेस्ट और क्विज़',
      'access_all_learning': 'सभी सीखने के संसाधन एक्सेस करें',
      'view_submit_assignments': 'अपने असाइनमेंट देखें और जमा करें',
      'all_live_classes': 'सभी लाइव क्लासेस',
      'join_live_sessions': 'इंटरैक्टिव लाइव सेशन में जुड़ें',
      'logout': 'लॉगआउट',
      'logout_message': 'क्या आप लॉगआउट करना चाहते हैं?',
      'cancel': 'रद्द करें',

      // Profile Screen
      'personal_details': 'व्यक्तिगत विवरण',
      'account_settings': 'खाता सेटिंग्स',
      'help_support': 'सहायता और समर्थन',
      'phone': 'फोन',
      'email': 'ईमेल',
      'bio': 'बायो',
      'save_changes': 'परिवर्तन सेव करें',
      'logout_success': 'सफलतापूर्वक लॉगआउट हो गया',

      // Settings
      'change_password': 'पासवर्ड बदलें',
      'language': 'भाषा',
      'select_language': 'भाषा चुनें',

      // Help & Support
      'faqs': 'सामान्य प्रश्न',
      'contact_us': 'संपर्क करें',
      'get_in_touch': 'हमारी टीम से संपर्क करें',
      'terms_conditions': 'नियम व शर्तें',
      'read_policies': 'हमारी नीतियां पढ़ें',
      'privacy_policy': 'गोपनीयता नीति',
      'data_safe': 'आपका डेटा सुरक्षित है',

      // Courses
      'my_courses': 'मेरे कोर्स',
      'no_enrolled_courses': 'अभी तक कोई कोर्स नहीं',
      'go_to_home': 'होम पर जाएं',
      'start_learning': 'सीखना शुरू करें',
      'enrolled': 'नामांकित',
      'progress': 'प्रगति',

      // Tests & Quizzes
      'completed': 'पूर्ण',
      'start_test': 'टेस्ट शुरू करें',
      'start_quiz': 'क्विज़ शुरू करें',
      'questions': 'प्रश्न',
      'score': 'स्कोर',
      'time': 'समय',

      // Certificates
      'my_certificates': 'मेरे प्रमाणपत्र',
      'no_certificates_yet': 'अभी तक कोई प्रमाणपत्र नहीं',
      'view': 'देखें',
      'download': 'डाउनलोड',
      'share': 'शेयर',
      'downloaded': 'डाउनलोड हो गया',

      // ============ Assignments Screen ============
      'assignments': 'असाइनमेंट',
      'my_assignments': 'मेरे असाइनमेंट',
      'no_assignments_available': 'कोई असाइनमेंट उपलब्ध नहीं',
      'pending': 'लंबित',
      'submit': 'जमा करें',
      'submitted': 'जमा किया',
      'details': 'विवरण',

      // Contact Us
      'contact_options': 'संपर्क विकल्प',
      'contact_help_text':
          'हम आपकी सफलता में मदद के लिए यहां हैं। किसी भी प्रश्न या सहायता के लिए हमसे संपर्क करें।',
      'phone_call': 'फोन कॉल',
      'whatsapp': 'व्हाट्सऐप',
      'office_address': 'कार्यालय का पता',
      'business_hours': 'व्यावसायिक घंटे',
      'our_support_team': 'हमारी सहायता टीम',
      'response_time': 'जवाब का समय',
      'call_assistance': 'तुरंत सहायता के लिए हमें कॉल करें',
      'message_whatsapp': 'व्हाट्सऐप पर संदेश भेजें',
      'send_inquiries': 'विस्तृत पूछताछ भेजें',

      // Study Material Items
      'admit_card': 'प्रवेश पत्र',
      'download_admit_card': 'अपना प्रवेश पत्र डाउनलोड करें',
      'id_card': 'आईडी कार्ड',
      'download_id_card': 'अपना आईडी कार्ड डाउनलोड करें',
      'marksheet': 'अंकतालिका',
      'view_download_marksheet': 'अंकतालिका देखें और डाउनलोड करें',
      'certificate_results': 'प्रमाणपत्र/परिणाम',
      'view_download_certificates': 'प्रमाणपत्र देखें और डाउनलोड करें',

      // Common
      'all': 'सभी',
      'mathematics': 'गणित',
      'science': 'विज्ञान',
      'english': 'अंग्रेजी',
      'history': 'इतिहास',
      'easy': 'आसान',
      'medium': 'मध्यम',
      'hard': 'कठिन',
      'cancel': 'रद्द करें',
      'ok': 'ठीक है',
      'error': 'त्रुटि',
      'success': 'सफलता',
      'loading': 'लोड हो रहा है...',
    },
  };
}
