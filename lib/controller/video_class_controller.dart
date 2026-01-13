// controllers/video_class_controller.dart
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../const/app_color.dart';
import '../model/study_material_model.dart';

class VideoClassController extends GetxController {
  var isLoading = false.obs;
  var studyMaterials = <StudyMaterialItem>[].obs;
  var branchInfo = Rx<BranchInfoMaterial?>(null);

  @override
  void onInit() {
    super.onInit();
    loadStudyMaterials();
  }

  Future<void> loadStudyMaterials() async {
    try {
      print(
        '\n🎥 ==================== VIDEO CLASSES API START ====================',
      );
      print('🎥 Loading video classes...');
      isLoading(true);

      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('access_token') ?? '';

      print('🎥 Token exists: ${token.isNotEmpty}');
      if (token.isNotEmpty) {
        print('🎥 Token: ${token.substring(0, 20)}...');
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
        '🎥 Making API call to: https://skill.sauvisha.com/api/branch-students/study-materials',
      );
      final response = await http.get(
        Uri.parse(
          'https://skill.sauvisha.com/api/branch-students/study-materials',
        ),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
      );

      print('🎥 Response Status Code: ${response.statusCode}');
      print('🎥 Response Body: ${response.body}');

      if (response.statusCode == 200) {
        final studyMaterialsResponse = StudyMaterialsResponse.fromJson(
          jsonDecode(response.body),
        );
        studyMaterials.value = studyMaterialsResponse.studyMaterials;
        branchInfo.value = studyMaterialsResponse.branchInfo;

        print(
          '✅ ==================== VIDEO CLASSES LOADED SUCCESSFULLY ====================',
        );
        print('✅ Total Videos: ${studyMaterialsResponse.total}');
        print('✅ Videos List: ${studyMaterials.length} items');
        print('✅ Branch Code: ${studyMaterialsResponse.branchInfo.branchCode}');
        print(
          '✅ Franchise Code: ${studyMaterialsResponse.branchInfo.franchiseCode}',
        );
        if (studyMaterials.isNotEmpty) {
          print('✅ First Video: ${studyMaterials[0].title}');
        }
        print(
          '✅ ========================================================================\n',
        );

        if (studyMaterials.isEmpty) {
          Get.snackbar(
            'Info',
            'No videos available',
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: AppColors.warning,
            colorText: Colors.white,
            duration: Duration(seconds: 2),
          );
        } else {
          Get.snackbar(
            '✅ Success',
            'Loaded ${studyMaterialsResponse.total} videos',
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: AppColors.success,
            colorText: Colors.white,
            duration: Duration(seconds: 2),
          );
        }
      } else {
        print(
          '❌ ERROR: Failed to load videos - Status Code: ${response.statusCode}',
        );
        print('❌ Response: ${response.body}');
        Get.snackbar(
          'Error',
          'Failed to load videos (${response.statusCode})',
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
      print('🎥 Loading state: ${isLoading.value}');
    }
  }

  Future<void> refreshStudyMaterials() async {
    await loadStudyMaterials();
  }
}
