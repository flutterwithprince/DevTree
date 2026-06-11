import 'package:devtree_ai/routes/app_routes.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class SplashController extends GetxController {
  final GetStorage _storage = GetStorage();

  @override
  void onInit() {
    super.onInit();
    _startAnimation();
  }

  Future<void> _startAnimation() async {
    await Future.delayed(
      const Duration(seconds: 4),
    );

    final bool onboarded = _storage.read("onboarding_completed") ?? false;

    if (onboarded) {
      Get.offAllNamed(
        AppRoutes.home,
      );
    } else {
      Get.offAllNamed(
        AppRoutes.onboarding,
      );
    }
  }
}
