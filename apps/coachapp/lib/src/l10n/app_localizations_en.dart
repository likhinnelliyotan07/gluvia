// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'Gluvia Care';

  @override
  String get commonLoading => 'Loading…';

  @override
  String get commonErrorTitle => 'Something went wrong';

  @override
  String get commonRetry => 'Retry';

  @override
  String get commonSave => 'Save';

  @override
  String get commonCancel => 'Cancel';

  @override
  String get commonConfirm => 'Confirm';

  @override
  String get commonOk => 'OK';

  @override
  String get commonDelete => 'Delete';

  @override
  String get commonEmptyTitle => 'Nothing here yet';

  @override
  String get commonEmptyMessage =>
      'Content will appear once data becomes available.';

  @override
  String get commonLogout => 'Sign out';

  @override
  String get loginTitle => 'Sign in';

  @override
  String get loginSubtitle => 'Welcome back to Gluvia Care.';

  @override
  String get loginEmailLabel => 'Email';

  @override
  String get loginPasswordLabel => 'Password';

  @override
  String get loginSubmitButton => 'Sign in';

  @override
  String get dashboardTitle => 'Dashboard';

  @override
  String dashboardGreeting(Object name) {
    return 'Welcome, $name';
  }

  @override
  String get glucoseLatestReading => 'Latest glucose';

  @override
  String get glucoseHistory => 'Glucose history';

  @override
  String get glucoseUnitLabel => 'mg/dL';

  @override
  String get appointmentsUpcoming => 'Upcoming appointments';

  @override
  String get appointmentsEmpty => 'No appointments scheduled.';

  @override
  String get profileTitle => 'Profile';

  @override
  String get profileEditButton => 'Edit profile';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get featureAuthenticationTitle => 'Sign in';

  @override
  String get featureDashboardTitle => 'Dashboard';

  @override
  String get featureAdminUserManagementTitle => 'User Management';

  @override
  String get featureAdminDoctorManagementTitle => 'Doctor Management';

  @override
  String get featureAdminCoachManagementTitle => 'Coach Management';

  @override
  String get featureAdminAssignmentsTitle => 'Assignments';

  @override
  String get featureAdminDeviceIntegrationsTitle => 'Device Integrations';

  @override
  String get featureAdminReportsTitle => 'Platform Reports';

  @override
  String get featureAdminAuditTitle => 'Audit Log';

  @override
  String get featureHealthCoachAssessmentsTitle => 'Assessments';

  @override
  String get featureHealthCoachHealthGoalsTitle => 'Health Goals';

  @override
  String get featureHealthCoachCarePlansTitle => 'Care Plans';

  @override
  String get featureDietCoachFoodCatalogueTitle => 'Food Catalogue';

  @override
  String get featureDietCoachNutritionTitle => 'Nutrition';

  @override
  String get featureDietCoachFoodDiaryTitle => 'Food Diary';

  @override
  String get featureFitnessCoachExerciseLibraryTitle => 'Exercise Library';

  @override
  String get featureFitnessCoachActivityTrackingTitle => 'Activity Tracking';

  @override
  String get featureSettingsTitle => 'Settings';

  @override
  String get featureAdminPatientManagementTitle => 'Patient Management';

  @override
  String get featureHealthCoachPatientsTitle => 'Patients';

  @override
  String get featureDietCoachPatientsTitle => 'Patients';

  @override
  String get featureDietCoachMealPlansTitle => 'Meal Plans';

  @override
  String get featureFitnessCoachPatientsTitle => 'Patients';

  @override
  String get featureFitnessCoachWorkoutPlansTitle => 'Workout Plans';

  @override
  String get featureAppointmentsTitle => 'Appointments';

  @override
  String get featureMessagingTitle => 'Messages';

  @override
  String get featureVideoConsultationTitle => 'Video Consultation';

  @override
  String get featureNotificationsTitle => 'Notifications';

  @override
  String get signupSubtitle => 'Join Gluvia Care.';

  @override
  String get loginCreateAccount => 'New here? Create an account';

  @override
  String get signupTitle => 'Create account';

  @override
  String get signupNameLabel => 'Name';

  @override
  String get signupEmailLabel => 'Email';

  @override
  String get signupPasswordLabel => 'Password';

  @override
  String get signupSubmitButton => 'Sign up';

  @override
  String get signupConfirmationPending =>
      'Check your email to confirm your account.';

  @override
  String get signupSignInLink => 'Already have an account? Sign in';
}
