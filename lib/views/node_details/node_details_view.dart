import 'package:devtree_ai/core/theme/app_colors.dart';
import 'package:devtree_ai/models/skill_node_model.dart';
import 'package:devtree_ai/widgets/animated_gradient_background.dart';
import 'package:devtree_ai/widgets/glass_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get.dart';

class NodeDetailsView extends StatelessWidget {
  const NodeDetailsView({
    super.key,
  });

  Color _statusColor(
    NodeStatus status,
  ) {
    switch (status) {
      case NodeStatus.completed:
        return AppColors.success;

      case NodeStatus.unlocked:
        return AppColors.accent;

      case NodeStatus.locked:
        return AppColors.danger;
    }
  }

  String _statusText(
    NodeStatus status,
  ) {
    switch (status) {
      case NodeStatus.completed:
        return "Completed";

      case NodeStatus.unlocked:
        return "Unlocked";

      case NodeStatus.locked:
        return "Locked";
    }
  }

  @override
  Widget build(
    BuildContext context,
  ) {
    final SkillNodeModel node = Get.arguments;

    return Scaffold(
      body: Material(
        type: MaterialType.transparency,
        child: AnimatedGradientBackground(
          child: SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(
                20,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      IconButton(
                        onPressed: Get.back,
                        icon: const Icon(
                          Icons.arrow_back_ios_new,
                        ),
                      ),
                      const Spacer(),
                    ],
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  Hero(
                    tag: node.id,
                    child: Container(
                      height: 120,
                      width: 120,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: const LinearGradient(
                          colors: [
                            AppColors.primary,
                            AppColors.secondary,
                          ],
                        ),
                        boxShadow: [
                          BoxShadow(
                            blurRadius: 40,
                            color: AppColors.primary.withValues(
                              alpha: .3,
                            ),
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.school,
                        size: 60,
                        color: Colors.white,
                      ),
                    ),
                  ).animate().scale().fadeIn(),
                  const SizedBox(
                    height: 30,
                  ),
                  Text(
                    node.title,
                    style: const TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(
                    height: 12,
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(
                        100,
                      ),
                      color: _statusColor(
                        node.status,
                      ).withValues(
                        alpha: .15,
                      ),
                    ),
                    child: Text(
                      _statusText(
                        node.status,
                      ),
                      style: TextStyle(
                        color: _statusColor(
                          node.status,
                        ),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 24,
                  ),
                  GlassCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Description",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(
                          height: 12,
                        ),
                        Text(
                          node.description,
                          style: const TextStyle(
                            height: 1.7,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ).animate().fadeIn(
                        delay: 150.ms,
                      ),
                  const SizedBox(
                    height: 18,
                  ),
                  GlassCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Why Learn It?",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(
                          height: 12,
                        ),
                        Text(
                          "${node.title} is a fundamental skill in this roadmap. Mastering it unlocks advanced concepts and significantly improves your career readiness.",
                          style: const TextStyle(
                            color: AppColors.textSecondary,
                            height: 1.7,
                          ),
                        ),
                      ],
                    ),
                  ).animate().fadeIn(
                        delay: 250.ms,
                      ),
                  const SizedBox(
                    height: 18,
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: GlassCard(
                          child: Column(
                            children: [
                              const Icon(
                                Icons.timer_outlined,
                                color: AppColors.accent,
                              ),
                              const SizedBox(
                                height: 12,
                              ),
                              Text(
                                node.estimatedTime,
                                textAlign: TextAlign.center,
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(
                        width: 16,
                      ),
                      Expanded(
                        child: GlassCard(
                          child: Column(
                            children: [
                              const Icon(
                                Icons.trending_up,
                                color: AppColors.success,
                              ),
                              const SizedBox(
                                height: 12,
                              ),
                              Text(
                                node.difficulty,
                                textAlign: TextAlign.center,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ).animate().fadeIn(
                        delay: 350.ms,
                      ),
                  const SizedBox(
                    height: 18,
                  ),
                  GlassCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Resources",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(
                          height: 16,
                        ),
                        ...node.resources.map(
                          (
                            resource,
                          ) =>
                              Container(
                            margin: const EdgeInsets.only(
                              bottom: 12,
                            ),
                            padding: const EdgeInsets.all(
                              14,
                            ),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(
                                16,
                              ),
                              color: Colors.white.withValues(
                                alpha: .05,
                              ),
                            ),
                            child: Row(
                              children: [
                                const Icon(
                                  Icons.link,
                                  color: AppColors.accent,
                                ),
                                const SizedBox(
                                  width: 12,
                                ),
                                Expanded(
                                  child: Text(
                                    resource,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ).animate().fadeIn(
                        delay: 450.ms,
                      ),
                  const SizedBox(
                    height: 18,
                  ),
                  GlassCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Learning Roadmap",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(
                          height: 16,
                        ),
                        const _RoadmapStep(
                          title: "Understand Core Concepts",
                        ),
                        const _RoadmapStep(
                          title: "Build Mini Projects",
                        ),
                        const _RoadmapStep(
                          title: "Practice Real Scenarios",
                        ),
                        const _RoadmapStep(
                          title: "Create Portfolio Projects",
                        ),
                        const _RoadmapStep(
                          title: "Master Advanced Topics",
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(
                    height: 40,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _RoadmapStep extends StatelessWidget {
  final String title;

  const _RoadmapStep({
    required this.title,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Padding(
      padding: const EdgeInsets.only(
        bottom: 16,
      ),
      child: Row(
        children: [
          Container(
            height: 12,
            width: 12,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.primary,
            ),
          ),
          const SizedBox(
            width: 14,
          ),
          Expanded(
            child: Text(
              title,
            ),
          ),
        ],
      ),
    );
  }
}
