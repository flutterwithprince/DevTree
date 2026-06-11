import 'dart:convert';

enum NodeStatus {
  locked,
  unlocked,
  completed,
}

class SkillNodeModel {
  final String id;
  final String title;
  final String description;
  final String difficulty;
  final String estimatedTime;
  final List<String> resources;
  final NodeStatus status;
  final List<SkillNodeModel> children;

  const SkillNodeModel({
    required this.id,
    required this.title,
    required this.description,
    required this.difficulty,
    required this.estimatedTime,
    required this.resources,
    required this.status,
    required this.children,
  });

  factory SkillNodeModel.fromMap(Map<String, dynamic> map) {
    return SkillNodeModel(
      id: map['id'] ?? '',
      title: map['title'] ?? '',
      description: map['description'] ?? '',
      difficulty: map['difficulty'] ?? '',
      estimatedTime: map['estimatedTime'] ?? '',
      resources: List<String>.from(
        map['resources'] ?? [],
      ),
      status: _parseStatus(
        map['status'] ?? 'locked',
      ),
      children: (map['children'] as List<dynamic>? ?? [])
          .map(
            (e) => SkillNodeModel.fromMap(e),
          )
          .toList(),
    );
  }

  factory SkillNodeModel.fromJson(String source) {
    return SkillNodeModel.fromMap(
      json.decode(source),
    );
  }

  static NodeStatus _parseStatus(String value) {
    switch (value) {
      case 'completed':
        return NodeStatus.completed;

      case 'unlocked':
        return NodeStatus.unlocked;

      default:
        return NodeStatus.locked;
    }
  }

  Map<String, dynamic> toMap() {
    return {
      "id": id,
      "title": title,
      "description": description,
      "difficulty": difficulty,
      "estimatedTime": estimatedTime,
      "resources": resources,
      "status": status.name,
      "children": children.map((e) => e.toMap()).toList(),
    };
  }
}
