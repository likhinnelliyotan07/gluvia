import 'package:patient_management/patient_management.dart';
import 'package:meal_plans/meal_plans.dart';
import 'package:workout_plans/workout_plans.dart';
import 'package:appointments/appointments.dart';
import 'package:messaging/messaging.dart';
import 'package:video_consultation/video_consultation.dart';
import 'package:notifications/notifications.dart';
import 'package:coachapp/src/features/dashboard/dashboard.dart';
import 'package:coachapp/src/features/admin/user_management/user_management.dart';
import 'package:coachapp/src/features/admin/doctor_management/doctor_management.dart';
import 'package:coachapp/src/features/admin/coach_management/coach_management.dart';
import 'package:coachapp/src/features/admin/assignments/assignments.dart';
import 'package:coachapp/src/features/admin/device_integrations/device_integrations.dart';
import 'package:coachapp/src/features/admin/reports/reports.dart';
import 'package:coachapp/src/features/admin/audit/audit.dart';
import 'package:coachapp/src/features/health_coach/assessments/assessments.dart';
import 'package:coachapp/src/features/health_coach/health_goals/health_goals.dart';
import 'package:coachapp/src/features/health_coach/care_plans/care_plans.dart';
import 'package:coachapp/src/features/diet_coach/food_catalogue/food_catalogue.dart';
import 'package:coachapp/src/features/diet_coach/nutrition/nutrition.dart';
import 'package:coachapp/src/features/diet_coach/food_diary/food_diary.dart';
import 'package:coachapp/src/features/fitness_coach/exercise_library/exercise_library.dart';
import 'package:coachapp/src/features/fitness_coach/activity_tracking/activity_tracking.dart';
import 'package:coachapp/src/features/settings/settings.dart';

import 'injection_container.dart';

