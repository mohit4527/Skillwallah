// controllers/progress_controller.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProgressController extends GetxController with GetSingleTickerProviderStateMixin {
  late TabController tabController;
  var isLoading = false.obs;
  var selectedIndex = 0.obs;

  // All data
  var completedCourses = <CompletedCourse>[].obs;
  var completedTests = <CompletedTest>[].obs;
  var completedQuizzes = <CompletedQuiz>[].obs;

  @override
  void onInit() {
    super.onInit();
    tabController = TabController(length: 3, vsync: this);
    tabController.addListener(() {
      selectedIndex.value = tabController.index;
    });
    loadAllProgress();
  }

  @override
  void onClose() {
    tabController.dispose();
    super.onClose();
  }

  Future<void> loadAllProgress() async {
    try {
      isLoading(true);
      await Future.delayed(Duration(seconds: 1)); // Mock API delay

      // Load Completed Courses
      completedCourses.value = [
        CompletedCourse(
          id: '1',
          title: 'Flutter Development',
          instructor: 'John Doe',
          progress: 100,
          completedDate: DateTime.now().subtract(Duration(days: 5)),
          duration: '8 hours',
          certificate: true,
          rating: 4.8,
        ),
        CompletedCourse(
          id: '3',
          title: 'Digital Marketing',
          instructor: 'Mike Johnson',
          progress: 100,
          completedDate: DateTime.now().subtract(Duration(days: 20)),
          duration: '10 hours',
          certificate: true,
          rating: 4.9,
        ),
      ];

      // Load Completed Tests
      completedTests.value = [
        CompletedTest(
          id: '1',
          title: 'Mathematics Final Test',
          subject: 'Mathematics',
          score: 85,
          grade: 'A',
          totalQuestions: 50,
          correctAnswers: 42,
          completedDate: DateTime.now().subtract(Duration(days: 2)),
          timeTaken: '45 mins',
        ),
        CompletedTest(
          id: '2',
          title: 'Physics Motion Test',
          subject: 'Physics',
          score: 76,
          grade: 'B+',
          totalQuestions: 30,
          correctAnswers: 23,
          completedDate: DateTime.now().subtract(Duration(days: 8)),
          timeTaken: '60 mins',
        ),
      ];

      // Load Completed Quizzes
      completedQuizzes.value = [
        CompletedQuiz(
          id: '1',
          title: 'Daily Science Quiz',
          subject: 'Science',
          score: 90,
          totalQuestions: 10,
          correctAnswers: 9,
          completedDate: DateTime.now().subtract(Duration(days: 1)),
          timeTaken: '5 mins',
          streak: 7,
        ),
        CompletedQuiz(
          id: '2',
          title: 'Math Quick Quiz',
          subject: 'Mathematics',
          score: 100,
          totalQuestions: 5,
          correctAnswers: 5,
          completedDate: DateTime.now().subtract(Duration(days: 3)),
          timeTaken: '3 mins',
          streak: 12,
        ),
        CompletedQuiz(
          id: '3',
          title: 'General Knowledge',
          subject: 'GK',
          score: 80,
          totalQuestions: 15,
          correctAnswers: 12,
          completedDate: DateTime.now().subtract(Duration(days: 6)),
          timeTaken: '8 mins',
          streak: 5,
        ),
      ];

    } catch (e) {
      Get.snackbar('Error', 'Failed to load progress data');
    } finally {
      isLoading(false);
    }
  }

  Future<void> refreshProgress() async {
    await loadAllProgress();
  }
}

// Models
class CompletedCourse {
  final String id, title, instructor, duration;
  final int progress;
  final DateTime completedDate;
  final bool certificate;
  final double rating;

  CompletedCourse({
    required this.id, required this.title, required this.instructor,
    required this.progress, required this.completedDate, required this.duration,
    required this.certificate, required this.rating,
  });
}

class CompletedTest {
  final String id, title, subject, grade, timeTaken;
  final int score, totalQuestions, correctAnswers;
  final DateTime completedDate;

  CompletedTest({
    required this.id, required this.title, required this.subject,
    required this.score, required this.grade, required this.totalQuestions,
    required this.correctAnswers, required this.completedDate, required this.timeTaken,
  });
}

class CompletedQuiz {
  final String id, title, subject, timeTaken;
  final int score, totalQuestions, correctAnswers, streak;
  final DateTime completedDate;

  CompletedQuiz({
    required this.id, required this.title, required this.subject,
    required this.score, required this.totalQuestions, required this.correctAnswers,
    required this.completedDate, required this.timeTaken, required this.streak,
  });
}
