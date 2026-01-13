import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../const/app_color.dart';
import '../model/profile_model.dart';

class ProfileController extends GetxController {
  var isEditMode = false.obs;
  var isLoading = true.obs;
  var profileData = Rx<ProfileData?>(null);

  @override
  void onInit() {
    super.onInit();
    fetchProfile();
  }

  Future<void> fetchProfile() async {
    isLoading.value = true;

    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('access_token') ?? '';

      if (token.isEmpty) {
        Get.snackbar(
          'Error',
          'Please login first',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: AppColors.error,
          colorText: Colors.white,
        );
        return;
      }

      final response = await http.get(
        Uri.parse('https://skill.sauvisha.com/api/branch-students/profile'),
        headers: {'Authorization': 'Bearer $token'},
      );

      if (response.statusCode == 200) {
        final profileResponse = ProfileResponse.fromJson(
          jsonDecode(response.body),
        );
        profileData.value = profileResponse.data;

        print('==================== PROFILE LOADED ====================');
        print('Name: ${profileResponse.data.name}');
        print('Email: ${profileResponse.data.email}');
        print('Branch: ${profileResponse.data.branch}');
        print('========================================================');
      } else {
        Get.snackbar(
          'Error',
          'Failed to load profile',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: AppColors.error,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      Get.snackbar(
        'Error',
        'Something went wrong: $e',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppColors.error,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }

  void toggleEditMode() => isEditMode.value = !isEditMode.value;

  void saveProfile() {
    isEditMode.value = false;
    // API call to save profile data
  }
}
