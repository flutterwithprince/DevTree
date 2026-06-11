import 'package:get/get.dart';

class ProfileController extends GetxController {
  RxString username = "Developer".obs;

  RxInt learningStreak = 27.obs;

  RxInt completedSkills = 34.obs;

  RxInt savedTrees = 5.obs;

  RxString careerGoal = "Senior Flutter Engineer".obs;
}
