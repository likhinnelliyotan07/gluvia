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
  /// **'Gluvia Care'**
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
  /// **'Welcome back to Gluvia Care.'**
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

  /// No description provided for @featureAdminUserManagementTitle.
  ///
  /// In en, this message translates to:
  /// **'User Management'**
  String get featureAdminUserManagementTitle;

  /// No description provided for @featureAdminDoctorManagementTitle.
  ///
  /// In en, this message translates to:
  /// **'Doctor Management'**
  String get featureAdminDoctorManagementTitle;

  /// No description provided for @featureAdminCoachManagementTitle.
  ///
  /// In en, this message translates to:
  /// **'Coach Management'**
  String get featureAdminCoachManagementTitle;

  /// No description provided for @featureAdminAssignmentsTitle.
  ///
  /// In en, this message translates to:
  /// **'Assignments'**
  String get featureAdminAssignmentsTitle;

  /// No description provided for @featureAdminDeviceIntegrationsTitle.
  ///
  /// In en, this message translates to:
  /// **'Device Integrations'**
  String get featureAdminDeviceIntegrationsTitle;

  /// No description provided for @featureAdminReportsTitle.
  ///
  /// In en, this message translates to:
  /// **'Platform Reports'**
  String get featureAdminReportsTitle;

  /// No description provided for @featureAdminAuditTitle.
  ///
  /// In en, this message translates to:
  /// **'Audit Log'**
  String get featureAdminAuditTitle;

  /// No description provided for @featureHealthCoachAssessmentsTitle.
  ///
  /// In en, this message translates to:
  /// **'Assessments'**
  String get featureHealthCoachAssessmentsTitle;

  /// No description provided for @featureHealthCoachHealthGoalsTitle.
  ///
  /// In en, this message translates to:
  /// **'Health Goals'**
  String get featureHealthCoachHealthGoalsTitle;

  /// No description provided for @featureHealthCoachCarePlansTitle.
  ///
  /// In en, this message translates to:
  /// **'Care Plans'**
  String get featureHealthCoachCarePlansTitle;

  /// No description provided for @featureDietCoachFoodCatalogueTitle.
  ///
  /// In en, this message translates to:
  /// **'Food Catalogue'**
  String get featureDietCoachFoodCatalogueTitle;

  /// No description provided for @featureDietCoachNutritionTitle.
  ///
  /// In en, this message translates to:
  /// **'Nutrition'**
  String get featureDietCoachNutritionTitle;

  /// No description provided for @featureDietCoachFoodDiaryTitle.
  ///
  /// In en, this message translates to:
  /// **'Food Diary'**
  String get featureDietCoachFoodDiaryTitle;

  /// No description provided for @featureFitnessCoachExerciseLibraryTitle.
  ///
  /// In en, this message translates to:
  /// **'Exercise Library'**
  String get featureFitnessCoachExerciseLibraryTitle;

  /// No description provided for @featureFitnessCoachActivityTrackingTitle.
  ///
  /// In en, this message translates to:
  /// **'Activity Tracking'**
  String get featureFitnessCoachActivityTrackingTitle;

  /// No description provided for @featureSettingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get featureSettingsTitle;

  /// No description provided for @featureAdminPatientManagementTitle.
  ///
  /// In en, this message translates to:
  /// **'Patient Management'**
  String get featureAdminPatientManagementTitle;

  /// No description provided for @featureHealthCoachPatientsTitle.
  ///
  /// In en, this message translates to:
  /// **'Patients'**
  String get featureHealthCoachPatientsTitle;

  /// No description provided for @featureDietCoachPatientsTitle.
  ///
  /// In en, this message translates to:
  /// **'Patients'**
  String get featureDietCoachPatientsTitle;

  /// No description provided for @featureDietCoachMealPlansTitle.
  ///
  /// In en, this message translates to:
  /// **'Meal Plans'**
  String get featureDietCoachMealPlansTitle;

  /// No description provided for @featureFitnessCoachPatientsTitle.
  ///
  /// In en, this message translates to:
  /// **'Patients'**
  String get featureFitnessCoachPatientsTitle;

  /// No description provided for @featureFitnessCoachWorkoutPlansTitle.
  ///
  /// In en, this message translates to:
  /// **'Workout Plans'**
  String get featureFitnessCoachWorkoutPlansTitle;

  /// No description provided for @featureAppointmentsTitle.
  ///
  /// In en, this message translates to:
  /// **'Appointments'**
  String get featureAppointmentsTitle;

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

  /// No description provided for @signupSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Join Gluvia Care.'**
  String get signupSubtitle;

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
