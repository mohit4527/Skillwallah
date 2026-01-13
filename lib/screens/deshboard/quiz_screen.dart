// views/quiz_screen.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../const/app_color.dart';
import '../../controller/quiz_controller.dart';


class QuizScreen extends StatelessWidget {
  const QuizScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final QuizController controller = Get.put(QuizController());

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'quizzes'.tr,
          style: TextStyle(
            color: AppColors.textWhite,
            fontWeight: FontWeight.w600,
          ),
        ),
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: AppColors.orangeGradient,
          ),
        ),
        iconTheme: const IconThemeData(color: AppColors.textWhite),
      ),
      backgroundColor: AppColors.background,
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }

        return Column(
          children: [
            // Categories Section
            Container(
              height: 60,
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: controller.categories.length,
                itemBuilder: (context, index) {
                  String category = controller.categories[index];
                  bool isSelected = controller.selectedCategory.value == category;

                  return Container(
                    margin: const EdgeInsets.only(right: 12),
                    child: FilterChip(
                      label: Text(category),
                      selected: isSelected,
                      onSelected: (bool selected) {
                        controller.selectCategory(category);
                      },
                      backgroundColor: AppColors.cardBackground,
                      selectedColor: AppColors.primaryOrange.withOpacity(0.2),
                      labelStyle: TextStyle(
                        color: isSelected ? AppColors.primaryOrange : AppColors.textSecondary,
                        fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                      ),
                      side: BorderSide(
                        color: isSelected ? AppColors.primaryOrange : AppColors.grey300,
                      ),
                    ),
                  );
                },
              ),
            ),

            // Quizzes List
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: controller.filteredQuizzes.length,
                itemBuilder: (context, index) {
                  QuizModel quiz = controller.filteredQuizzes[index];
                  return _buildQuizCard(quiz, controller);
                },
              ),
            ),
          ],
        );
      }),
    );
  }

  Widget _buildQuizCard(QuizModel quiz, QuizController controller) {
    IconData categoryIcon = quiz.category == 'Daily'
        ? Icons.today
        : quiz.category == 'Mathematics'
        ? Icons.calculate
        : quiz.category == 'Science'
        ? Icons.science
        : quiz.category == 'English'
        ? Icons.book
        : Icons.public;

    Color categoryColor = quiz.category == 'Daily'
        ? AppColors.success
        : quiz.category == 'Mathematics'
        ? AppColors.info
        : quiz.category == 'Science'
        ? AppColors.categoryDesign
        : quiz.category == 'English'
        ? AppColors.categoryLanguage
        : AppColors.warning;

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(15),
        border: quiz.isDaily ? Border.all(color: AppColors.success, width: 2) : null,
        boxShadow: [
          BoxShadow(
            color: AppColors.grey300.withOpacity(0.3),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: categoryColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: categoryColor.withOpacity(0.3)),
                ),
                child: Icon(
                  categoryIcon,
                  color: categoryColor,
                  size: 24,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            quiz.title,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: AppColors.textPrimary,
                            ),
                          ),
                        ),
                        if (quiz.isDaily)
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                            decoration: BoxDecoration(
                              color: AppColors.success,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Text(
                              'DAILY',
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                                color: AppColors.textWhite,
                              ),
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      quiz.description,
                      style: const TextStyle(
                        fontSize: 13,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          Row(
            children: [
              Icon(Icons.quiz, size: 16, color: AppColors.textSecondary),
              const SizedBox(width: 6),
              Text(
                '${quiz.questions} Questions',
                style: const TextStyle(
                  fontSize: 13,
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(width: 20),
              Icon(Icons.schedule, size: 16, color: AppColors.textSecondary),
              const SizedBox(width: 6),
              Text(
                quiz.duration,
                style: const TextStyle(
                  fontSize: 13,
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(width: 20),
              Icon(Icons.stars, size: 16, color: AppColors.warning),
              const SizedBox(width: 6),
              // Text(
              //   '${quiz.points} pts',
              //   style: const TextStyle(
              //     fontSize: 13,
              //     color: AppColors.textSecondary,
              //     fontWeight: FontWeight.w500,
              //   ),
              // ),
              const Spacer(),
              GestureDetector(
                onTap: () => controller.startQuiz(quiz),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    gradient: AppColors.orangeGradient,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text(
                    'Start Quiz',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textWhite,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
