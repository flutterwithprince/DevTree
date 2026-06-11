import 'package:devtree_ai/core/theme/app_colors.dart';
import 'package:devtree_ai/models/skill_node_model.dart';
import 'package:devtree_ai/widgets/glass_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class SkillNodeWidget extends StatelessWidget {
  final SkillNodeModel node;
  final bool expanded;
  final VoidCallback onTap;
  final VoidCallback onExpand;

  const SkillNodeWidget({
    super.key,
    required this.node,
    required this.expanded,
    required this.onTap,
    required this.onExpand,
  });

  Color get statusColor {
    switch (node.status) {
      case NodeStatus.completed:
        return AppColors.success;

      case NodeStatus.unlocked:
        return AppColors.accent;

      case NodeStatus.locked:
        return AppColors.danger;
    }
  }

  IconData get statusIcon {
    switch (node.status) {
      case NodeStatus.completed:
        return Icons.check_circle_rounded;

      case NodeStatus.unlocked:
        return Icons.lock_open_rounded;

      case NodeStatus.locked:
        return Icons.lock_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Hero(
      tag: node.id,
      child: GestureDetector(
        onTap: onTap,
        child: GlassCard(
          width: 220,
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  Container(
                    height: 42,
                    width: 42,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: statusColor.withValues(
                        alpha: 0.18,
                      ),
                    ),
                    child: Icon(
                      statusIcon,
                      color: statusColor,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      node.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 15,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Icon(
                    Icons.schedule,
                    size: 16,
                    color: AppColors.textSecondary,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    node.estimatedTime,
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const Spacer(),
                  if (node.children.isNotEmpty)
                    InkWell(
                      onTap: onExpand,
                      child: AnimatedRotation(
                        duration: const Duration(
                          milliseconds: 250,
                        ),
                        turns: expanded ? .5 : 0,
                        child: const Icon(
                          Icons.keyboard_arrow_down_rounded,
                        ),
                      ),
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    ).animate().fadeIn(duration: 400.ms).scale(
          begin: const Offset(
            0.95,
            0.95,
          ),
          end: const Offset(
            1,
            1,
          ),
        );
  }
}
