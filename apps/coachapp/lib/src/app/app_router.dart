import 'package:go_router/go_router.dart';
import 'package:glauth/glauth.dart';
import 'package:glconstants/glconstants.dart';

import '../core/di/injection_container.dart';
import '../core/routing/go_router_auth_refresh.dart';
import '../core/routing/route_guard.dart';
import '../features/authentication/authentication.dart';
import '../features/dashboard/dashboard.dart';
import '../features/splash/presentation/view/splash_page.dart';
import '../features/admin/user_management/user_management.dart';
import '../features/admin/doctor_management/doctor_management.dart';
import '../features/admin/coach_management/coach_management.dart';
import '../features/admin/assignments/assignments.dart';
import '../features/admin/device_integrations/device_integrations.dart';
import '../features/admin/reports/reports.dart';
import '../features/admin/audit/audit.dart';
import '../features/health_coach/assessments/assessments.dart';
import '../features/health_coach/health_goals/health_goals.dart';
import '../features/health_coach/care_plans/care_plans.dart';
import '../features/diet_coach/food_catalogue/food_catalogue.dart';
import '../features/diet_coach/nutrition/nutrition.dart';
import '../features/diet_coach/food_diary/food_diary.dart';
import '../features/fitness_coach/exercise_library/exercise_library.dart';
import '../features/fitness_coach/activity_tracking/activity_tracking.dart';
import '../features/settings/settings.dart';
import '../features/admin/patient_management/patient_management.dart';
import '../features/health_coach/patients/patients.dart';
import '../features/diet_coach/patients/patients.dart';
import '../features/diet_coach/meal_plans/meal_plans.dart';
import '../features/fitness_coach/patients/patients.dart';
import '../features/fitness_coach/workout_plans/workout_plans.dart';
import '../features/appointments/appointments.dart';
import '../features/messaging/messaging.dart';
import '../features/video_consultation/video_consultation.dart';
import '../features/notifications/notifications.dart';
import '../shell/navigation/app_shell.dart';

/// Navigation graph for Gluvia Care.
class AppRouter {
  AppRouter() : router = _buildRouter(getIt<AuthCubit>());

  /// The configured router.
  final GoRouter router;
}

GoRouter _buildRouter(AuthCubit authCubit) {
  return GoRouter(
    initialLocation: RouteConstants.splashPath,
    refreshListenable: GoRouterAuthRefresh(authCubit.stream),
    redirect: (context, state) =>
        AuthRouteGuard(authCubit).redirect(context, state),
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
                path: '/home/patients',
                name: 'health_coach_patients',
                builder: (context, state) => const HealthCoachPatientsPage(),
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
                path: '/home/settings',
                name: 'settings',
                builder: (context, state) => const SettingsPage(),
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        path: '/admin/user-management',
        name: 'admin_user_management',
        builder: (context, state) => const UserManagementPage(),
      ),
      GoRoute(
        path: '/admin/doctor-management',
        name: 'admin_doctor_management',
        builder: (context, state) => const DoctorManagementPage(),
      ),
      GoRoute(
        path: '/admin/coach-management',
        name: 'admin_coach_management',
        builder: (context, state) => const CoachManagementPage(),
      ),
      GoRoute(
        path: '/admin/assignments',
        name: 'admin_assignments',
        builder: (context, state) => const AssignmentsPage(),
      ),
      GoRoute(
        path: '/admin/device-integrations',
        name: 'admin_device_integrations',
        builder: (context, state) => const DeviceIntegrationsPage(),
      ),
      GoRoute(
        path: '/admin/reports',
        name: 'admin_reports',
        builder: (context, state) => const ReportsPage(),
      ),
      GoRoute(
        path: '/admin/audit',
        name: 'admin_audit',
        builder: (context, state) => const AuditPage(),
      ),
      GoRoute(
        path: '/health-coach/assessments',
        name: 'health_coach_assessments',
        builder: (context, state) => const AssessmentsPage(),
      ),
      GoRoute(
        path: '/health-coach/health-goals',
        name: 'health_coach_health_goals',
        builder: (context, state) => const HealthGoalsPage(),
      ),
      GoRoute(
        path: '/health-coach/care-plans',
        name: 'health_coach_care_plans',
        builder: (context, state) => const CarePlansPage(),
      ),
      GoRoute(
        path: '/diet-coach/food-catalogue',
        name: 'diet_coach_food_catalogue',
        builder: (context, state) => const FoodCataloguePage(),
      ),
      GoRoute(
        path: '/diet-coach/nutrition',
        name: 'diet_coach_nutrition',
        builder: (context, state) => const NutritionPage(),
      ),
      GoRoute(
        path: '/diet-coach/food-diary',
        name: 'diet_coach_food_diary',
        builder: (context, state) => const FoodDiaryPage(),
      ),
      GoRoute(
        path: '/fitness-coach/exercise-library',
        name: 'fitness_coach_exercise_library',
        builder: (context, state) => const ExerciseLibraryPage(),
      ),
      GoRoute(
        path: '/fitness-coach/activity-tracking',
        name: 'fitness_coach_activity_tracking',
        builder: (context, state) => const ActivityTrackingPage(),
      ),
      GoRoute(
        path: '/admin/patient-management',
        name: 'admin_patient_management',
        builder: (context, state) => const AdminPatientManagementPage(),
      ),
      GoRoute(
        path: '/diet-coach/patients',
        name: 'diet_coach_patients',
        builder: (context, state) => const DietCoachPatientsPage(),
      ),
      GoRoute(
        path: '/diet-coach/meal-plans',
        name: 'diet_coach_meal_plans',
        builder: (context, state) => const DietCoachMealPlansPage(),
      ),
      GoRoute(
        path: '/fitness-coach/patients',
        name: 'fitness_coach_patients',
        builder: (context, state) => const FitnessCoachPatientsPage(),
      ),
      GoRoute(
        path: '/fitness-coach/workout-plans',
        name: 'fitness_coach_workout_plans',
        builder: (context, state) => const FitnessCoachWorkoutPlansPage(),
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
