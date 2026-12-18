// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Malayalam (`ml`).
class AppLocalizationsMl extends AppLocalizations {
  AppLocalizationsMl([String locale = 'ml']) : super(locale);

  @override
  String get appName => 'ഗ്ലൂവിയ കെയർ';

  @override
  String get commonLoading => 'ലോഡിംഗ്…';

  @override
  String get commonErrorTitle => 'എന്തോ പ്രശ്നം സംഭവിച്ചു';

  @override
  String get commonRetry => 'വീണ്ടും ശ്രമിക്കുക';

  @override
  String get commonSave => 'സേവ് ചെയ്യുക';

  @override
  String get commonCancel => 'റദ്ദാക്കുക';

  @override
  String get commonConfirm => 'സ്ഥിരീകരിക്കുക';

  @override
  String get commonOk => 'ശരി';

  @override
  String get commonDelete => 'ഇല്ലാതാക്കുക';

  @override
  String get commonEmptyTitle => 'ഇതുവരെ ഒന്നുമില്ല';

  @override
  String get commonEmptyMessage => 'ഡാറ്റ ലഭ്യമാകുമ്പോൾ ഇവിടെ കാണിക്കും.';

  @override
  String get commonLogout => 'ലോഗ് ഔട്ട്';

  @override
  String get loginTitle => 'ലോഗിൻ ചെയ്യുക';

  @override
  String get loginSubtitle => 'ഗ്ലൂവിയ കെയറിലേക്ക് സ്വാഗതം.';

  @override
  String get loginEmailLabel => 'ഇമെയിൽ';

  @override
  String get loginPasswordLabel => 'പാസ്‌വേഡ്';

  @override
  String get loginSubmitButton => 'ലോഗിൻ ചെയ്യുക';

  @override
  String get dashboardTitle => 'ഡാഷ്ബോർഡ്';

  @override
  String dashboardGreeting(Object name) {
    return 'സ്വാഗതം, $name';
  }

  @override
  String get glucoseLatestReading => 'ഏറ്റവും പുതിയ ഗ്ലൂക്കോസ്';

  @override
  String get glucoseHistory => 'ഗ്ലൂക്കോസ് ചരിത്രം';

  @override
  String get glucoseUnitLabel => 'mg/dL';

  @override
  String get appointmentsUpcoming => 'വരാനുള്ള അപ്പോയിന്റ്‌മെന്റുകൾ';

  @override
  String get appointmentsEmpty =>
      'ഷെഡ്യൂൾ ചെയ്ത അപ്പോയിന്റ്‌മെന്റുകളൊന്നുമില്ല.';

  @override
  String get profileTitle => 'പ്രൊഫൈൽ';

  @override
  String get profileEditButton => 'പ്രൊഫൈൽ എഡിറ്റ് ചെയ്യുക';

  @override
  String get settingsTitle => 'ക്രമീകരണങ്ങൾ';

  @override
  String get featureAuthenticationTitle => 'ലോഗിൻ ചെയ്യുക';

  @override
  String get featureDashboardTitle => 'ഡാഷ്ബോർഡ്';

  @override
  String get featureAdminUserManagementTitle => 'ഉപയോക്തൃ മാനേജ്മെന്റ്';

  @override
  String get featureAdminDoctorManagementTitle => 'ഡോക്ടർ മാനേജ്മെന്റ്';

  @override
  String get featureAdminCoachManagementTitle => 'കോച്ച് മാനേജ്മെന്റ്';

  @override
  String get featureAdminAssignmentsTitle => 'അസൈൻമെന്റുകൾ';

  @override
  String get featureAdminDeviceIntegrationsTitle => 'ഡിവൈസ് സംയോജനങ്ങൾ';

  @override
  String get featureAdminReportsTitle => 'പ്ലാറ്റ്‌ഫോം റിപ്പോർട്ടുകൾ';

  @override
  String get featureAdminAuditTitle => 'ഓഡിറ്റ് ലോഗ്';

  @override
  String get featureHealthCoachAssessmentsTitle => 'വിലയിരുത്തലുകൾ';

  @override
  String get featureHealthCoachHealthGoalsTitle => 'ആരോഗ്യ ലക്ഷ്യങ്ങൾ';

  @override
  String get featureHealthCoachCarePlansTitle => 'കെയർ പ്ലാനുകൾ';

  @override
  String get featureDietCoachFoodCatalogueTitle => 'ഭക്ഷണ കാറ്റലോഗ്';

  @override
  String get featureDietCoachNutritionTitle => 'പോഷകാഹാരം';

  @override
  String get featureDietCoachFoodDiaryTitle => 'ഭക്ഷണ ഡയറി';

  @override
  String get featureFitnessCoachExerciseLibraryTitle => 'വ്യായാമ ലൈബ്രറി';

  @override
  String get featureFitnessCoachActivityTrackingTitle =>
      'ആക്ടിവിറ്റി ട്രാക്കിംഗ്';

  @override
  String get featureSettingsTitle => 'ക്രമീകരണങ്ങൾ';

  @override
  String get featureAdminPatientManagementTitle => 'പേഷ്യന്റ് മാനേജ്മെന്റ്';

  @override
  String get featureHealthCoachPatientsTitle => 'രോഗികൾ';

  @override
  String get featureDietCoachPatientsTitle => 'രോഗികൾ';

  @override
  String get featureDietCoachMealPlansTitle => 'ഭക്ഷണ പ്ലാനുകൾ';

  @override
  String get featureFitnessCoachPatientsTitle => 'രോഗികൾ';

  @override
  String get featureFitnessCoachWorkoutPlansTitle => 'വ്യായാമ പ്ലാനുകൾ';

  @override
  String get featureAppointmentsTitle => 'അപ്പോയിന്റ്‌മെന്റുകൾ';

  @override
  String get featureMessagingTitle => 'സന്ദേശങ്ങൾ';

  @override
  String get featureVideoConsultationTitle => 'വീഡിയോ കൺസൾട്ടേഷൻ';

  @override
  String get featureNotificationsTitle => 'അറിയിപ്പുകൾ';

  @override
  String get signupSubtitle => 'ഗ്ലൂവിയ കെയർൽ ചേരുക.';

  @override
  String get loginCreateAccount => 'പുതിയവരാണോ? അക്കൗണ്ട് സൃഷ്ടിക്കുക';

  @override
  String get signupTitle => 'അക്കൗണ്ട് സൃഷ്ടിക്കുക';

  @override
  String get signupNameLabel => 'പേര്';

  @override
  String get signupEmailLabel => 'ഇമെയിൽ';

  @override
  String get signupPasswordLabel => 'പാസ്‌വേഡ്';

  @override
  String get signupSubmitButton => 'സൈൻ അപ്പ് ചെയ്യുക';

  @override
  String get signupConfirmationPending =>
      'നിങ്ങളുടെ അക്കൗണ്ട് സ്ഥിരീകരിക്കാൻ ഇമെയിൽ പരിശോധിക്കുക.';

  @override
  String get signupSignInLink => 'നിങ്ങൾക്ക് അക്കൗണ്ട് ഉണ്ടോ? ലോഗിൻ ചെയ്യുക';
}
