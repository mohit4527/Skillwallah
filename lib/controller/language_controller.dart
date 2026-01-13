// lib/controller/language_controller.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LanguageController extends GetxController {
  static const String _languageKey = 'selected_language';

  // Available languages
  final List<LanguageModel> languages = [
    LanguageModel(
      languageName: 'English',
      countryFlag: '🇺🇸',
      languageCode: 'en',
      countryCode: 'US',
    ),
    LanguageModel(
      languageName: 'हिंदी',
      countryFlag: '🇮🇳',
      languageCode: 'hi',
      countryCode: 'IN',
    ),
  ];

  // Current selected language
  Rx<LanguageModel> selectedLanguage = LanguageModel(
    languageName: 'English',
    countryFlag: '🇺🇸',
    languageCode: 'en',
    countryCode: 'US',
  ).obs;

  @override
  void onInit() {
    super.onInit();
    loadSavedLanguage();
  }

  // Load saved language from SharedPreferences
  void loadSavedLanguage() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? savedLanguageCode = prefs.getString(_languageKey);

    if (savedLanguageCode != null) {
      LanguageModel? language = languages.firstWhereOrNull(
            (lang) => lang.languageCode == savedLanguageCode,
      );
      if (language != null) {
        selectedLanguage.value = language;
        Get.updateLocale(Locale(language.languageCode, language.countryCode));
      }
    }
  }

  // Change language
  void changeLanguage(LanguageModel language) async {
    selectedLanguage.value = language;
    Get.updateLocale(Locale(language.languageCode, language.countryCode));

    // Save to SharedPreferences
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString(_languageKey, language.languageCode);

    Get.snackbar(
      'success'.tr,
      'Language changed to ${language.languageName}',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.green,
      colorText: Colors.white,
    );
  }
}

class LanguageModel {
  final String languageName;
  final String countryFlag;
  final String languageCode;
  final String countryCode;

  LanguageModel({
    required this.languageName,
    required this.countryFlag,
    required this.languageCode,
    required this.countryCode,
  });
}
