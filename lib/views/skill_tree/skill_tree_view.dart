import 'package:devtree_ai/controllers/skill_tree_controller.dart';
import 'package:devtree_ai/core/theme/app_colors.dart';
import 'package:devtree_ai/models/skill_node_model.dart';
import 'package:devtree_ai/routes/app_routes.dart';
import 'package:devtree_ai/widgets/animated_gradient_background.dart';
import 'package:devtree_ai/widgets/skill_node_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SkillTreeView extends GetView<SkillTreeController> {
  const SkillTreeView({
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

              return Column(
                children: [
                  _buildHeader(
                    tree.title,
                  ),
                  Expanded(
                    child: InteractiveViewer(
                      minScale: 0.5,
                      maxScale: 3,
                      boundaryMargin: const EdgeInsets.all(
                        500,
                      ),
                      child: SingleChildScrollView(
                        padding: const EdgeInsets.all(
                          40,
                        ),
                        child: Center(
                          child: _buildNodeTree(
                            tree.rootNode,
                          ),
                        ),
                      ),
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

  Widget _buildHeader(
    String title,
  ) {
    return Padding(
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
          Expanded(
            child: Text(
              textAlign: TextAlign.center,
              title,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          // IconButton(
          //   onPressed: () {
          //     Get.toNamed(
          //       AppRoutes.insights,
          //     );
          //   },
          //   icon: const Icon(
          //     Icons.insights,
          //   ),
          // ),
          // IconButton(
          //   onPressed: () {
          //     Get.toNamed(
          //       AppRoutes.analytics,
          //     );
          //   },
          //   icon: const Icon(
          //     Icons.analytics_outlined,
          //   ),
          // ),
        ],
      ),
    );
  }

  Widget _buildNodeTree(
    SkillNodeModel node,
  ) {
    return Obx(
      () {
        final expanded = controller.isExpanded(
          node.id,
        );

        return Column(
          children: [
            SkillNodeWidget(
              node: node,
              expanded: expanded,
              onTap: () {
                controller.selectNode(
                  node,
                );
              },
              onExpand: () {
                controller.toggleNode(
                  node.id,
                );
              },
            ),
            if (expanded && node.children.isNotEmpty)
              Container(
                margin: const EdgeInsets.symmetric(
                  vertical: 24,
                ),
                child: Column(
                  children: [
                    Container(
                      width: 3,
                      height: 40,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(
                          100,
                        ),
                        gradient: const LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            AppColors.primary,
                            AppColors.accent,
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    Wrap(
                      spacing: 30,
                      runSpacing: 30,
                      alignment: WrapAlignment.center,
                      children: node.children
                          .map(
                            (
                              child,
                            ) =>
                                _buildNodeTree(
                              child,
                            ),
                          )
                          .toList(),
                    ),
                  ],
                ),
              ),
          ],
        );
      },
    );
  }
}
