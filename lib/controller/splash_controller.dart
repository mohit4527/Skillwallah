// ========== CONTROLLER ==========
import 'dart:async';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../screens/auth/navigation_screen.dart';
import '../screens/auth/onboarding_screen.dart';

class SplashOnboardingController extends GetxController {
  // Observable variables
  var showOnboarding = false.obs;
  var currentPage = 0.obs;

  @override
  void onInit() {
    super.onInit();
    _checkLoginStatus();
  }

  // Check if user is already logged in
  Future<void> _checkLoginStatus() async {
    await Future.delayed(const Duration(seconds: 2));

    final prefs = await SharedPreferences.getInstance();
    final isLoggedIn = prefs.getBool('is_logged_in') ?? false;

    if (isLoggedIn) {
      // Already logged in, go to home
      Get.off(() => MainScreen());
    } else {
      // Not logged in, show onboarding
      showOnboarding.value = true;
    }
  }

  // Page change karne par
  void onPageChanged(int index) {
    currentPage.value = index;
  }

  // Next page par jaane ke liye
  void goToNextPage() {
    if (currentPage.value < 3) {
      currentPage.value++;
    }
  }

  // Skip ya Get Started press karne par
  void navigateToNext() {
    Get.off(() => OnboardFinalScreen()); // ya jahan bhi jaana ho
  }
}
