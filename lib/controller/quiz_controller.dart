// controllers/quiz_controller.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class QuizController extends GetxController {
  var isLoading = false.obs;
  var availableQuizzes = <QuizModel>[].obs;
  var selectedCategory = 'All'.obs;
  var categories = ['All', 'Daily', 'Mathematics', 'Science', 'English', 'General'].obs;

  @override
  void onInit() {
    super.onInit();
    loadQuizzes();
  }

  Future<void> loadQuizzes() async {
    try {
      isLoading(true);

      // API call will go here
      await Future.delayed(Duration(seconds: 1)); // Mock delay

      availableQuizzes.value = [
        QuizModel(
          id: '1',
          title: 'Daily Challenge Quiz',
          description: 'Mixed topics for today',
          duration: '5 mins',
          questions: 10,
      //    points: 50,
          category: 'Daily',
          isDaily: true,
        ),
        QuizModel(
          id: '2',
          title: 'Math Quick Quiz',
          description: 'Basic arithmetic and algebra',
          duration: '3 mins',
          questions: 5,
       //   points: 25,
          category: 'Mathematics',
        ),
        QuizModel(
          id: '3',
          title: 'Science Facts Quiz',
          description: 'Interesting science trivia',
          duration: '4 mins',
          questions: 8,
     //     points: 40,
          category: 'Science',
        ),
        QuizModel(
          id: '4',
          title: 'English Vocabulary',
          description: 'Word meanings and usage',
          duration: '6 mins',
          questions: 12,
          //points: 60,
          category: 'English',
        ),
        QuizModel(
          id: '5',
          title: 'General Knowledge',
          description: 'Current affairs and facts',
          duration: '7 mins',
          questions: 15,
         // points: 75,
          category: 'General',
        ),
      ];
    } catch (e) {
      Get.snackbar('Error', 'Failed to load quizzes');
    } finally {
      isLoading(false);
    }
  }

  void selectCategory(String category) {
    selectedCategory.value = category;
  }

  List<QuizModel> get filteredQuizzes {
    if (selectedCategory.value == 'All') {
      return availableQuizzes;
    }
    return availableQuizzes.where((quiz) => quiz.category == selectedCategory.value).toList();
  }

  void startQuiz(QuizModel quiz) {
    Get.dialog(
      AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        title: Text('Start ${quiz.title}'),
        content: Text('${quiz.questions} Questions • ${quiz.duration}\nEarn '),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Get.back();
              Get.snackbar('Quiz Started', 'Good luck with your quiz!');
              // Navigate to quiz taking screen
            },
            child: Text('Start Quiz'),
          ),
        ],
      ),
    );
  }
}

class QuizModel {
  final String id;
  final String title;
  final String description;
  final String duration;
  final int questions;
 // final int points;
  final String category;
  final bool isDaily;

  QuizModel({
    required this.id,
    required this.title,
    required this.description,
    required this.duration,
    required this.questions,
  //  required this.points,
    required this.category,
    this.isDaily = false,
  });

  factory QuizModel.fromJson(Map<String, dynamic> json) {
    return QuizModel(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      duration: json['duration'] ?? '',
      questions: json['questions'] ?? 0,
   //   points: json['points'] ?? 0,
      category: json['category'] ?? '',
      isDaily: json['is_daily'] ?? false,
    );
  }
}
