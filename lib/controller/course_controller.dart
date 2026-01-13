// controllers/course_controller.dart
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../const/app_color.dart';
import '../model/courses_api_model.dart';

class CourseController extends GetxController {
  var isLoading = false.obs;
  var courses = <CourseItem>[].obs;
  var branchInfo = Rx<BranchInfo?>(null);

  @override
  void onInit() {
    super.onInit();
    loadCourses();
  }

  Future<void> loadCourses() async {
    try {
      print('\n🔵 ==================== COURSES API START ====================');
      print('🔵 Loading courses...');
      isLoading(true);

      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('access_token') ?? '';

      print('🔵 Token exists: ${token.isNotEmpty}');
      if (token.isNotEmpty) {
        print('🔵 Token: ${token.substring(0, 20)}...');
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
        '🔵 Making API call to: https://skill.sauvisha.com/api/branch-students/courses',
      );
      final response = await http.get(
        Uri.parse('https://skill.sauvisha.com/api/branch-students/courses'),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
      );

      print('🔵 Response Status Code: ${response.statusCode}');
      print(
        '🔵 Response Body: ${response.body.substring(0, response.body.length > 500 ? 500 : response.body.length)}...',
      );

      if (response.statusCode == 200) {
        final coursesResponse = CoursesResponse.fromJson(
          jsonDecode(response.body),
        );
        courses.value = coursesResponse.courses;
        branchInfo.value = coursesResponse.branchInfo;

        print(
          '✅ ==================== COURSES LOADED SUCCESSFULLY ====================',
        );
        print('✅ Total Courses: ${coursesResponse.total}');
        print('✅ Courses List: ${courses.length} items');
        print('✅ Branch Code: ${coursesResponse.branchInfo.branchCode}');
        print('✅ Franchise Code: ${coursesResponse.branchInfo.franchiseCode}');
        if (courses.isNotEmpty) {
          print(
            '✅ First Course: ${courses[0].courseName} (${courses[0].courseCode})',
          );
        }
        print(
          '✅ ========================================================================\n',
        );

        Get.snackbar(
          '✅ Success',
          'Loaded ${coursesResponse.total} courses',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: AppColors.success,
          colorText: Colors.white,
          duration: Duration(seconds: 2),
        );
      } else {
        print(
          '❌ ERROR: Failed to load courses - Status Code: ${response.statusCode}',
        );
        print('❌ Response: ${response.body}');
        Get.snackbar(
          'Error',
          'Failed to load courses (${response.statusCode})',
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
      print('🔵 Loading state: ${isLoading.value}');
    }
  }

  Future<void> refreshCourses() async {
    await loadCourses();
  }
}
