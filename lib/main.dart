import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:skillwallah/screens/auth/splash_screen.dart';
import 'const/app_color.dart';
import 'const/app_language.dart';
import 'controller/language_controller.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(  // MaterialApp ki jagah GetMaterialApp
      title: 'SkillWallah EdTech',
      translations: AppTranslations(),
      locale: Locale('en', 'US'), // Default locale
      fallbackLocale: Locale('en', 'US'), // Fallback locale

      // Language controller initialize kariye
      initialBinding: BindingsBuilder(() {
        Get.put(LanguageController());
      }),
      home: SplashOnboardingScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}