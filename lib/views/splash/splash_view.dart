import 'dart:math';

import 'package:devtree_ai/controllers/splash_controller.dart';
import 'package:devtree_ai/core/theme/app_colors.dart';
import 'package:devtree_ai/widgets/animated_gradient_background.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get.dart';

class SplashView extends GetView<SplashController> {
  const SplashView({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(SplashController());

    return Scaffold(
      body: AnimatedGradientBackground(
        child: Stack(
          children: [
            const _ParticleLayer(),
            SafeArea(
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      height: 140,
                      width: 140,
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
                            color: AppColors.primary.withValues(
                              alpha: .35,
                            ),
                            blurRadius: 60,
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.account_tree,
                        size: 70,
                        color: Colors.white,
                      ),
                    )
                        .animate(
                          onPlay: (c) => c.repeat(
                            reverse: true,
                          ),
                        )
                        .scale(
                          duration: NumDurationExtensions(2).seconds,
                          begin: const Offset(
                            .92,
                            .92,
                          ),
                          end: const Offset(
                            1.05,
                            1.05,
                          ),
                        ),
                    const SizedBox(
                      height: 36,
                    ),
                    Text(
                      "DevTree AI",
                      style: Theme.of(
                        context,
                      ).textTheme.headlineLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ).animate().fadeIn().slideY(
                          begin: .2,
                          end: 0,
                        ),
                    const SizedBox(
                      height: 10,
                    ),
                    const Text(
                      "Build Your Developer Journey",
                      style: TextStyle(
                        fontSize: 16,
                        color: AppColors.textSecondary,
                      ),
                    ).animate().fadeIn(
                          delay: 400.ms,
                        ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ParticleLayer extends StatelessWidget {
  const _ParticleLayer();

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: List.generate(
        24,
        (index) {
          final random = Random(
            index,
          );

          return Positioned(
            left: random.nextDouble() *
                MediaQuery.of(
                  context,
                ).size.width,
            top: random.nextDouble() *
                MediaQuery.of(
                  context,
                ).size.height,
            child: Container(
              height: random.nextDouble() * 8,
              width: random.nextDouble() * 8,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white24,
              ),
            )
                .animate(
                  onPlay: (c) => c.repeat(
                    reverse: true,
                  ),
                )
                .moveY(
                  duration: Duration(
                    seconds: 3 +
                        random.nextInt(
                          4,
                        ),
                  ),
                  begin: 0,
                  end: -25,
                ),
          );
        },
      ),
    );
  }
}
