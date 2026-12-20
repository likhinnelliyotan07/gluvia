import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_ml.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('hi'),
    Locale('ml')
  ];

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'Gluvia Connect'**
  String get appName;

  /// No description provided for @commonLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading…'**
  String get commonLoading;

  /// No description provided for @commonErrorTitle.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong'**
  String get commonErrorTitle;

  /// No description provided for @commonRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get commonRetry;

  /// No description provided for @commonSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get commonSave;

  /// No description provided for @commonCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get commonCancel;

  /// No description provided for @commonConfirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get commonConfirm;

  /// No description provided for @commonOk.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get commonOk;

  /// No description provided for @commonDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get commonDelete;

  /// No description provided for @commonEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'Nothing here yet'**
  String get commonEmptyTitle;

  /// No description provided for @commonEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'Content will appear once data becomes available.'**
  String get commonEmptyMessage;

  /// No description provided for @commonLogout.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get commonLogout;

  /// No description provided for @loginTitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get loginTitle;

  /// No description provided for @loginSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Welcome back to Gluvia Connect.'**
  String get loginSubtitle;

  /// No description provided for @loginEmailLabel.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get loginEmailLabel;

  /// No description provided for @loginPasswordLabel.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get loginPasswordLabel;

  /// No description provided for @loginSubmitButton.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get loginSubmitButton;

  /// No description provided for @loginCreateAccount.
  ///
  /// In en, this message translates to:
  /// **'New here? Create an account'**
  String get loginCreateAccount;

  /// No description provided for @signupTitle.
  ///
  /// In en, this message translates to:
  /// **'Create account'**
  String get signupTitle;

  /// No description provided for @signupSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Join Gluvia Connect.'**
  String get signupSubtitle;

  /// No description provided for @signupNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get signupNameLabel;

  /// No description provided for @signupEmailLabel.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get signupEmailLabel;

  /// No description provided for @signupPasswordLabel.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get signupPasswordLabel;

  /// No description provided for @signupSubmitButton.
  ///
  /// In en, this message translates to:
  /// **'Sign up'**
  String get signupSubmitButton;

  /// No description provided for @signupConfirmationPending.
  ///
  /// In en, this message translates to:
  /// **'Check your email to confirm your account.'**
  String get signupConfirmationPending;

  /// No description provided for @signupSignInLink.
  ///
  /// In en, this message translates to:
  /// **'Already have an account? Sign in'**
  String get signupSignInLink;

  /// No description provided for @dashboardTitle.
  ///
  /// In en, this message translates to:
  /// **'Dashboard'**
  String get dashboardTitle;

  /// No description provided for @dashboardGreeting.
  ///
  /// In en, this message translates to:
  /// **'Welcome, {name}'**
  String dashboardGreeting(Object name);

  /// No description provided for @glucoseLatestReading.
  ///
  /// In en, this message translates to:
  /// **'Latest glucose'**
  String get glucoseLatestReading;

  /// No description provided for @glucoseHistory.
  ///
  /// In en, this message translates to:
  /// **'Glucose history'**
  String get glucoseHistory;

  /// No description provided for @glucoseUnitLabel.
  ///
  /// In en, this message translates to:
  /// **'mg/dL'**
  String get glucoseUnitLabel;

  /// No description provided for @appointmentsUpcoming.
  ///
  /// In en, this message translates to:
  /// **'Upcoming appointments'**
  String get appointmentsUpcoming;

  /// No description provided for @appointmentsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No appointments scheduled.'**
  String get appointmentsEmpty;

  /// No description provided for @profileTitle.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profileTitle;

  /// No description provided for @profileEditButton.
  ///
  /// In en, this message translates to:
  /// **'Edit profile'**
  String get profileEditButton;

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @onboardingWelcome.
  ///
  /// In en, this message translates to:
  /// **'Welcome to Gluvia Connect'**
  String get onboardingWelcome;

  /// No description provided for @onboardingGetStarted.
  ///
  /// In en, this message translates to:
  /// **'Get started'**
  String get onboardingGetStarted;

  /// No description provided for @featureAuthenticationTitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get featureAuthenticationTitle;

  /// No description provided for @featureDashboardTitle.
  ///
  /// In en, this message translates to:
  /// **'Dashboard'**
  String get featureDashboardTitle;

  /// No description provided for @featureOnboardingTitle.
  ///
  /// In en, this message translates to:
  /// **'Onboarding'**
  String get featureOnboardingTitle;

  /// No description provided for @featureCareTeamTitle.
  ///
  /// In en, this message translates to:
  /// **'Care Team'**
  String get featureCareTeamTitle;

  /// No description provided for @featureFoodDiaryTitle.
  ///
  /// In en, this message translates to:
  /// **'Food Diary'**
  String get featureFoodDiaryTitle;

  /// No description provided for @featureActivityTrackingTitle.
  ///
  /// In en, this message translates to:
  /// **'Activity Tracking'**
  String get featureActivityTrackingTitle;

  /// No description provided for @featureProfileTitle.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get featureProfileTitle;

  /// No description provided for @featureSettingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get featureSettingsTitle;

  /// No description provided for @featureCgmTitle.
  ///
  /// In en, this message translates to:
  /// **'Glucose (CGM)'**
  String get featureCgmTitle;

  /// No description provided for @featureGlucoseReportsTitle.
  ///
  /// In en, this message translates to:
  /// **'Glucose Reports'**
  String get featureGlucoseReportsTitle;

  /// No description provided for @featureHealthTrackingTitle.
  ///
  /// In en, this message translates to:
  /// **'Health Tracking'**
  String get featureHealthTrackingTitle;

  /// No description provided for @featureAppointmentsTitle.
  ///
  /// In en, this message translates to:
  /// **'Appointments'**
  String get featureAppointmentsTitle;

  /// No description provided for @featureHealthPlansTitle.
  ///
  /// In en, this message translates to:
  /// **'Health Plans'**
  String get featureHealthPlansTitle;

  /// No description provided for @featureMealPlansTitle.
  ///
  /// In en, this message translates to:
  /// **'Meal Plans'**
  String get featureMealPlansTitle;

  /// No description provided for @featureWorkoutPlansTitle.
  ///
  /// In en, this message translates to:
  /// **'Workout Plans'**
  String get featureWorkoutPlansTitle;

  /// No description provided for @featureMessagingTitle.
  ///
  /// In en, this message translates to:
  /// **'Messages'**
  String get featureMessagingTitle;

  /// No description provided for @featureVideoConsultationTitle.
  ///
  /// In en, this message translates to:
  /// **'Video Consultation'**
  String get featureVideoConsultationTitle;

  /// No description provided for @featureNotificationsTitle.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get featureNotificationsTitle;

  /// No description provided for @onboardingTitle.
  ///
  /// In en, this message translates to:
  /// **'Complete your profile'**
  String get onboardingTitle;

  /// No description provided for @onboardingStepPersonalTitle.
  ///
  /// In en, this message translates to:
  /// **'Personal details'**
  String get onboardingStepPersonalTitle;

  /// No description provided for @onboardingStepPersonalSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Tell us about yourself.'**
  String get onboardingStepPersonalSubtitle;

  /// No description provided for @onboardingStepMedicalTitle.
  ///
  /// In en, this message translates to:
  /// **'Medical information'**
  String get onboardingStepMedicalTitle;

  /// No description provided for @onboardingStepMedicalSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Allergies and medical conditions.'**
  String get onboardingStepMedicalSubtitle;

  /// No description provided for @onboardingStepDietTitle.
  ///
  /// In en, this message translates to:
  /// **'Diet preferences'**
  String get onboardingStepDietTitle;

  /// No description provided for @onboardingStepDietSubtitle.
  ///
  /// In en, this message translates to:
  /// **'How do you prefer to eat?'**
  String get onboardingStepDietSubtitle;

  /// No description provided for @onboardingDateOfBirthLabel.
  ///
  /// In en, this message translates to:
  /// **'Date of birth'**
  String get onboardingDateOfBirthLabel;

  /// No description provided for @onboardingDateOfBirthHint.
  ///
  /// In en, this message translates to:
  /// **'YYYY-MM-DD'**
  String get onboardingDateOfBirthHint;

  /// No description provided for @onboardingGenderLabel.
  ///
  /// In en, this message translates to:
  /// **'Gender'**
  String get onboardingGenderLabel;

  /// No description provided for @onboardingGenderMale.
  ///
  /// In en, this message translates to:
  /// **'Male'**
  String get onboardingGenderMale;

  /// No description provided for @onboardingGenderFemale.
  ///
  /// In en, this message translates to:
  /// **'Female'**
  String get onboardingGenderFemale;

  /// No description provided for @onboardingGenderOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get onboardingGenderOther;

  /// No description provided for @onboardingGenderPreferNotToSay.
  ///
  /// In en, this message translates to:
  /// **'Prefer not to say'**
  String get onboardingGenderPreferNotToSay;

  /// No description provided for @onboardingPhoneLabel.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get onboardingPhoneLabel;

  /// No description provided for @onboardingEmergencyContactNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Emergency contact name'**
  String get onboardingEmergencyContactNameLabel;

  /// No description provided for @onboardingEmergencyContactPhoneLabel.
  ///
  /// In en, this message translates to:
  /// **'Emergency contact phone'**
  String get onboardingEmergencyContactPhoneLabel;

  /// No description provided for @onboardingHeightLabel.
  ///
  /// In en, this message translates to:
  /// **'Height (cm)'**
  String get onboardingHeightLabel;

  /// No description provided for @onboardingWeightLabel.
  ///
  /// In en, this message translates to:
  /// **'Weight (kg)'**
  String get onboardingWeightLabel;

  /// No description provided for @onboardingBloodGroupLabel.
  ///
  /// In en, this message translates to:
  /// **'Blood group'**
  String get onboardingBloodGroupLabel;

  /// No description provided for @onboardingAllergiesTitle.
  ///
  /// In en, this message translates to:
  /// **'Allergies'**
  String get onboardingAllergiesTitle;

  /// No description provided for @onboardingAllergenLabel.
  ///
  /// In en, this message translates to:
  /// **'Allergen'**
  String get onboardingAllergenLabel;

  /// No description provided for @onboardingAllergySeverityLabel.
  ///
  /// In en, this message translates to:
  /// **'Severity'**
  String get onboardingAllergySeverityLabel;

  /// No description provided for @onboardingSeverityNone.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get onboardingSeverityNone;

  /// No description provided for @onboardingSeverityMild.
  ///
  /// In en, this message translates to:
  /// **'Mild'**
  String get onboardingSeverityMild;

  /// No description provided for @onboardingSeverityModerate.
  ///
  /// In en, this message translates to:
  /// **'Moderate'**
  String get onboardingSeverityModerate;

  /// No description provided for @onboardingSeveritySevere.
  ///
  /// In en, this message translates to:
  /// **'Severe'**
  String get onboardingSeveritySevere;

  /// No description provided for @onboardingAddAllergy.
  ///
  /// In en, this message translates to:
  /// **'Add allergy'**
  String get onboardingAddAllergy;

  /// No description provided for @onboardingMedicalConditionsTitle.
  ///
  /// In en, this message translates to:
  /// **'Medical conditions'**
  String get onboardingMedicalConditionsTitle;

  /// No description provided for @onboardingConditionLabel.
  ///
  /// In en, this message translates to:
  /// **'Condition'**
  String get onboardingConditionLabel;

  /// No description provided for @onboardingConditionStatusLabel.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get onboardingConditionStatusLabel;

  /// No description provided for @onboardingStatusActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get onboardingStatusActive;

  /// No description provided for @onboardingStatusManaged.
  ///
  /// In en, this message translates to:
  /// **'Managed'**
  String get onboardingStatusManaged;

  /// No description provided for @onboardingStatusResolved.
  ///
  /// In en, this message translates to:
  /// **'Resolved'**
  String get onboardingStatusResolved;

  /// No description provided for @onboardingDiagnosedDateLabel.
  ///
  /// In en, this message translates to:
  /// **'Diagnosed date'**
  String get onboardingDiagnosedDateLabel;

  /// No description provided for @onboardingAddCondition.
  ///
  /// In en, this message translates to:
  /// **'Add condition'**
  String get onboardingAddCondition;

  /// No description provided for @onboardingDietTypeLabel.
  ///
  /// In en, this message translates to:
  /// **'Diet type'**
  String get onboardingDietTypeLabel;

  /// No description provided for @onboardingDietVegetarian.
  ///
  /// In en, this message translates to:
  /// **'Vegetarian'**
  String get onboardingDietVegetarian;

  /// No description provided for @onboardingDietNonVegetarian.
  ///
  /// In en, this message translates to:
  /// **'Non-vegetarian'**
  String get onboardingDietNonVegetarian;

  /// No description provided for @onboardingDietVegan.
  ///
  /// In en, this message translates to:
  /// **'Vegan'**
  String get onboardingDietVegan;

  /// No description provided for @onboardingDietEggetarian.
  ///
  /// In en, this message translates to:
  /// **'Eggetarian'**
  String get onboardingDietEggetarian;

  /// No description provided for @onboardingDietJain.
  ///
  /// In en, this message translates to:
  /// **'Jain'**
  String get onboardingDietJain;

  /// No description provided for @onboardingDietKeto.
  ///
  /// In en, this message translates to:
  /// **'Keto'**
  String get onboardingDietKeto;

  /// No description provided for @onboardingDietOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get onboardingDietOther;

  /// No description provided for @onboardingDietNotesLabel.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get onboardingDietNotesLabel;

  /// No description provided for @onboardingBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get onboardingBack;

  /// No description provided for @onboardingNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get onboardingNext;

  /// No description provided for @onboardingSubmit.
  ///
  /// In en, this message translates to:
  /// **'Get started'**
  String get onboardingSubmit;

  /// No description provided for @onboardingInvalidDate.
  ///
  /// In en, this message translates to:
  /// **'Enter the date as YYYY-MM-DD.'**
  String get onboardingInvalidDate;

  /// No description provided for @onboardingInvalidHeight.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid height.'**
  String get onboardingInvalidHeight;

  /// No description provided for @onboardingInvalidWeight.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid weight.'**
  String get onboardingInvalidWeight;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'hi', 'ml'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'hi':
      return AppLocalizationsHi();
    case 'ml':
      return AppLocalizationsMl();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
