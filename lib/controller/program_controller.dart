// ========== PROGRAMS CONTROLLER ==========
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../const/app_color.dart';
import '../model/program_model.dart';

class ProgramController extends GetxController {
  var isLoading = false.obs;
  var programs = <ProgramItem>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadPrograms();
  }

  Future<void> loadPrograms() async {
    try {
      isLoading(true);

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
        Uri.parse('https://skill.sauvisha.com/api/branch-programs/programs'),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        final List<dynamic> programsData = jsonDecode(response.body);
        programs.value =
            programsData.map((item) => ProgramItem.fromJson(item)).toList();

        print('==================== PROGRAMS LOADED ====================');
        print('Total Programs: ${programs.length}');
        print('========================================================');
      } else {
        Get.snackbar(
          'Error',
          'Failed to load programs',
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
      isLoading(false);
    }
  }

  Future<void> refreshPrograms() async {
    await loadPrograms();
  }
}
