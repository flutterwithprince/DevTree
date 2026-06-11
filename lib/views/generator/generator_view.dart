import 'package:devtree_ai/controllers/skill_tree_controller.dart';
import 'package:devtree_ai/widgets/animated_gradient_background.dart';
import 'package:devtree_ai/widgets/loading_generator_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class GeneratorView extends GetView<SkillTreeController> {
  const GeneratorView({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    Get.put(
      SkillTreeController(),
    );

    final String career = Get.arguments;

    WidgetsBinding.instance.addPostFrameCallback(
      (_) {
        controller.generateTree(
          career,
        );
      },
    );

    return Scaffold(
      body: AnimatedGradientBackground(
        child: Obx(
          () => LoadingGeneratorWidget(
            message: controller.loadingMessages[controller.loadingIndex.value],
          ),
        ),
      ),
    );
  }
}
