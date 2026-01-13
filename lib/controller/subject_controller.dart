// controllers/subject_controller.dart
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../const/app_color.dart';
import '../model/subject_model.dart';

class SubjectController extends GetxController {
  var isLoading = false.obs;
  var subjects = <SubjectItem>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadSubjects();
  }

  Future<void> loadSubjects() async {
    try {
      print(
        '\n🟢 ==================== SUBJECTS API START ====================',
      );
      print('🟢 Loading subjects...');
      isLoading(true);

      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('access_token') ?? '';

      print('🟢 Token exists: ${token.isNotEmpty}');
      if (token.isNotEmpty) {
        print('🟢 Token: ${token.substring(0, 20)}...');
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
        '🟢 Making API call to: https://skill.sauvisha.com/api/branch-subjects/subjects',
      );
      final response = await http.get(
        Uri.parse('https://skill.sauvisha.com/api/branch-subjects/subjects'),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
      );

      print('🟢 Response Status Code: ${response.statusCode}');
      print(
        '🟢 Response Body: ${response.body.substring(0, response.body.length > 500 ? 500 : response.body.length)}...',
      );

      if (response.statusCode == 200) {
        final List<dynamic> subjectsData = jsonDecode(response.body);
        subjects.value =
            subjectsData.map((item) => SubjectItem.fromJson(item)).toList();

        print(
          '✅ ==================== SUBJECTS LOADED SUCCESSFULLY ====================',
        );
        print('✅ Total Subjects: ${subjects.length}');
        if (subjects.isNotEmpty) {
          print(
            '✅ First Subject: ${subjects[0].subjectName} (${subjects[0].subjectCode})',
          );
          print('✅ Course: ${subjects[0].courseName ?? "N/A"}');
          print('✅ Semester: ${subjects[0].semester ?? "N/A"}');
        }
        print(
          '✅ ========================================================================\n',
        );

        Get.snackbar(
          '✅ Success',
          'Loaded ${subjects.length} subjects',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: AppColors.success,
          colorText: Colors.white,
          duration: Duration(seconds: 2),
        );
      } else {
        print(
          '❌ ERROR: Failed to load subjects - Status Code: ${response.statusCode}',
        );
        print('❌ Response: ${response.body}');
        Get.snackbar(
          'Error',
          'Failed to load subjects (${response.statusCode})',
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
      print('🟢 Loading state: ${isLoading.value}');
    }
  }

  Future<void> refreshSubjects() async {
    await loadSubjects();
  }
}
