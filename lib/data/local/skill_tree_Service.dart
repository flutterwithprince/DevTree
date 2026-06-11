import 'package:devtree_ai/data/local/skill_tree_repository.dart';
import 'package:devtree_ai/models/skill_node_model.dart';
import 'package:devtree_ai/models/skill_tree_model.dart';

class SkillTreeService {
  SkillTreeService._();

  static List<SkillTreeModel> getAllCareers() {
    return SkillTreeRepository.getAllTrees();
  }

  static SkillTreeModel? generateTree(
    String career,
  ) {
    return SkillTreeRepository.findTree(career);
  }

  static int totalNodes(
    SkillNodeModel node,
  ) {
    int count = 1;

    for (final child in node.children) {
      count += totalNodes(child);
    }

    return count;
  }

  static int completedNodes(
    SkillNodeModel node,
  ) {
    int count = node.status == NodeStatus.completed ? 1 : 0;

    for (final child in node.children) {
      count += completedNodes(child);
    }

    return count;
  }

  static double completionPercentage(
    SkillTreeModel tree,
  ) {
    final total = totalNodes(
      tree.rootNode,
    );

    final completed = completedNodes(
      tree.rootNode,
    );

    if (total == 0) {
      return 0;
    }

    return (completed / total) * 100;
  }

  static int unlockedNodes(
    SkillNodeModel node,
  ) {
    int count = node.status == NodeStatus.unlocked ? 1 : 0;

    for (final child in node.children) {
      count += unlockedNodes(child);
    }

    return count;
  }

  static double careerReadiness(
    SkillTreeModel tree,
  ) {
    final completed = completedNodes(tree.rootNode);

    final unlocked = unlockedNodes(tree.rootNode);

    final total = totalNodes(tree.rootNode);

    if (total == 0) {
      return 0;
    }

    return ((completed + unlocked) / total) * 100;
  }

  static List<SkillTreeModel> searchCareer(
    String query,
  ) {
    if (query.isEmpty) {
      return getAllCareers();
    }

    return getAllCareers()
        .where(
          (career) => career.title.toLowerCase().contains(
                query.toLowerCase(),
              ),
        )
        .toList();
  }

  static List<String> trendingCareers() {
    return [
      "AI Engineer",
      "Flutter Developer",
      "Cyber Security Engineer",
      "Full Stack Developer",
      "Python Developer",
    ];
  }
}
