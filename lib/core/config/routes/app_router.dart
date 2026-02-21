import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pomodoro_app/features/timer/presentation/pages/timer_page.dart';
import 'package:pomodoro_app/features/settings/presentation/pages/settings_page.dart';
import 'package:pomodoro_app/features/statistics/presentation/pages/statistics_page.dart';
import 'package:pomodoro_app/features/onboarding/presentation/pages/onboarding_page.dart';

part 'app_router.gr.dart';

/// AutoRoute configuration for the application
@AutoRouterConfig(
  replaceInRouteName: 'Page,Route',
)
class AppRouter extends RootStackRouter {
  @override
  RouteType get defaultRouteType => RouteType.material();

  @override
  List<AutoRoute> get routes => [
    // Onboarding route - initial route
    AutoRoute(
      page: OnboardingRoute.page,
      initial: true,
      path: '/onboarding',
    ),
    // Main timer route
    AutoRoute(
      page: TimerRoute.page,
      path: '/',
    ),
    // Settings route
    AutoRoute(
      page: SettingsRoute.page,
      path: '/settings',
    ),
    // Statistics route
    AutoRoute(
      page: StatisticsRoute.page,
      path: '/statistics',
    ),
    // Redirect route for unmatched paths
    RedirectRoute(path: '*', redirectTo: '/'),
  ];
}

/// Provider for the app router
final routerProvider = Provider<AppRouter>((ref) {
  return AppRouter();
});
