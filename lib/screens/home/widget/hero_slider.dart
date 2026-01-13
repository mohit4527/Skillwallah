// ============ HERO SLIDER ============
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../const/app_color.dart';
import '../../../controller/home_controller.dart';

class HeroSlider extends StatelessWidget {
  final HomeController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 220,
      child: Stack(
        children: [
          // ✅ PageController use kar rahe hain
          PageView.builder(
            controller: controller.pageController, // ✅ Controller add kiya
            itemCount: controller.sliderData.length,
            onPageChanged: controller.changeSlide,
            itemBuilder: (context, index) {
              final slide = controller.sliderData[index];
              return Container(
                margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.primaryBlue.withOpacity(0.2),
                      blurRadius: 15,
                      offset: Offset(0, 8),
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      // Image
                      Image.network(
                        slide['image']!,
                        fit: BoxFit.cover,
                      ),
                      // Gradient overlay
                      Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Colors.transparent,
                              AppColors.darkBackground.withOpacity(0.85),
                            ],
                          ),
                        ),
                      ),
                      // Text content
                      Positioned(
                        bottom: 24,
                        left: 24,
                        right: 24,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              slide['title']!,
                              style: TextStyle(
                                color: AppColors.textWhite,
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                height: 1.2,
                              ),
                            ),
                            SizedBox(height: 6),
                            Text(
                              slide['subtitle']!,
                              style: TextStyle(
                                color: AppColors.textWhite.withOpacity(0.9),
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
          // Slider Indicators
          Positioned(
            bottom: 20,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                controller.sliderData.length,
                    (index) => Obx(() => AnimatedContainer(
                  duration: Duration(milliseconds: 200),
                  width: controller.currentSlide.value == index ? 28 : 8,
                  height: 8,
                  margin: EdgeInsets.symmetric(horizontal: 4),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(4),
                    color: controller.currentSlide.value == index
                        ? AppColors.primaryOrange
                        : AppColors.textWhite.withOpacity(0.4),
                  ),
                )),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
