// controllers/dashboard_controller.dart
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../const/app_color.dart';
import '../model/dashboard_model.dart';

class DashboardController extends GetxController {
  var isLoading = false.obs;
  var dashboardData = Rx<DashboardResponse?>(null);

  @override
  void onInit() {
    super.onInit();
    loadDashboard();
  }

  Future<void> loadDashboard() async {
    try {
      print(
        '\n🏠 ==================== DASHBOARD API START ====================',
      );
      print('🏠 Loading dashboard...');
      isLoading(true);

      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('access_token') ?? '';

      print('🏠 Token exists: ${token.isNotEmpty}');
      if (token.isNotEmpty) {
        print('🏠 Token: ${token.substring(0, 20)}...');
      }

      if (token.isEmpty) {
        print('❌ ERROR: No token found!');
        Get.snackbar(
          'Error',
          'Please login first',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: AppColors.error,
          colorText: Colors.white,
        );
        return;
      }

      print(
        '🏠 Making API call to: https://skill.sauvisha.com/api/branch-students/dashboard',
      );
      final response = await http.get(
        Uri.parse('https://skill.sauvisha.com/api/branch-students/dashboard'),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
      );

      print('🏠 Response Status Code: ${response.statusCode}');
      print(
        '🏠 Response Body: ${response.body.substring(0, response.body.length > 800 ? 800 : response.body.length)}...',
      );

      if (response.statusCode == 200) {
        final dashboardResponse = DashboardResponse.fromJson(
          jsonDecode(response.body),
        );
        dashboardData.value = dashboardResponse;

        print(
          '✅ ==================== DASHBOARD LOADED SUCCESSFULLY ====================',
        );
        print('✅ Student: ${dashboardResponse.student.name}');
        print('✅ Email: ${dashboardResponse.student.email}');
        print(
          '✅ Course: ${dashboardResponse.student.course} (${dashboardResponse.student.batch})',
        );
        print('✅ Branch: ${dashboardResponse.student.branch}');
        print('✅ Status: ${dashboardResponse.student.status}');
        print('✅ Total Tests: ${dashboardResponse.statistics.totalTests}');
        print(
          '✅ Progress: ${dashboardResponse.statistics.progressPercentage}%',
        );
        print('✅ Due Amount: ₹${dashboardResponse.statistics.dueAmount}');
        print(
          '✅ ========================================================================\n',
        );

        Get.snackbar(
          '✅ Welcome',
          'Hello ${dashboardResponse.student.name}!',
          snackPosition: SnackPosition.TOP,
          backgroundColor: AppColors.success,
          colorText: Colors.white,
          duration: Duration(seconds: 2),
        );
      } else {
        print(
          '❌ ERROR: Failed to load dashboard - Status Code: ${response.statusCode}',
        );
        print('❌ Response: ${response.body}');
        Get.snackbar(
          'Error',
          'Failed to load dashboard (${response.statusCode})',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: AppColors.error,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      print('❌ ==================== EXCEPTION ====================');
      print('❌ Error: $e');
      print('❌ ====================================================\n');
      Get.snackbar(
        'Error',
        'Something went wrong: $e',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppColors.error,
        colorText: Colors.white,
      );
    } finally {
      isLoading(false);
      print('🏠 Loading state: ${isLoading.value}');
    }
  }

  Future<void> refreshDashboard() async {
    await loadDashboard();
  }
}
