import 'package:devtree_ai/controllers/onboarding_controller.dart';
import 'package:devtree_ai/core/theme/app_colors.dart';
import 'package:devtree_ai/widgets/animated_gradient_background.dart';
import 'package:devtree_ai/widgets/glass_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class OnboardingView extends GetView<OnboardingController> {
  const OnboardingView({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    Get.put(
      OnboardingController(),
    );

    return Scaffold(
      body: AnimatedGradientBackground(
        child: SafeArea(
          child: Column(
            children: [
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: controller.skip,
                  child: const Text(
                    "Skip",
                  ),
                ),
              ),
              Expanded(
                child: PageView.builder(
                  controller: controller.pageController,
                  itemCount: controller.onboardingData.length,
                  onPageChanged: controller.onPageChanged,
                  itemBuilder: (
                    context,
                    index,
                  ) {
                    final item = controller.onboardingData[index];

                    return Padding(
                      padding: const EdgeInsets.all(
                        24,
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            height: 260,
                            width: 260,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              gradient: const LinearGradient(
                                colors: [
                                  AppColors.primary,
                                  AppColors.secondary,
                                ],
                              ),
                            ),
                            child: const Icon(
                              Icons.account_tree,
                              color: Colors.white,
                              size: 120,
                            ),
                          ).animate().fadeIn().scale(),
                          const SizedBox(
                            height: 50,
                          ),
                          GlassCard(
                            child: Column(
                              children: [
                                Text(
                                  item["title"]!,
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                    fontSize: 28,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(
                                  height: 14,
                                ),
                                Text(
                                  item["subtitle"]!,
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                    color: AppColors.textSecondary,
                                    fontSize: 16,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
              SmoothPageIndicator(
                controller: controller.pageController,
                count: controller.onboardingData.length,
                effect: ExpandingDotsEffect(
                  activeDotColor: AppColors.primary,
                  dotColor: AppColors.card,
                  dotHeight: 10,
                  dotWidth: 10,
                ),
              ),
              const SizedBox(
                height: 30,
              ),
              Padding(
                padding: const EdgeInsets.all(
                  24,
                ),
                child: SizedBox(
                  width: double.infinity,
                  height: 58,
                  child: ElevatedButton(
                    onPressed: controller.nextPage,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(
                          18,
                        ),
                      ),
                    ),
                    child: Obx(
                      () => Text(
                        controller.currentPage.value == 2
                            ? "Get Started"
                            : "Next",
                        style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.white),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
