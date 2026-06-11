import 'package:devtree_ai/controllers/home_controller.dart';
import 'package:devtree_ai/controllers/onboarding_controller.dart';
import 'package:devtree_ai/controllers/profile_controller.dart';
import 'package:devtree_ai/controllers/skill_tree_controller.dart';
import 'package:devtree_ai/controllers/splash_controller.dart';
import 'package:get/get.dart';

class AppBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SplashController>(
      () => SplashController(),
      fenix: true,
    );

    Get.lazyPut<OnboardingController>(
      () => OnboardingController(),
      fenix: true,
    );

    Get.lazyPut<HomeController>(
      () => HomeController(),
      fenix: true,
    );

    Get.lazyPut<SkillTreeController>(
      () => SkillTreeController(),
      fenix: true,
    );

    Get.lazyPut<ProfileController>(
      () => ProfileController(),
      fenix: true,
    );
  }
}
