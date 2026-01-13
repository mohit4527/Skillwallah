// ========== SCREEN ==========
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../const/app_color.dart';
import '../../controller/splash_controller.dart';

class SplashOnboardingScreen extends StatelessWidget {
  const SplashOnboardingScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(SplashOnboardingController());
    final pageController = PageController();

    return Scaffold(
      body: Obx(() => AnimatedSwitcher(
        duration: const Duration(milliseconds: 500),
        child: controller.showOnboarding.value
            ? _buildOnboarding(controller, pageController)
            : _buildSplash(),
      )),
    );
  }

  // Splash Screen
  Widget _buildSplash() {
    return Container(
      key: const ValueKey('splash'),
      decoration: const BoxDecoration(color: Colors.white),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              'assets/splash.png',
              width: 200,
              height: 200,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  width: 200,
                  height: 200,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Icon(
                    Icons.school,
                    size: 100,
                    color: AppColors.primaryBlue,
                  ),
                );
              },
            ),
            const SizedBox(height: 20),
          SizedBox(
          width: 60,
          height: 60,
          child: ShaderMask(
            shaderCallback: (Rect bounds) {
              return AppColors.primaryGradient.createShader(bounds);
            },
            child: const CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
              strokeWidth: 5,
            ),
          ),
        ),
          ],
        ),
      ),
    );
  }

  // Onboarding Screen
  Widget _buildOnboarding(SplashOnboardingController controller, PageController pageController) {
    return Container(
      key: const ValueKey('onboarding'),
      color: Colors.white,
      child: SafeArea(
        child: Column(
          children: [
            // Skip button
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Align(
                alignment: Alignment.topRight,
                child: TextButton(
                  onPressed: controller.navigateToNext,
                  child: const Text(
                    'Skip',
                    style: TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
            ),

            // PageView
            Expanded(
              child: PageView(
                controller: pageController,
                onPageChanged: controller.onPageChanged,
                children: [
                  _buildOnboardingPage(
                    image: 'assets/sp1.png',
                    title: 'Welcome to SkillWallah EdTech',
                    description: 'Learn and grow with expert-led courses',
                  ),
                  _buildOnboardingPage(
                    image: 'assets/sp2.png',
                    title: 'Learn Anytime, Anywhere',
                    description: 'Access courses on any device, at your own pace',
                  ),
                  _buildOnboardingPage(
                    image: 'assets/sp3.png',
                    title: 'Track Your Progress',
                    description: 'Monitor your learning journey and achievements',
                  ),
                  _buildOnboardingPage(
                    image: 'assets/sp4.png',
                    title: 'Stay Connected',
                    description: 'Join a community of learners and experts',
                  ),
                ],
              ),
            ),

            // Dots indicator
            Obx(() => Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                4,
                    (index) => _buildDot(index, controller.currentPage.value),
              ),
            )),

            // Next/Get Started button
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: SizedBox(
                width: double.infinity,
                height: 56,
                child: Obx(() => Container(
                  decoration: BoxDecoration(
                    gradient: AppColors.primaryGradient,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: ElevatedButton(
                    onPressed: () {
                      if (controller.currentPage.value < 3) {
                        pageController.nextPage(
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeInOut,
                        );
                      } else {
                        controller.navigateToNext();
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.transparent,  // transparent karna hoga
                      shadowColor: Colors.transparent,  // shadow hatana hoga
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      elevation: 0,
                    ),
                    child: Text(
                      controller.currentPage.value < 3 ? 'NEXT' : 'GET STARTED',
                      style: const TextStyle(
                        color: AppColors.textWhite,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1,
                      ),
                    ),
                  ),
                )),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Individual onboarding page
  Widget _buildOnboardingPage({
    required String image,
    required String title,
    required String description,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
            image,
            height: 250,
            fit: BoxFit.contain,
            errorBuilder: (context, error, stackTrace) {
              return Container(
                height: 250,
                decoration: BoxDecoration(
                  color: AppColors.grey50,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Icon(
                  Icons.image,
                  size: 100,
                  color: AppColors.primaryBlue,
                ),
              );
            },
          ),
          const SizedBox(height: 40),
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
              height: 1.3,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            description,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 16,
              color: AppColors.textSecondary,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  // Dot indicator
  Widget _buildDot(int index, int currentPage) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      margin: const EdgeInsets.symmetric(horizontal: 4),
      width: currentPage == index ? 24 : 8,
      height: 8,
      decoration: BoxDecoration(
        color: currentPage == index ? AppColors.primaryBlue : AppColors.grey300,
        borderRadius: BorderRadius.circular(4),
      ),
    );
  }
}