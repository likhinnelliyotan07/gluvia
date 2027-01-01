import 'package:cgm/cgm.dart';
import 'package:reports/reports.dart';
import 'package:health_tracking/health_tracking.dart';
import 'package:appointments/appointments.dart';
import 'package:health_plans/health_plans.dart';
import 'package:meal_plans/meal_plans.dart';
import 'package:workout_plans/workout_plans.dart';
import 'package:messaging/messaging.dart';
import 'package:video_consultation/video_consultation.dart';
import 'package:notifications/notifications.dart';
import 'package:patientapp/src/features/dashboard/dashboard.dart';
import 'package:patientapp/src/features/onboarding/onboarding.dart';
import 'package:patientapp/src/features/care_team/care_team.dart';
import 'package:patientapp/src/features/food_diary/food_diary.dart';
import 'package:patientapp/src/features/activity_tracking/activity_tracking.dart';
import 'package:patientapp/src/features/profile/profile.dart';
import 'package:patientapp/src/features/settings/settings.dart';
import 'package:supabase_integration/supabase_integration.dart';

import '../routing/onboarding_status_controller.dart';
import 'injection_container.dart';

/// Registers feature-level repositories, use cases and view models.
void registerFeatureDependencies() {
  // Shared feature: cgm.
  getIt
    ..registerLazySingleton<CgmRepository>(
      () => CgmRepositoryImpl(
        remote: const CgmRemoteDatasourceImpl(),
        local: CgmLocalDatasourceImpl(),
      ),
    )
    ..registerLazySingleton<GetLatestGlucose>(
      () => GetLatestGlucose(getIt<CgmRepository>()),
    )
    ..registerLazySingleton<GetGlucoseHistory>(
      () => GetGlucoseHistory(getIt<CgmRepository>()),
    )
    ..registerLazySingleton<ConnectCgmDevice>(
      () => ConnectCgmDevice(getIt<CgmRepository>()),
    )
    ..registerFactory<CgmCubit>(
      () => CgmCubit(repository: getIt<CgmRepository>()),
    );

  // Shared feature: reports.
  getIt
    ..registerLazySingleton<ReportsRepository>(
      () => ReportsRepositoryImpl(
        remote: const ReportsRemoteDatasourceImpl(),
        local: ReportsLocalDatasourceImpl(),
      ),
    )
    ..registerLazySingleton<GetReports>(
      () => GetReports(getIt<ReportsRepository>()),
    )
    ..registerLazySingleton<ExportReport>(
      () => ExportReport(getIt<ReportsRepository>()),
    )
    ..registerFactory<ReportsCubit>(
      () => ReportsCubit(repository: getIt<ReportsRepository>()),
    );

  // Shared feature: health_tracking.
  getIt
    ..registerLazySingleton<HealthTrackingRepository>(
      () => HealthTrackingRepositoryImpl(
        remote: const HealthTrackingRemoteDatasourceImpl(),
        local: HealthTrackingLocalDatasourceImpl(),
      ),
    )
    ..registerLazySingleton<GetHealthMetrics>(
      () => GetHealthMetrics(getIt<HealthTrackingRepository>()),
    )
    ..registerLazySingleton<RecordHealthMetric>(
      () => RecordHealthMetric(getIt<HealthTrackingRepository>()),
    )
    ..registerFactory<HealthTrackingCubit>(
      () => HealthTrackingCubit(repository: getIt<HealthTrackingRepository>()),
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

  // Shared feature: health_plans.
  getIt
    ..registerLazySingleton<HealthPlansRepository>(
      () => HealthPlansRepositoryImpl(
        remote: const HealthPlansRemoteDatasourceImpl(),
        local: HealthPlansLocalDatasourceImpl(),
      ),
    )
    ..registerLazySingleton<GetHealthPlans>(
      () => GetHealthPlans(getIt<HealthPlansRepository>()),
    )
    ..registerLazySingleton<CreateHealthPlan>(
      () => CreateHealthPlan(getIt<HealthPlansRepository>()),
    )
    ..registerFactory<HealthPlansCubit>(
      () => HealthPlansCubit(repository: getIt<HealthPlansRepository>()),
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
        remote: DashboardRemoteDatasourceImpl(
          gateway: SupabaseTableGateway(
            clientProvider: getIt<SupabaseClientProvider>(),
          ),
        ),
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

  // App feature: onboarding.
  getIt
    ..registerLazySingleton<OnboardingRepository>(
      () => OnboardingRepositoryImpl(
        remote: OnboardingRemoteDatasourceImpl(
          gateway: SupabaseTableGateway(
            clientProvider: getIt<SupabaseClientProvider>(),
          ),
        ),
      ),
    )
    ..registerLazySingleton<GetOnboardingOptions>(
      () => GetOnboardingOptions(getIt<OnboardingRepository>()),
    )
    ..registerLazySingleton<SubmitOnboarding>(
      () => SubmitOnboarding(getIt<OnboardingRepository>()),
    )
    ..registerFactory<OnboardingCubit>(
      () => OnboardingCubit(
        getOnboardingOptions: getIt<GetOnboardingOptions>(),
        submitOnboarding: getIt<SubmitOnboarding>(),
        uploadAvatar: getIt<OnboardingRepository>().uploadAvatar,
      ),
    )
    ..registerLazySingleton<OnboardingStatusController>(
      () => OnboardingStatusController(
        repository: getIt<OnboardingRepository>(),
      ),
    );

  // App feature: care_team.
  getIt
    ..registerLazySingleton<CareTeamRepository>(
      () => CareTeamRepositoryImpl(
        remote: const CareTeamRemoteDatasourceImpl(),
      ),
    )
    ..registerLazySingleton<GetCareTeamMembers>(
      () => GetCareTeamMembers(getIt<CareTeamRepository>()),
    )
    ..registerLazySingleton<UpdateCareTeamMember>(
      () => UpdateCareTeamMember(getIt<CareTeamRepository>()),
    )
    ..registerFactory<CareTeamCubit>(
      () => CareTeamCubit(repository: getIt<CareTeamRepository>()),
    );

  // App feature: food_diary.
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

  // App feature: activity_tracking.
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

  // App feature: profile.
  getIt
    ..registerLazySingleton<ProfileRepository>(
      () => ProfileRepositoryImpl(
        remote: const ProfileRemoteDatasourceImpl(),
      ),
    )
    ..registerLazySingleton<GetUserProfiles>(
      () => GetUserProfiles(getIt<ProfileRepository>()),
    )
    ..registerLazySingleton<UpdateUserProfile>(
      () => UpdateUserProfile(getIt<ProfileRepository>()),
    )
    ..registerFactory<ProfileCubit>(
      () => ProfileCubit(repository: getIt<ProfileRepository>()),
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
