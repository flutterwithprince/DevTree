import 'package:devtree_ai/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

class LoadingGeneratorWidget extends StatelessWidget {
  final String message;

  const LoadingGeneratorWidget({
    super.key,
    required this.message,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          LoadingAnimationWidget.staggeredDotsWave(
            color: AppColors.primary,
            size: 90,
          ),
          const SizedBox(
            height: 32,
          ),
          AnimatedSwitcher(
            duration: const Duration(
              milliseconds: 350,
            ),
            child: Text(
              message,
              key: ValueKey(
                message,
              ),
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const SizedBox(
            height: 14,
          ),
          const Text(
            "AI is creating a personalized roadmap...",
            textAlign: TextAlign.center,
            style: TextStyle(
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}
