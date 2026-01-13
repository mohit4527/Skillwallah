// controllers/test_controller.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TestController extends GetxController {
  var isLoading = false.obs;
  var availableTests = <TestModel>[].obs;
  var selectedCategory = 'All'.obs;
  var categories = ['All', 'Mathematics', 'Science', 'English', 'History'].obs;

  @override
  void onInit() {
    super.onInit();
    loadTests();
  }

  Future<void> loadTests() async {
    try {
      isLoading(true);

      // API call will go here
      await Future.delayed(Duration(seconds: 1)); // Mock delay

      availableTests.value = [
        TestModel(
          id: '1',
          title: 'Class 10 Mathematics Test',
          description: 'Algebra, Geometry, Trigonometry',
          duration: '90 mins',
          questions: 50,
          difficulty: 'Hard',
          subject: 'Mathematics',
        ),
        TestModel(
          id: '2',
          title: 'Physics Motion Test',
          description: 'Laws of Motion, Force, Friction',
          duration: '60 mins',
          questions: 30,
          difficulty: 'Medium',
          subject: 'Science',
        ),
        TestModel(
          id: '3',
          title: 'English Grammar Test',
          description: 'Tenses, Articles, Prepositions',
          duration: '45 mins',
          questions: 25,
          difficulty: 'Easy',
          subject: 'English',
        ),
        TestModel(
          id: '4',
          title: 'History Ancient India',
          description: 'Mauryan Empire, Gupta Period',
          duration: '75 mins',
          questions: 40,
          difficulty: 'Medium',
          subject: 'History',
        ),
      ];
    } catch (e) {
      Get.snackbar('Error', 'Failed to load tests');
    } finally {
      isLoading(false);
    }
  }

  void selectCategory(String category) {
    selectedCategory.value = category;
  }

  List<TestModel> get filteredTests {
    if (selectedCategory.value == 'All') {
      return availableTests;
    }
    return availableTests.where((test) => test.subject == selectedCategory.value).toList();
  }

  void startTest(TestModel test) {
    Get.dialog(
      AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        title: Text('Start ${test.title}'),
        content: Text('${test.questions} Questions • ${test.duration}\nAre you ready to begin?'),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Get.back();
              Get.snackbar('Test Started', 'Good luck with your test!');
              // Navigate to test taking screen
            },
            child: Text('Start Test'),
          ),
        ],
      ),
    );
  }
}

class TestModel {
  final String id;
  final String title;
  final String description;
  final String duration;
  final int questions;
  final String difficulty;
  final String subject;

  TestModel({
    required this.id,
    required this.title,
    required this.description,
    required this.duration,
    required this.questions,
    required this.difficulty,
    required this.subject,
  });

  factory TestModel.fromJson(Map<String, dynamic> json) {
    return TestModel(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      duration: json['duration'] ?? '',
      questions: json['questions'] ?? 0,
      difficulty: json['difficulty'] ?? 'Medium',
      subject: json['subject'] ?? '',
    );
  }
}
