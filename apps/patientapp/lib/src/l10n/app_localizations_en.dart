// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'Gluvia Connect';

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
  String get loginSubtitle => 'Welcome back to Gluvia Connect.';

  @override
  String get loginEmailLabel => 'Email';

  @override
  String get loginPasswordLabel => 'Password';

  @override
  String get loginSubmitButton => 'Sign in';

  @override
  String get loginCreateAccount => 'New here? Create an account';

  @override
  String get signupTitle => 'Create account';

  @override
  String get signupSubtitle => 'Join Gluvia Connect.';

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
  String get onboardingWelcome => 'Welcome to Gluvia Connect';

  @override
  String get onboardingGetStarted => 'Get started';

  @override
  String get featureAuthenticationTitle => 'Sign in';

  @override
  String get featureDashboardTitle => 'Dashboard';

  @override
  String get featureOnboardingTitle => 'Onboarding';

  @override
  String get featureCareTeamTitle => 'Care Team';

  @override
  String get featureFoodDiaryTitle => 'Food Diary';

  @override
  String get featureActivityTrackingTitle => 'Activity Tracking';

  @override
  String get featureProfileTitle => 'Profile';

  @override
  String get featureSettingsTitle => 'Settings';

  @override
  String get featureCgmTitle => 'Glucose (CGM)';

  @override
  String get featureGlucoseReportsTitle => 'Glucose Reports';

  @override
  String get featureHealthTrackingTitle => 'Health Tracking';

  @override
  String get featureAppointmentsTitle => 'Appointments';

  @override
  String get featureHealthPlansTitle => 'Health Plans';

  @override
  String get featureMealPlansTitle => 'Meal Plans';

  @override
  String get featureWorkoutPlansTitle => 'Workout Plans';

  @override
  String get featureMessagingTitle => 'Messages';

  @override
  String get featureVideoConsultationTitle => 'Video Consultation';

  @override
  String get featureNotificationsTitle => 'Notifications';

  @override
  String get onboardingTitle => 'Complete your profile';

  @override
  String get onboardingStepPersonalTitle => 'Personal details';

  @override
  String get onboardingStepPersonalSubtitle => 'Tell us about yourself.';

  @override
  String get onboardingStepMedicalTitle => 'Medical information';

  @override
  String get onboardingStepMedicalSubtitle =>
      'Allergies and medical conditions.';

  @override
  String get onboardingStepDietTitle => 'Diet preferences';

  @override
  String get onboardingStepDietSubtitle => 'How do you prefer to eat?';

  @override
  String get onboardingDateOfBirthLabel => 'Date of birth';

  @override
  String get onboardingDateOfBirthHint => 'YYYY-MM-DD';

  @override
  String get onboardingGenderLabel => 'Gender';

  @override
  String get onboardingGenderMale => 'Male';

  @override
  String get onboardingGenderFemale => 'Female';

  @override
  String get onboardingGenderOther => 'Other';

  @override
  String get onboardingGenderPreferNotToSay => 'Prefer not to say';

  @override
  String get onboardingPhoneLabel => 'Phone';

  @override
  String get onboardingEmergencyContactNameLabel => 'Emergency contact name';

  @override
  String get onboardingEmergencyContactPhoneLabel => 'Emergency contact phone';

  @override
  String get onboardingHeightLabel => 'Height (cm)';

  @override
  String get onboardingWeightLabel => 'Weight (kg)';

  @override
  String get onboardingBloodGroupLabel => 'Blood group';

  @override
  String get onboardingAllergiesTitle => 'Allergies';

  @override
  String get onboardingAllergenLabel => 'Allergen';

  @override
  String get onboardingAllergySeverityLabel => 'Severity';

  @override
  String get onboardingSeverityNone => 'None';

  @override
  String get onboardingSeverityMild => 'Mild';

  @override
  String get onboardingSeverityModerate => 'Moderate';

  @override
  String get onboardingSeveritySevere => 'Severe';

  @override
  String get onboardingAddAllergy => 'Add allergy';

  @override
  String get onboardingMedicalConditionsTitle => 'Medical conditions';

  @override
  String get onboardingConditionLabel => 'Condition';

  @override
  String get onboardingConditionStatusLabel => 'Status';

  @override
  String get onboardingStatusActive => 'Active';

  @override
  String get onboardingStatusManaged => 'Managed';

  @override
  String get onboardingStatusResolved => 'Resolved';

  @override
  String get onboardingDiagnosedDateLabel => 'Diagnosed date';

  @override
  String get onboardingAddCondition => 'Add condition';

  @override
  String get onboardingDietTypeLabel => 'Diet type';

  @override
  String get onboardingDietVegetarian => 'Vegetarian';

  @override
  String get onboardingDietNonVegetarian => 'Non-vegetarian';

  @override
  String get onboardingDietVegan => 'Vegan';

  @override
  String get onboardingDietEggetarian => 'Eggetarian';

  @override
  String get onboardingDietJain => 'Jain';

  @override
  String get onboardingDietKeto => 'Keto';

  @override
  String get onboardingDietOther => 'Other';

  @override
  String get onboardingDietNotesLabel => 'Notes';

  @override
  String get onboardingBack => 'Back';

  @override
  String get onboardingNext => 'Next';

  @override
  String get onboardingSubmit => 'Get started';

  @override
  String get onboardingInvalidDate => 'Enter the date as YYYY-MM-DD.';

  @override
  String get onboardingInvalidHeight => 'Enter a valid height.';

  @override
  String get onboardingInvalidWeight => 'Enter a valid weight.';
}
