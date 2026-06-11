import 'package:devtree_ai/core/theme/app_colors.dart';
import 'package:devtree_ai/models/skill_tree_model.dart';
import 'package:devtree_ai/widgets/glass_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class CareerCard extends StatelessWidget {
  final SkillTreeModel tree;
  final VoidCallback onTap;

  const CareerCard({
    super.key,
    required this.tree,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Hero(
      tag: tree.id,
      child: GlassCard(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 60,
              width: 60,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(
                  18,
                ),
                gradient: const LinearGradient(
                  colors: [
                    AppColors.primary,
                    AppColors.secondary,
                  ],
                ),
              ),
              child: const Icon(
                Icons.account_tree_rounded,
                color: Colors.white,
              ),
            ),
            const SizedBox(
              height: 18,
            ),
            Text(
              tree.title,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(
              height: 8,
            ),
            Text(
              tree.category,
              style: const TextStyle(
                color: AppColors.textSecondary,
              ),
            ),
            const Spacer(),
            Row(
              children: [
                const Icon(
                  Icons.timer,
                  size: 16,
                  color: AppColors.accent,
                ),
                const SizedBox(
                  width: 6,
                ),
                Text(
                  tree.estimatedDuration,
                ),
              ],
            ),
          ],
        ),
      ),
    )
        .animate()
        .fadeIn(
          duration: 500.ms,
        )
        .slideY(
          begin: 0.2,
          end: 0,
        );
  }
}
