import 'skill_node_model.dart';

class SkillTreeModel {
  final String id;
  final String title;
  final String description;
  final String category;
  final String estimatedDuration;
  final SkillNodeModel rootNode;

  const SkillTreeModel({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.estimatedDuration,
    required this.rootNode,
  });

  factory SkillTreeModel.fromMap(
    Map<String, dynamic> map,
  ) {
    return SkillTreeModel(
      id: map["id"] ?? "",
      title: map["title"] ?? "",
      description: map["description"] ?? "",
      category: map["category"] ?? "",
      estimatedDuration: map["estimatedDuration"] ?? "",
      rootNode: SkillNodeModel.fromMap(
        map["rootNode"],
      ),
    );
  }
}
