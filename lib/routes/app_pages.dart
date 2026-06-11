import 'package:devtree_ai/routes/app_routes.dart';
import 'package:devtree_ai/views/analytics/analytics_view.dart';
import 'package:devtree_ai/views/generator/generator_view.dart';
import 'package:devtree_ai/views/home/home_view.dart';
import 'package:devtree_ai/views/insight/insight_view.dart';
import 'package:devtree_ai/views/node_details/node_details_view.dart';
import 'package:devtree_ai/views/onboarding/onboarding_view.dart';
import 'package:devtree_ai/views/profile/profile_view.dart';
import 'package:devtree_ai/views/skill_tree/skill_tree_view.dart';
import 'package:devtree_ai/views/splash/splash_view.dart';
import 'package:get/get.dart';

class AppPages {
  static const initial = AppRoutes.splash;

  static final routes = <GetPage>[
    GetPage(
      name: AppRoutes.splash,
      page: () => const SplashView(),
    ),
    GetPage(
      name: AppRoutes.onboarding,
      page: () => const OnboardingView(),
    ),
    GetPage(
      name: AppRoutes.home,
      page: () => const HomeView(),
    ),
    GetPage(
      name: AppRoutes.generator,
      page: () => const GeneratorView(),
    ),
    GetPage(
      name: AppRoutes.skillTree,
      page: () => const SkillTreeView(),
    ),
    GetPage(
      name: AppRoutes.nodeDetails,
      page: () => const NodeDetailsView(),
    ),
    GetPage(
      name: AppRoutes.analytics,
      page: () => const AnalyticsView(),
    ),
    GetPage(
      name: AppRoutes.insights,
      page: () => const InsightsView(),
    ),
    GetPage(
      name: AppRoutes.profile,
      page: () => const ProfileView(),
    ),
  ];
}
