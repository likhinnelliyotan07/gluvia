import 'package:go_router/go_router.dart';
import 'package:glauth/glauth.dart';
import 'package:glconstants/glconstants.dart';

import '../core/di/injection_container.dart';
import '../core/routing/go_router_auth_refresh.dart';
import '../core/routing/onboarding_status_controller.dart';
import '../core/routing/route_guard.dart';
import '../features/authentication/authentication.dart';
import '../features/dashboard/dashboard.dart';
import '../features/onboarding/onboarding.dart';
import '../features/splash/presentation/view/splash_page.dart';
import '../features/care_team/care_team.dart';
import '../features/food_diary/food_diary.dart';
import '../features/activity_tracking/activity_tracking.dart';
import '../features/profile/profile.dart';
import '../features/settings/settings.dart';
import '../features/cgm/cgm.dart';
import '../features/glucose_reports/glucose_reports.dart';
import '../features/health_tracking/health_tracking.dart';
import '../features/appointments/appointments.dart';
import '../features/health_plans/health_plans.dart';
import '../features/meal_plans/meal_plans.dart';
import '../features/workout_plans/workout_plans.dart';
import '../features/messaging/messaging.dart';
import '../features/video_consultation/video_consultation.dart';
import '../features/notifications/notifications.dart';
import '../shell/navigation/app_shell.dart';

/// Navigation graph for Gluvia Connect.
class AppRouter {
  AppRouter()
      : router = _buildRouter(
          getIt<AuthCubit>(),
          getIt<OnboardingStatusController>(),
        );

  /// The configured router.
  final GoRouter router;
}

GoRouter _buildRouter(
  AuthCubit authCubit,
  OnboardingStatusController onboardingStatus,
) {
  return GoRouter(
    initialLocation: RouteConstants.splashPath,
    refreshListenable: GoRouterAuthRefresh(authCubit.stream, onboardingStatus),
    redirect: (context, state) =>
        AuthRouteGuard(authCubit, onboardingStatus).redirect(context, state),
    routes: [
      GoRoute(
        path: RouteConstants.splashPath,
        name: 'splash',
        builder: (context, state) => const SplashPage(),
      ),
      GoRoute(
        path: RouteConstants.loginPath,
        name: 'login',
        builder: (context, state) => const LoginPage(),
      ),
      GoRoute(
        path: RouteConstants.signupPath,
        name: 'signup',
        builder: (context, state) => const SignupPage(),
      ),
      GoRoute(
        path: RouteConstants.confirmEmailPath,
        name: 'confirm_email',
        builder: (context, state) => EmailConfirmPage(
          email: state.uri.queryParameters['email'] ?? '',
        ),
      ),
      GoRoute(
        path: RouteConstants.onboardingPath,
        name: 'onboarding',
        builder: (context, state) => const OnboardingPage(),
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) =>
            AppShell(navigationShell: navigationShell),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: RouteConstants.homePath,
                name: 'dashboard',
                builder: (context, state) => const DashboardPage(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/home/cgm',
                name: 'cgm',
                builder: (context, state) => const CgmPage(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/home/appointments',
                name: 'appointments',
                builder: (context, state) => const AppointmentsPage(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/home/messaging',
                name: 'messaging',
                builder: (context, state) => const MessagingPage(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/home/profile',
                name: 'profile',
                builder: (context, state) => const ProfilePage(),
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        path: '/care-team',
        name: 'care_team',
        builder: (context, state) => const CareTeamPage(),
      ),
      GoRoute(
        path: '/food-diary',
        name: 'food_diary',
        builder: (context, state) => const FoodDiaryPage(),
      ),
      GoRoute(
        path: '/activity-tracking',
        name: 'activity_tracking',
        builder: (context, state) => const ActivityTrackingPage(),
      ),
      GoRoute(
        path: '/settings',
        name: 'settings',
        builder: (context, state) => const SettingsPage(),
      ),
      GoRoute(
        path: '/glucose-reports',
        name: 'glucose_reports',
        builder: (context, state) => const GlucoseReportsPage(),
      ),
      GoRoute(
        path: '/health-tracking',
        name: 'health_tracking',
        builder: (context, state) => const HealthTrackingPage(),
      ),
      GoRoute(
        path: '/health-plans',
        name: 'health_plans',
        builder: (context, state) => const HealthPlansPage(),
      ),
      GoRoute(
        path: '/meal-plans',
        name: 'meal_plans',
        builder: (context, state) => const MealPlansPage(),
      ),
      GoRoute(
        path: '/workout-plans',
        name: 'workout_plans',
        builder: (context, state) => const WorkoutPlansPage(),
      ),
      GoRoute(
        path: '/video-consultation',
        name: 'video_consultation',
        builder: (context, state) => const VideoConsultationPage(),
      ),
      GoRoute(
        path: '/notifications',
        name: 'notifications',
        builder: (context, state) => const NotificationsPage(),
      ),
    ],
  );
}
