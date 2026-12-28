import 'package:go_router/go_router.dart';
import 'package:glauth/glauth.dart';
import 'package:glconstants/glconstants.dart';

import '../core/di/injection_container.dart';
import '../core/routing/go_router_auth_refresh.dart';
import '../core/routing/route_guard.dart';
import '../features/authentication/authentication.dart';
import '../features/dashboard/dashboard.dart';
import '../features/splash/presentation/view/splash_page.dart';
import '../features/patients/patients.dart';
import '../features/patient_workspace/patient_workspace.dart';
import '../features/cgm_review/cgm_review.dart';
import '../features/diagnosis/diagnosis.dart';
import '../features/consultations/consultations.dart';
import '../features/follow_ups/follow_ups.dart';
import '../features/settings/settings.dart';
import '../features/clinical_records/clinical_records.dart';
import '../features/prescriptions/prescriptions.dart';
import '../features/glucose_reports/glucose_reports.dart';
import '../features/appointments/appointments.dart';
import '../features/messaging/messaging.dart';
import '../features/video_consultation/video_consultation.dart';
import '../features/notifications/notifications.dart';
import '../shell/navigation/app_shell.dart';

/// Navigation graph for Gluvia Clinical.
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
                name: 'patients',
                builder: (context, state) => const PatientsPage(),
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
        path: '/patient-workspace',
        name: 'patient_workspace',
        builder: (context, state) => const PatientWorkspacePage(),
      ),
      GoRoute(
        path: '/cgm-review',
        name: 'cgm_review',
        builder: (context, state) => const CgmReviewPage(),
      ),
      GoRoute(
        path: '/diagnosis',
        name: 'diagnosis',
        builder: (context, state) => const DiagnosisPage(),
      ),
      GoRoute(
        path: '/consultations',
        name: 'consultations',
        builder: (context, state) => const ConsultationsPage(),
      ),
      GoRoute(
        path: '/follow-ups',
        name: 'follow_ups',
        builder: (context, state) => const FollowUpsPage(),
      ),
      GoRoute(
        path: '/clinical-records',
        name: 'clinical_records',
        builder: (context, state) => const ClinicalRecordsPage(),
      ),
      GoRoute(
        path: '/prescriptions',
        name: 'prescriptions',
        builder: (context, state) => const PrescriptionsPage(),
      ),
      GoRoute(
        path: '/glucose-reports',
        name: 'glucose_reports',
        builder: (context, state) => const GlucoseReportsPage(),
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
