import 'package:devtree_ai/controllers/skill_tree_controller.dart';
import 'package:devtree_ai/core/theme/app_colors.dart';
import 'package:devtree_ai/data/local/career_insight_data.dart';
import 'package:devtree_ai/models/career_insight_model.dart';
import 'package:devtree_ai/widgets/animated_gradient_background.dart';
import 'package:devtree_ai/widgets/glass_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get.dart';

class InsightsView extends GetView<SkillTreeController> {
  const InsightsView({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final tree = controller.selectedTree.value;

    if (tree == null) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    final CareerInsightModel? insight = CareerInsightsData.getInsight(
      tree.title,
    );

    if (insight == null) {
      return const Scaffold(
        body: Center(
          child: Text("No Insights Found"),
        ),
      );
    }

    return Scaffold(
      body: AnimatedGradientBackground(
        child: SafeArea(
          child: CustomScrollView(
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
                      const Expanded(
                        child: Text(
                          "Career Insights",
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
                          insight.title,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(
                          height: 8,
                        ),
                        const Text(
                          "Global Career Intelligence",
                          style: TextStyle(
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
                    children: [
                      Expanded(
                        child: _SalaryCard(
                          label: "Junior",
                          salary: insight.juniorSalary,
                        ),
                      ),
                      const SizedBox(
                        width: 12,
                      ),
                      Expanded(
                        child: _SalaryCard(
                          label: "Mid",
                          salary: insight.midSalary,
                        ),
                      ),
                      const SizedBox(
                        width: 12,
                      ),
                      Expanded(
                        child: _SalaryCard(
                          label: "Senior",
                          salary: insight.seniorSalary,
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
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Market Demand",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(
                          height: 14,
                        ),
                        LinearProgressIndicator(
                          value: double.parse(
                                  insight.marketDemand.replaceAll("%", "")) /
                              100,
                          minHeight: 10,
                          borderRadius: BorderRadius.circular(
                            100,
                          ),
                        ),
                        const SizedBox(
                          height: 12,
                        ),
                        Text(
                          insight.marketDemand,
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
                  child: GlassCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Future Growth",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(
                          height: 14,
                        ),
                        LinearProgressIndicator(
                          value: double.parse(
                                  insight.futureGrowth.replaceAll("%", "")) /
                              100,
                          minHeight: 10,
                          borderRadius: BorderRadius.circular(
                            100,
                          ),
                        ),
                        const SizedBox(
                          height: 12,
                        ),
                        Text(
                          insight.futureGrowth,
                        ),
                      ],
                    ),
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
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Top Hiring Companies",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(
                          height: 16,
                        ),
                        ...insight.companies.map(
                          (
                            company,
                          ) =>
                              Container(
                            margin: const EdgeInsets.only(
                              bottom: 12,
                            ),
                            padding: const EdgeInsets.all(
                              16,
                            ),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(
                                16,
                              ),
                              color: Colors.white.withValues(
                                alpha: .04,
                              ),
                            ),
                            child: Row(
                              children: [
                                const Icon(
                                  Icons.business,
                                  color: AppColors.primary,
                                ),
                                const SizedBox(
                                  width: 12,
                                ),
                                Expanded(
                                  child: Text(
                                    company,
                                  ),
                                ),
                              ],
                            ),
                          ),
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
          ),
        ),
      ),
    );
  }
}

class _SalaryCard extends StatelessWidget {
  final String label;
  final String salary;

  const _SalaryCard({
    required this.label,
    required this.salary,
  });

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      child: Column(
        children: [
          Text(
            label,
            style: const TextStyle(
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(
            height: 10,
          ),
          Text(
            salary,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    ).animate().fadeIn().scale();
  }
}
