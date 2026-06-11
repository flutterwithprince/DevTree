import 'package:devtree_ai/controllers/skill_tree_controller.dart';
import 'package:devtree_ai/core/theme/app_colors.dart';
import 'package:devtree_ai/widgets/analytics_card.dart';
import 'package:devtree_ai/widgets/animated_gradient_background.dart';
import 'package:devtree_ai/widgets/circular_progress_widget.dart';
import 'package:devtree_ai/widgets/glass_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get.dart';

class AnalyticsView extends GetView<SkillTreeController> {
  const AnalyticsView({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedGradientBackground(
        child: SafeArea(
          child: Obx(
            () {
              final tree = controller.selectedTree.value;

              if (tree == null) {
                return const Center(
                  child: CircularProgressIndicator(),
                );
              }

              return CustomScrollView(
                physics: const BouncingScrollPhysics(),
                slivers: [
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.all(
                        20,
                      ),
                      child: Row(
                        children: [
                          IconButton(
                            onPressed: Get.back,
                            icon: const Icon(
                              Icons.arrow_back_ios_new,
                            ),
                          ),
                          const SizedBox(
                            width: 8,
                          ),
                          const Expanded(
                            child: Text(
                              "Roadmap Analytics",
                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                      ),
                      child: GlassCard(
                        child: Column(
                          children: [
                            Text(
                              tree.title,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(
                              height: 10,
                            ),
                            Text(
                              tree.description,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                color: AppColors.textSecondary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.all(
                        20,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          CircularProgressWidget(
                            title: "Completion",
                            value: controller.completionPercentage,
                          ),
                          CircularProgressWidget(
                            title: "Readiness",
                            value: controller.readinessPercentage,
                          ),
                        ],
                      ),
                    ),
                  ),
                  SliverPadding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                    ),
                    sliver: SliverGrid(
                      delegate: SliverChildListDelegate(
                        [
                          AnalyticsCard(
                            title: "Total Skills",
                            value: controller.totalSkills.toString(),
                            icon: Icons.account_tree,
                          ),
                          AnalyticsCard(
                            title: "Completed",
                            value: controller.completedSkills.toString(),
                            icon: Icons.check_circle,
                          ),
                          AnalyticsCard(
                            title: "Duration",
                            value: tree.estimatedDuration,
                            icon: Icons.timer,
                          ),
                          AnalyticsCard(
                            title: "Category",
                            value: tree.category,
                            icon: Icons.category,
                          ),
                        ],
                      ),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        mainAxisSpacing: 16,
                        crossAxisSpacing: 16,
                        childAspectRatio: 1.15,
                      ),
                    ),
                  ),
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.all(
                        20,
                      ),
                      child: GlassCard(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              "Performance Insights",
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(
                              height: 20,
                            ),
                            _InsightTile(
                              icon: Icons.trending_up,
                              title: "Career Readiness",
                              value:
                                  "${controller.readinessPercentage.toStringAsFixed(0)}%",
                            ),
                            const Divider(),
                            _InsightTile(
                              icon: Icons.workspace_premium,
                              title: "Learning Progress",
                              value:
                                  "${controller.completionPercentage.toStringAsFixed(0)}%",
                            ),
                            const Divider(),
                            _InsightTile(
                              icon: Icons.school,
                              title: "Completed Skills",
                              value:
                                  "${controller.completedSkills}/${controller.totalSkills}",
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SliverToBoxAdapter(
                    child: SizedBox(
                      height: 40,
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

class _InsightTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;

  const _InsightTile({
    required this.icon,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          height: 48,
          width: 48,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(
              14,
            ),
            color: AppColors.primary.withValues(
              alpha: .12,
            ),
          ),
          child: Icon(
            icon,
            color: AppColors.primary,
          ),
        ),
        const SizedBox(
          width: 14,
        ),
        Expanded(
          child: Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        Text(
          value,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: AppColors.accent,
          ),
        ),
      ],
    ).animate().fadeIn().slideX(
          begin: .1,
          end: 0,
        );
  }
}