/// Registers feature-level repositories, use cases and view models.
void registerFeatureDependencies() {
  // Shared feature: patient_management.
  getIt
    ..registerLazySingleton<PatientManagementRepository>(
      () => PatientManagementRepositoryImpl(
        remote: const PatientManagementRemoteDatasourceImpl(),
        local: PatientManagementLocalDatasourceImpl(),
      ),
    )
    ..registerLazySingleton<GetPatientProfiles>(
      () => GetPatientProfiles(getIt<PatientManagementRepository>()),
    )
    ..registerLazySingleton<SavePatientProfile>(
      () => SavePatientProfile(getIt<PatientManagementRepository>()),
    )
    ..registerFactory<PatientManagementCubit>(
      () => PatientManagementCubit(
          repository: getIt<PatientManagementRepository>()),
    );

  // Shared feature: meal_plans.
  getIt
    ..registerLazySingleton<MealPlansRepository>(
      () => MealPlansRepositoryImpl(
        remote: const MealPlansRemoteDatasourceImpl(),
        local: MealPlansLocalDatasourceImpl(),
      ),
    )
    ..registerLazySingleton<GetMealPlans>(
      () => GetMealPlans(getIt<MealPlansRepository>()),
    )
    ..registerLazySingleton<CreateMealPlan>(
      () => CreateMealPlan(getIt<MealPlansRepository>()),
    )
    ..registerFactory<MealPlansCubit>(
      () => MealPlansCubit(repository: getIt<MealPlansRepository>()),
    );

  // Shared feature: workout_plans.
  getIt
    ..registerLazySingleton<WorkoutPlansRepository>(
      () => WorkoutPlansRepositoryImpl(
        remote: const WorkoutPlansRemoteDatasourceImpl(),
        local: WorkoutPlansLocalDatasourceImpl(),
      ),
    )
    ..registerLazySingleton<GetWorkoutPlans>(
      () => GetWorkoutPlans(getIt<WorkoutPlansRepository>()),
    )
    ..registerLazySingleton<CreateWorkoutPlan>(
      () => CreateWorkoutPlan(getIt<WorkoutPlansRepository>()),
    )
    ..registerFactory<WorkoutPlansCubit>(
      () => WorkoutPlansCubit(repository: getIt<WorkoutPlansRepository>()),
    );

  // Shared feature: appointments.
  getIt
    ..registerLazySingleton<AppointmentsRepository>(
      () => AppointmentsRepositoryImpl(
        remote: const AppointmentsRemoteDatasourceImpl(),
        local: AppointmentsLocalDatasourceImpl(),
      ),
    )
    ..registerLazySingleton<GetAppointments>(
      () => GetAppointments(getIt<AppointmentsRepository>()),
    )
    ..registerLazySingleton<BookAppointment>(
      () => BookAppointment(getIt<AppointmentsRepository>()),
    )
    ..registerFactory<AppointmentsCubit>(
      () => AppointmentsCubit(repository: getIt<AppointmentsRepository>()),
    );

  // Shared feature: messaging.
  getIt
    ..registerLazySingleton<MessagingRepository>(
      () => MessagingRepositoryImpl(
        remote: const MessagingRemoteDatasourceImpl(),
        local: MessagingLocalDatasourceImpl(),
      ),
    )
    ..registerLazySingleton<GetMessages>(
      () => GetMessages(getIt<MessagingRepository>()),
    )
    ..registerLazySingleton<SendMessage>(
      () => SendMessage(getIt<MessagingRepository>()),
    )
    ..registerFactory<MessagingCubit>(
      () => MessagingCubit(repository: getIt<MessagingRepository>()),
    );

  // Shared feature: video_consultation.
  getIt
    ..registerLazySingleton<VideoConsultationRepository>(
      () => VideoConsultationRepositoryImpl(
        remote: const VideoConsultationRemoteDatasourceImpl(),
        local: VideoConsultationLocalDatasourceImpl(),
      ),
    )
    ..registerLazySingleton<GetConsultationCalls>(
      () => GetConsultationCalls(getIt<VideoConsultationRepository>()),
    )
    ..registerLazySingleton<StartConsultationCall>(
      () => StartConsultationCall(getIt<VideoConsultationRepository>()),
    )
    ..registerFactory<VideoConsultationCubit>(
      () => VideoConsultationCubit(
          repository: getIt<VideoConsultationRepository>()),
    );

  // Shared feature: notifications.
  getIt
    ..registerLazySingleton<NotificationsRepository>(
      () => NotificationsRepositoryImpl(
        remote: const NotificationsRemoteDatasourceImpl(),
        local: NotificationsLocalDatasourceImpl(),
      ),
    )
    ..registerLazySingleton<GetNotifications>(
      () => GetNotifications(getIt<NotificationsRepository>()),
    )
    ..registerLazySingleton<MarkNotificationRead>(
      () => MarkNotificationRead(getIt<NotificationsRepository>()),
    )
    ..registerFactory<NotificationsCubit>(
      () => NotificationsCubit(repository: getIt<NotificationsRepository>()),
    );

  // App feature: dashboard.
  getIt
    ..registerLazySingleton<DashboardRepository>(
      () => DashboardRepositoryImpl(
        remote: const DashboardRemoteDatasourceImpl(),
      ),
    )
    ..registerLazySingleton<GetDashboardMetrics>(
      () => GetDashboardMetrics(getIt<DashboardRepository>()),
    )
    ..registerLazySingleton<RefreshDashboardMetrics>(
      () => RefreshDashboardMetrics(getIt<DashboardRepository>()),
    )
    ..registerFactory<DashboardCubit>(
      () => DashboardCubit(repository: getIt<DashboardRepository>()),
    );

  // App feature: admin/user_management.
  getIt
    ..registerLazySingleton<UserManagementRepository>(
      () => UserManagementRepositoryImpl(
        remote: const UserManagementRemoteDatasourceImpl(),
      ),
    )
    ..registerLazySingleton<GetManagedUsers>(
      () => GetManagedUsers(getIt<UserManagementRepository>()),
    )
    ..registerLazySingleton<UpdateManagedUser>(
      () => UpdateManagedUser(getIt<UserManagementRepository>()),
    )
    ..registerFactory<UserManagementCubit>(
      () => UserManagementCubit(repository: getIt<UserManagementRepository>()),
    );

  // App feature: admin/doctor_management.
  getIt
    ..registerLazySingleton<DoctorManagementRepository>(
      () => DoctorManagementRepositoryImpl(
        remote: const DoctorManagementRemoteDatasourceImpl(),
      ),
    )
    ..registerLazySingleton<GetManagedDoctors>(
      () => GetManagedDoctors(getIt<DoctorManagementRepository>()),
    )
    ..registerLazySingleton<UpdateManagedDoctor>(
      () => UpdateManagedDoctor(getIt<DoctorManagementRepository>()),
    )
    ..registerFactory<DoctorManagementCubit>(
      () => DoctorManagementCubit(
          repository: getIt<DoctorManagementRepository>()),
    );

  // App feature: admin/coach_management.
  getIt
    ..registerLazySingleton<CoachManagementRepository>(
      () => CoachManagementRepositoryImpl(
        remote: const CoachManagementRemoteDatasourceImpl(),
      ),
    )
    ..registerLazySingleton<GetManagedCoaches>(
      () => GetManagedCoaches(getIt<CoachManagementRepository>()),
    )
    ..registerLazySingleton<UpdateManagedCoach>(
      () => UpdateManagedCoach(getIt<CoachManagementRepository>()),
    )
    ..registerFactory<CoachManagementCubit>(
      () =>
          CoachManagementCubit(repository: getIt<CoachManagementRepository>()),
    );

  // App feature: admin/assignments.
  getIt
    ..registerLazySingleton<AssignmentsRepository>(
      () => AssignmentsRepositoryImpl(
        remote: const AssignmentsRemoteDatasourceImpl(),
      ),
    )
    ..registerLazySingleton<GetAssignmentRecords>(
      () => GetAssignmentRecords(getIt<AssignmentsRepository>()),
    )
    ..registerLazySingleton<CreateAssignment>(
      () => CreateAssignment(getIt<AssignmentsRepository>()),
    )
    ..registerFactory<AssignmentsCubit>(
      () => AssignmentsCubit(repository: getIt<AssignmentsRepository>()),
    );

  // App feature: admin/device_integrations.
  getIt
    ..registerLazySingleton<DeviceIntegrationsRepository>(
      () => DeviceIntegrationsRepositoryImpl(
        remote: const DeviceIntegrationsRemoteDatasourceImpl(),
      ),
    )
    ..registerLazySingleton<GetIntegratedDevices>(
      () => GetIntegratedDevices(getIt<DeviceIntegrationsRepository>()),
    )
    ..registerLazySingleton<RegisterIntegratedDevice>(
      () => RegisterIntegratedDevice(getIt<DeviceIntegrationsRepository>()),
    )
    ..registerFactory<DeviceIntegrationsCubit>(
      () => DeviceIntegrationsCubit(
          repository: getIt<DeviceIntegrationsRepository>()),
    );

  // App feature: admin/reports.
  getIt
    ..registerLazySingleton<ReportsRepository>(
      () => ReportsRepositoryImpl(
        remote: const ReportsRemoteDatasourceImpl(),
      ),
    )
    ..registerLazySingleton<GetPlatformReports>(
      () => GetPlatformReports(getIt<ReportsRepository>()),
    )
    ..registerLazySingleton<ExportPlatformReport>(
      () => ExportPlatformReport(getIt<ReportsRepository>()),
    )
    ..registerFactory<ReportsCubit>(
      () => ReportsCubit(repository: getIt<ReportsRepository>()),
    );

  // App feature: admin/audit.
  getIt
    ..registerLazySingleton<AuditRepository>(
      () => AuditRepositoryImpl(
        remote: const AuditRemoteDatasourceImpl(),
      ),
    )
    ..registerLazySingleton<GetAuditEvents>(
      () => GetAuditEvents(getIt<AuditRepository>()),
    )
    ..registerLazySingleton<ExportAuditEvent>(
      () => ExportAuditEvent(getIt<AuditRepository>()),
    )
    ..registerFactory<AuditCubit>(
      () => AuditCubit(repository: getIt<AuditRepository>()),
    );

  // App feature: health_coach/assessments.
  getIt
    ..registerLazySingleton<AssessmentsRepository>(
      () => AssessmentsRepositoryImpl(
        remote: const AssessmentsRemoteDatasourceImpl(),
      ),
    )
    ..registerLazySingleton<GetAssessmentRecords>(
      () => GetAssessmentRecords(getIt<AssessmentsRepository>()),
    )
    ..registerLazySingleton<SaveAssessmentRecord>(
      () => SaveAssessmentRecord(getIt<AssessmentsRepository>()),
    )
    ..registerFactory<AssessmentsCubit>(
      () => AssessmentsCubit(repository: getIt<AssessmentsRepository>()),
    );

  // App feature: health_coach/health_goals.
  getIt
    ..registerLazySingleton<HealthGoalsRepository>(
      () => HealthGoalsRepositoryImpl(
        remote: const HealthGoalsRemoteDatasourceImpl(),
      ),
    )
    ..registerLazySingleton<GetHealthGoals>(
      () => GetHealthGoals(getIt<HealthGoalsRepository>()),
    )
    ..registerLazySingleton<SaveHealthGoal>(
      () => SaveHealthGoal(getIt<HealthGoalsRepository>()),
    )
    ..registerFactory<HealthGoalsCubit>(
      () => HealthGoalsCubit(repository: getIt<HealthGoalsRepository>()),
    );

  // App feature: health_coach/care_plans.
  getIt
    ..registerLazySingleton<CarePlansRepository>(
      () => CarePlansRepositoryImpl(
        remote: const CarePlansRemoteDatasourceImpl(),
      ),
    )
    ..registerLazySingleton<GetCarePlans>(
      () => GetCarePlans(getIt<CarePlansRepository>()),
    )
    ..registerLazySingleton<SaveCarePlan>(
      () => SaveCarePlan(getIt<CarePlansRepository>()),
    )
    ..registerFactory<CarePlansCubit>(
      () => CarePlansCubit(repository: getIt<CarePlansRepository>()),
    );

  // App feature: diet_coach/food_catalogue.
  getIt
    ..registerLazySingleton<FoodCatalogueRepository>(
      () => FoodCatalogueRepositoryImpl(
        remote: const FoodCatalogueRemoteDatasourceImpl(),
      ),
    )
    ..registerLazySingleton<GetFoodCatalogItems>(
      () => GetFoodCatalogItems(getIt<FoodCatalogueRepository>()),
    )
    ..registerLazySingleton<SaveFoodCatalogItem>(
      () => SaveFoodCatalogItem(getIt<FoodCatalogueRepository>()),
    )
    ..registerFactory<FoodCatalogueCubit>(
      () => FoodCatalogueCubit(repository: getIt<FoodCatalogueRepository>()),
    );

  // App feature: diet_coach/nutrition.
  getIt
    ..registerLazySingleton<NutritionRepository>(
      () => NutritionRepositoryImpl(
        remote: const NutritionRemoteDatasourceImpl(),
      ),
    )
    ..registerLazySingleton<GetNutritionSummaries>(
      () => GetNutritionSummaries(getIt<NutritionRepository>()),
    )
    ..registerLazySingleton<SaveNutritionSummary>(
      () => SaveNutritionSummary(getIt<NutritionRepository>()),
    )
    ..registerFactory<NutritionCubit>(
      () => NutritionCubit(repository: getIt<NutritionRepository>()),
    );

  // App feature: diet_coach/food_diary.
  getIt
    ..registerLazySingleton<FoodDiaryRepository>(
      () => FoodDiaryRepositoryImpl(
        remote: const FoodDiaryRemoteDatasourceImpl(),
      ),
    )
    ..registerLazySingleton<GetFoodDiaryEntries>(
      () => GetFoodDiaryEntries(getIt<FoodDiaryRepository>()),
    )
    ..registerLazySingleton<SaveFoodDiaryEntry>(
      () => SaveFoodDiaryEntry(getIt<FoodDiaryRepository>()),
    )
    ..registerFactory<FoodDiaryCubit>(
      () => FoodDiaryCubit(repository: getIt<FoodDiaryRepository>()),
    );

  // App feature: fitness_coach/exercise_library.
  getIt
    ..registerLazySingleton<ExerciseLibraryRepository>(
      () => ExerciseLibraryRepositoryImpl(
        remote: const ExerciseLibraryRemoteDatasourceImpl(),
      ),
    )
    ..registerLazySingleton<GetLibraryExercises>(
      () => GetLibraryExercises(getIt<ExerciseLibraryRepository>()),
    )
    ..registerLazySingleton<SaveLibraryExercise>(
      () => SaveLibraryExercise(getIt<ExerciseLibraryRepository>()),
    )
    ..registerFactory<ExerciseLibraryCubit>(
      () =>
          ExerciseLibraryCubit(repository: getIt<ExerciseLibraryRepository>()),
    );

  // App feature: fitness_coach/activity_tracking.
  getIt
    ..registerLazySingleton<ActivityTrackingRepository>(
      () => ActivityTrackingRepositoryImpl(
        remote: const ActivityTrackingRemoteDatasourceImpl(),
      ),
    )
    ..registerLazySingleton<GetActivitySummaries>(
      () => GetActivitySummaries(getIt<ActivityTrackingRepository>()),
    )
    ..registerLazySingleton<SaveActivitySummary>(
      () => SaveActivitySummary(getIt<ActivityTrackingRepository>()),
    )
    ..registerFactory<ActivityTrackingCubit>(
      () => ActivityTrackingCubit(
          repository: getIt<ActivityTrackingRepository>()),
    );

  // App feature: settings.
  getIt
    ..registerLazySingleton<SettingsRepository>(
      () => SettingsRepositoryImpl(
        remote: const SettingsRemoteDatasourceImpl(),
      ),
    )
    ..registerLazySingleton<GetUserPreferences>(
      () => GetUserPreferences(getIt<SettingsRepository>()),
    )
    ..registerLazySingleton<UpdateUserPreferences>(
      () => UpdateUserPreferences(getIt<SettingsRepository>()),
    )
    ..registerFactory<SettingsCubit>(
      () => SettingsCubit(repository: getIt<SettingsRepository>()),
    );
}
