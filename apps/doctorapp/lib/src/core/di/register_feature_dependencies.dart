import 'package:clinical_records/clinical_records.dart';
import 'package:prescriptions/prescriptions.dart';
import 'package:reports/reports.dart';
import 'package:appointments/appointments.dart';
import 'package:messaging/messaging.dart';
import 'package:video_consultation/video_consultation.dart';
import 'package:notifications/notifications.dart';
import 'package:doctorapp/src/features/dashboard/dashboard.dart';
import 'package:doctorapp/src/features/patients/patients.dart';
import 'package:doctorapp/src/features/patient_workspace/patient_workspace.dart';
import 'package:doctorapp/src/features/cgm_review/cgm_review.dart';
import 'package:doctorapp/src/features/diagnosis/diagnosis.dart';
import 'package:doctorapp/src/features/consultations/consultations.dart';
import 'package:doctorapp/src/features/follow_ups/follow_ups.dart';
import 'package:doctorapp/src/features/settings/settings.dart';

import 'injection_container.dart';

/// Registers feature-level repositories, use cases and view models.
void registerFeatureDependencies() {
  // Shared feature: clinical_records.
  getIt
    ..registerLazySingleton<ClinicalRecordsRepository>(
      () => ClinicalRecordsRepositoryImpl(
        remote: const ClinicalRecordsRemoteDatasourceImpl(),
        local: ClinicalRecordsLocalDatasourceImpl(),
      ),
    )
    ..registerLazySingleton<GetClinicalRecords>(
      () => GetClinicalRecords(getIt<ClinicalRecordsRepository>()),
    )
    ..registerLazySingleton<SaveClinicalRecord>(
      () => SaveClinicalRecord(getIt<ClinicalRecordsRepository>()),
    )
    ..registerFactory<ClinicalRecordsCubit>(
      () =>
          ClinicalRecordsCubit(repository: getIt<ClinicalRecordsRepository>()),
    );

  // Shared feature: prescriptions.
  getIt
    ..registerLazySingleton<PrescriptionsRepository>(
      () => PrescriptionsRepositoryImpl(
        remote: const PrescriptionsRemoteDatasourceImpl(),
        local: PrescriptionsLocalDatasourceImpl(),
      ),
    )
    ..registerLazySingleton<GetPrescriptions>(
      () => GetPrescriptions(getIt<PrescriptionsRepository>()),
    )
    ..registerLazySingleton<IssuePrescription>(
      () => IssuePrescription(getIt<PrescriptionsRepository>()),
    )
    ..registerFactory<PrescriptionsCubit>(
      () => PrescriptionsCubit(repository: getIt<PrescriptionsRepository>()),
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

  // App feature: patients.
  getIt
    ..registerLazySingleton<PatientsRepository>(
      () => PatientsRepositoryImpl(
        remote: const PatientsRemoteDatasourceImpl(),
      ),
    )
    ..registerLazySingleton<GetPatientSummaries>(
      () => GetPatientSummaries(getIt<PatientsRepository>()),
    )
    ..registerLazySingleton<EnrollPatient>(
      () => EnrollPatient(getIt<PatientsRepository>()),
    )
    ..registerFactory<PatientsCubit>(
      () => PatientsCubit(repository: getIt<PatientsRepository>()),
    );

  // App feature: patient_workspace.
  getIt
    ..registerLazySingleton<PatientWorkspaceRepository>(
      () => PatientWorkspaceRepositoryImpl(
        remote: const PatientWorkspaceRemoteDatasourceImpl(),
      ),
    )
    ..registerLazySingleton<GetPatientWorkspaces>(
      () => GetPatientWorkspaces(getIt<PatientWorkspaceRepository>()),
    )
    ..registerLazySingleton<SavePatientWorkspace>(
      () => SavePatientWorkspace(getIt<PatientWorkspaceRepository>()),
    )
    ..registerFactory<PatientWorkspaceCubit>(
      () => PatientWorkspaceCubit(
          repository: getIt<PatientWorkspaceRepository>()),
    );

  // App feature: cgm_review.
  getIt
    ..registerLazySingleton<CgmReviewRepository>(
      () => CgmReviewRepositoryImpl(
        remote: const CgmReviewRemoteDatasourceImpl(),
      ),
    )
    ..registerLazySingleton<GetCgmReviewReports>(
      () => GetCgmReviewReports(getIt<CgmReviewRepository>()),
    )
    ..registerLazySingleton<SaveCgmReviewReport>(
      () => SaveCgmReviewReport(getIt<CgmReviewRepository>()),
    )
    ..registerFactory<CgmReviewCubit>(
      () => CgmReviewCubit(repository: getIt<CgmReviewRepository>()),
    );

  // App feature: diagnosis.
  getIt
    ..registerLazySingleton<DiagnosisRepository>(
      () => DiagnosisRepositoryImpl(
        remote: const DiagnosisRemoteDatasourceImpl(),
      ),
    )
    ..registerLazySingleton<GetDiagnosisRecords>(
      () => GetDiagnosisRecords(getIt<DiagnosisRepository>()),
    )
    ..registerLazySingleton<SaveDiagnosisRecord>(
      () => SaveDiagnosisRecord(getIt<DiagnosisRepository>()),
    )
    ..registerFactory<DiagnosisCubit>(
      () => DiagnosisCubit(repository: getIt<DiagnosisRepository>()),
    );

  // App feature: consultations.
  getIt
    ..registerLazySingleton<ConsultationsRepository>(
      () => ConsultationsRepositoryImpl(
        remote: const ConsultationsRemoteDatasourceImpl(),
      ),
    )
    ..registerLazySingleton<GetConsultationRecords>(
      () => GetConsultationRecords(getIt<ConsultationsRepository>()),
    )
    ..registerLazySingleton<ScheduleConsultation>(
      () => ScheduleConsultation(getIt<ConsultationsRepository>()),
    )
    ..registerFactory<ConsultationsCubit>(
      () => ConsultationsCubit(repository: getIt<ConsultationsRepository>()),
    );

  // App feature: follow_ups.
  getIt
    ..registerLazySingleton<FollowUpsRepository>(
      () => FollowUpsRepositoryImpl(
        remote: const FollowUpsRemoteDatasourceImpl(),
      ),
    )
    ..registerLazySingleton<GetFollowUpTasks>(
      () => GetFollowUpTasks(getIt<FollowUpsRepository>()),
    )
    ..registerLazySingleton<CompleteFollowUpTask>(
      () => CompleteFollowUpTask(getIt<FollowUpsRepository>()),
    )
    ..registerFactory<FollowUpsCubit>(
      () => FollowUpsCubit(repository: getIt<FollowUpsRepository>()),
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
