import 'package:devtree_ai/data/local/ai_engineer_tree_data.dart';
import 'package:devtree_ai/data/local/cyber_security_tree_data.dart';
import 'package:devtree_ai/data/local/flutter_tree_data.dart';
import 'package:devtree_ai/data/local/fullstack_tree_data.dart';
import 'package:devtree_ai/data/local/python_tree_data.dart';
import 'package:devtree_ai/models/skill_tree_model.dart';

class SkillTreeRepository {
  static List<SkillTreeModel> getAllTrees() {
    return _trees
        .map(
          (e) => SkillTreeModel.fromMap(e),
        )
        .toList();
  }

  static SkillTreeModel? findTree(
    String title,
  ) {
    try {
      return getAllTrees().firstWhere(
        (element) => element.title.toLowerCase() == title.toLowerCase(),
      );
    } catch (_) {
      return null;
    }
  }

  static final List<Map<String, dynamic>> _trees = [
    flutterTree,
    pythonTree,
    aiEngineerTree,
    fullStackTree,
    cyberSecurityTree,
  ];
}
