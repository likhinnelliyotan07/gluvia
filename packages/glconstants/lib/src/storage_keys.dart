/// Keys for local persistence (values only; never secrets).
abstract final class StorageKeys {
  /// Persisted auth session.
  static const String authSession = 'gluvia.auth.session';

  /// Cached auth user.
  static const String authUser = 'gluvia.auth.user';

  /// Onboarding completion flag.
  static const String onboardingCompleted = 'gluvia.onboarding.completed';

  /// User-selected locale.
  static const String selectedLocale = 'gluvia.preferences.locale';

  /// User-selected theme mode.
  static const String themeMode = 'gluvia.preferences.themeMode';

  /// Last CGM sync timestamp.
  static const String cgmLastSync = 'gluvia.cgm.lastSync';

  /// Push notification token.
  static const String pushToken = 'gluvia.notifications.pushToken';
}
