// controller/home_controller.dart
import 'dart:async';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../const/app_color.dart';
import '../model/course_model.dart';
import '../model/liveclass_model.dart';

class HomeController extends GetxController {
  var currentSlide = 0.obs;
  var selectedIndex = 0.obs;

  // ✅ PageController for slider control
  late PageController pageController;

  // ✅ Timer for auto scroll
  Timer? _autoScrollTimer;

  // Slider images
  final List<Map<String, String>> sliderData = [
    {
      'image': 'https://images.unsplash.com/photo-1501504905252-473c47e087f8?w=800',
      'title': 'Master New Skills Today',
      'subtitle': 'Learn from industry experts',
    },
    {
      'image': 'https://images.unsplash.com/photo-1523240795612-9a054b0db644?w=800',
      'title': 'Live Classes Every Day',
      'subtitle': 'Interactive learning sessions',
    },
    {
      'image': 'https://images.unsplash.com/photo-1503676260728-1c00da094a0b?w=800',
      'title': 'Get Certified Online',
      'subtitle': 'Boost your career prospects',
    },
  ];

  // All Available Courses (Free + Premium)
  final RxList<Course> allCourses = <Course>[
    // Free Courses
    Course('Introduction to Programming', 'John Doe', 4.8, '0%', AppColors.categoryTech,
        isPaid: false, isEnrolled: false),
    Course('Digital Marketing Pro', 'Alex Johnson', 4.6, '0%', AppColors.categoryBusiness,
        isPaid: true, price: 999, isEnrolled: false),
    Course('Basic Graphic Design', 'Mike Design', 4.5, '0%', AppColors.categoryDesign,
        isPaid: false, isEnrolled: false),
    Course('Data Science Bootcamp', 'David Chen', 4.8, '0%', AppColors.categoryTech,
        isPaid: true, price: 1999, isEnrolled: false),
  ].obs;

  // Upcoming Live Classes
  // final List<LiveClass> upcomingClasses = [
  //   LiveClass('Machine Learning', 'Kitani Minare', 'Today, 5:00 PM', AppColors.categoryTech, true),
  //   LiveClass('Website Design', 'Kitani Minare', 'Tomorrow, 3:00 PM', AppColors.primaryOrange, false),
  // ];

  @override
  void onInit() {
    super.onInit();
    // ✅ Initialize PageController
    pageController = PageController(initialPage: 0);
    // ✅ Start auto scroll
    _startAutoScroll();
  }

  @override
  void onClose() {
    // ✅ Cancel timer and dispose controller
    _autoScrollTimer?.cancel();
    pageController.dispose();
    super.onClose();
  }

  // ✅ Auto scroll function - har 3 seconds me
  void _startAutoScroll() {
    _autoScrollTimer = Timer.periodic(Duration(seconds: 3), (timer) {
      if (currentSlide.value < sliderData.length - 1) {
        currentSlide.value++;
      } else {
        currentSlide.value = 0; // Reset to first slide
      }

      // Animate to next page
      pageController.animateToPage(
        currentSlide.value,
        duration: Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    });
  }

  // Get enrolled courses only
  List<Course> get enrolledCourses => allCourses.where((c) => c.isEnrolled).toList();

  // Enroll in course (Free or after payment)
  void enrollInCourse(Course course) {
    final index = allCourses.indexWhere((c) => c.id == course.id);
    if (index != -1) {
      allCourses[index].enroll();
      allCourses.refresh();
      Get.snackbar(
        'Success',
        'Enrolled in ${course.title}!',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppColors.success,
        colorText: AppColors.textWhite,
        duration: Duration(seconds: 2),
      );
    }
  }

  void changeSlide(int index) => currentSlide.value = index;
  void changeTab(int index) => selectedIndex.value = index;

  void exitApp() {
    Get.back(); // Close dialog
    if (Platform.isAndroid) {
      exit(0);
    } else if (Platform.isIOS) {
      exit(0);
    }
  }

  String get currentScreenName {
    switch (selectedIndex.value) {
      case 0:
        return 'Home';
      case 1:
        return 'Courses';
      case 2:
        return 'Test';
      case 3:
        return 'Quiz';
      case 4:
        return 'Profile';
      default:
        return 'Home';
    }
  }
}
