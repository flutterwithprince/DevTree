import 'package:devtree_ai/data/local/skill_tree_Service.dart';
import 'package:devtree_ai/models/skill_node_model.dart';
import 'package:devtree_ai/models/skill_tree_model.dart';
import 'package:devtree_ai/routes/app_routes.dart';
import 'package:get/get.dart';

class SkillTreeController extends GetxController {
  final RxBool isGenerating = false.obs;

  final RxInt loadingIndex = 0.obs;

  final Rxn<SkillTreeModel> selectedTree = Rxn<SkillTreeModel>();

  final Rxn<SkillNodeModel> selectedNode = Rxn<SkillNodeModel>();

  final RxSet<String> expandedNodes = <String>{}.obs;

  final List<String> loadingMessages = [
    "Analyzing Industry Trends...",
    "Building Learning Path...",
    "Generating Skill Tree...",
    "Optimizing Career Journey..."
  ];
  @override
  void onInit() {
    super.onInit();

    expandedNodes.add(
      "root_flutter",
    );

    expandedNodes.add(
      "root_python",
    );

    expandedNodes.add(
      "root_ai",
    );

    expandedNodes.add(
      "root_fullstack",
    );

    expandedNodes.add(
      "root_cyber",
    );
  }

  Future<void> generateTree(
    String career,
  ) async {
    isGenerating.value = true;

    for (int i = 0; i < loadingMessages.length; i++) {
      loadingIndex.value = i;

      await Future.delayed(
        const Duration(
          milliseconds: 900,
        ),
      );
    }

    selectedTree.value = SkillTreeService.generateTree(
      career,
    );

    isGenerating.value = false;

    Get.offNamed(
      AppRoutes.skillTree,
    );
  }

  void selectNode(
    SkillNodeModel node,
  ) {
    selectedNode.value = node;

    Get.toNamed(
      AppRoutes.nodeDetails,
      arguments: node,
    );
  }

  void toggleNode(
    String nodeId,
  ) {
    if (expandedNodes.contains(
      nodeId,
    )) {
      expandedNodes.remove(
        nodeId,
      );
    } else {
      expandedNodes.add(
        nodeId,
      );
    }
  }

  bool isExpanded(
    String nodeId,
  ) {
    return expandedNodes.contains(
      nodeId,
    );
  }

  double get completionPercentage {
    if (selectedTree.value == null) {
      return 0;
    }

    return SkillTreeService.completionPercentage(
      selectedTree.value!,
    );
  }

  double get readinessPercentage {
    if (selectedTree.value == null) {
      return 0;
    }

    return SkillTreeService.careerReadiness(
      selectedTree.value!,
    );
  }

  int get totalSkills {
    if (selectedTree.value == null) {
      return 0;
    }

    return SkillTreeService.totalNodes(
      selectedTree.value!.rootNode,
    );
  }

  int get completedSkills {
    if (selectedTree.value == null) {
      return 0;
    }

    return SkillTreeService.completedNodes(
      selectedTree.value!.rootNode,
    );
  }
}
