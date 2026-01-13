// ========== LOGIN CONTROLLER ==========
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../const/app_color.dart';
import '../model/login_model.dart';
import '../screens/auth/navigation_screen.dart';

class LoginController extends GetxController {
  // Observable variables
  var email = ''.obs;
  var password = ''.obs;
  var isPasswordVisible = false.obs;
  var emailError = Rx<String?>(null);
  var passwordError = Rx<String?>(null);
  var isLoading = false.obs;

  void updateEmail(String value) {
    email.value = value;
    emailError.value = null;
  }

  void updatePassword(String value) {
    password.value = value;
    passwordError.value = null;
  }

  void togglePasswordVisibility() {
    isPasswordVisible.value = !isPasswordVisible.value;
  }

  bool validateForm() {
    emailError.value = null;
    passwordError.value = null;

    if (email.value.trim().isEmpty) {
      emailError.value = 'Email is required';
    } else if (!GetUtils.isEmail(email.value)) {
      emailError.value = 'Enter a valid email';
    }

    if (password.value.isEmpty) {
      passwordError.value = 'Password is required';
    } else if (password.value.length < 6) {
      passwordError.value = 'Password must be at least 6 characters';
    }

    return emailError.value == null && passwordError.value == null;
  }

  Future<void> login() async {
    if (!validateForm()) return;

    isLoading.value = true;

    try {
      final response = await http.post(
        Uri.parse('https://skill.sauvisha.com/login/student'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'email': email.value.trim(),
          'password': password.value,
        }),
      );

      if (response.statusCode == 200) {
        final loginResponse = LoginResponse.fromJson(jsonDecode(response.body));

        // Print tokens in terminal
        print('==================== LOGIN SUCCESS ====================');
        print('Access Token: ${loginResponse.accessToken}');
        print('Refresh Token: ${loginResponse.refreshToken}');
        print('User Name: ${loginResponse.user.name}');
        print('User Email: ${loginResponse.user.email}');
        print('========================================================');

        // Save tokens and user data
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('access_token', loginResponse.accessToken);
        await prefs.setString('refresh_token', loginResponse.refreshToken);
        await prefs.setString(
          'user_data',
          jsonEncode(loginResponse.user.toJson()),
        );
        await prefs.setBool('is_logged_in', true);

        Get.snackbar(
          'Success',
          loginResponse.message,
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: AppColors.success,
          colorText: Colors.white,
        );

        // Navigate to home
        Get.offAll(() => MainScreen());
      } else {
        final error = jsonDecode(response.body);
        Get.snackbar(
          'Login Failed',
          error['message'] ?? 'Invalid credentials',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: AppColors.error,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      Get.snackbar(
        'Error',
        'Something went wrong. Please try again.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppColors.error,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }
}
