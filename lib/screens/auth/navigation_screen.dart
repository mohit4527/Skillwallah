// navigation_screen.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controller/course_controller.dart';
import '../../controller/home_controller.dart';
import '../drawer/programs_screen.dart';
import '../deshboard/test_page.dart';
import '../profile/profile_page.dart';
import '../home/widget/course_screen.dart';
import '../home/home_screen.dart';
import '../home/widget/bottom_nav.dart';

class MainScreen extends StatelessWidget {
  final HomeController controller = Get.put(HomeController());
  final CourseController courseController = Get.put(CourseController());

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false, // Prevent default back behavior
      onPopInvoked: (didPop) {
        if (!didPop) {
          _handleBackButton();
        }
      },
      child: Scaffold(
        body: Obx(() => _getSelectedScreen()),
        bottomNavigationBar: CustomBottomNav(),
      ),
    );
  }

  void _handleBackButton() {
    if (controller.selectedIndex.value == 0) {
      // Home screen par hai - app se exit karna hai
      Get.dialog(
        AlertDialog(
          title: Text(
            'Exit App',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
          ),
          content: Text('Are you sure?', style: TextStyle(fontSize: 20)),
          actions: [
            TextButton(
              onPressed: () => Get.back(),
              child: Text('No', style: TextStyle(fontSize: 20)),
            ),
            TextButton(
              onPressed: () => Get.find<HomeController>().exitApp(),
              child: Text('Yes', style: TextStyle(fontSize: 20)),
            ),
          ],
        ),
      );
    } else {
      // Kisi aur screen par hai - home screen par wapas jaana hai
      controller.changeTab(0);
    }
  }

  Widget _getSelectedScreen() {
    switch (controller.selectedIndex.value) {
      case 0:
        return HomeScreen();
      case 1:
        return CoursesScreen();
      case 2:
        return TestScreen();
      case 3:
        return ProgramsScreen();
      case 4:
        return ProfileScreen();
      default:
        return HomeScreen();
    }
  }
}
