import 'package:devtree_ai/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class OnboardingController extends GetxController {
  final PageController pageController = PageController();

  final GetStorage storage = GetStorage();

  RxInt currentPage = 0.obs;

  final List<Map<String, String>> onboardingData = [
    {
      "title": "Explore Developer Paths",
      "subtitle":
          "Discover trending tech careers and personalized learning journeys."
    },
    {
      "title": "Visual Skill Trees",
      "subtitle": "Interactive skill maps designed to guide your growth."
    },
    {
      "title": "Track Your Learning Journey",
      "subtitle": "Measure progress, unlock skills, and become industry ready."
    }
  ];

  void onPageChanged(int index) {
    currentPage.value = index;
  }

  void nextPage() {
    if (currentPage.value < onboardingData.length - 1) {
      pageController.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    } else {
      completeOnboarding();
    }
  }

  void skip() {
    completeOnboarding();
  }

  void completeOnboarding() {
    storage.write(
      "onboarding_completed",
      true,
    );

    Get.offAllNamed(
      AppRoutes.home,
    );
  }

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }
}
