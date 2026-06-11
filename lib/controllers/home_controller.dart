import 'package:devtree_ai/data/local/skill_tree_Service.dart';
import 'package:devtree_ai/models/skill_tree_model.dart';
import 'package:devtree_ai/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeController extends GetxController {
  final TextEditingController searchController = TextEditingController();

  RxList<SkillTreeModel> careers = <SkillTreeModel>[].obs;

  RxList<SkillTreeModel> filteredCareers = <SkillTreeModel>[].obs;

  RxList<String> recentTrees = <String>[].obs;

  List<String> get trendingCareers => SkillTreeService.trendingCareers();

  @override
  void onInit() {
    super.onInit();

    careers.assignAll(
      SkillTreeService.getAllCareers(),
    );

    filteredCareers.assignAll(
      careers,
    );
  }

  void searchCareer(String value) {
    filteredCareers.assignAll(
      SkillTreeService.searchCareer(
        value,
      ),
    );
  }

  void openGenerator(
    SkillTreeModel tree,
  ) {
    if (!recentTrees.contains(
      tree.title,
    )) {
      recentTrees.insert(
        0,
        tree.title,
      );
    }

    Get.toNamed(
      AppRoutes.generator,
      arguments: tree.title,
    );
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }
}
